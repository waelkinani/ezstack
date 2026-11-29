#!/usr/bin/env bash
# EZStack install and tool tests. Everything runs in a throwaway home folder.
# Your real ~/.claude, ~/.ezstack, and settings are never read or changed.
# Usage: tests/run.sh
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/ezstack-test.XXXXXX")"
trap 'kill ${SRV_PID:-0} 2>/dev/null; rm -rf "$TMP"' EXIT

pass=0; fail=0
ok()   { pass=$((pass+1)); printf 'ok    %s\n' "$1"; }
bad()  { fail=$((fail+1)); printf 'FAIL  %s\n' "$1"; }
check() { local name="$1"; shift; if "$@" >/dev/null 2>&1; then ok "$name"; else bad "$name"; fi; }
expect_fail() { local name="$1"; shift; if "$@" >/dev/null 2>&1; then bad "$name"; else ok "$name"; fi; }
contains() { grep -q -- "$2" <<< "$1"; }

fresh_home() {
  H="$TMP/home-$1"; mkdir -p "$H"
  export HOME="$H" EZSTACK_HOME="$H/.ezstack"
  unset CLAUDE_CONFIG_DIR EZ_SETTINGS
  S="$H/.claude/skills"; CORE="$S/ezstack"; BIN="$CORE/bin"; SET="$H/.claude/settings.json"
}
hook_json() { printf '{"tool_name":"Bash","tool_input":{"command":%s}}' "$(python3 -c 'import json,sys;print(json.dumps(sys.argv[1]))' "$1")"; }
decision() { hook_json "$1" | "$BIN/ez-careful-check" | python3 -c 'import json,sys
t=sys.stdin.read().strip()
print(json.loads(t)["hookSpecificOutput"]["permissionDecision"] if t else "pass")'; }

echo "== text lint =="
check "lint-text passes" "$ROOT/tests/lint-text.sh"

echo "== setup: guards on by default =="
fresh_home default
"$ROOT/setup" --dry-run > "$TMP/setup-dry-default.out" 2>&1
check "dry-run default would register hooks" grep -q "would: register 3 hooks" "$TMP/setup-dry-default.out"
check "dry-run default creates no settings" test ! -e "$SET"
"$ROOT/setup" > "$TMP/setup-default.out" 2>&1
cnt=$("$BIN/ez-settings-hook" list | grep -c ezstack/bin)
[ "$cnt" = "3" ] && ok "default setup registers 3 hooks" || bad "default setup hooks: $cnt"
check "default setup mentions hooks registered" grep -q "hooks registered" "$TMP/setup-default.out"
fresh_home noguard
"$ROOT/setup" --no-guards > "$TMP/setup-noguards.out" 2>&1
check "--no-guards skips settings.json" test ! -e "$SET"
check "--no-guards mentions not registered" grep -q "not registered" "$TMP/setup-noguards.out"

echo "== setup: dry run, copy, no hooks =="
fresh_home a
"$ROOT/setup" --dry-run --no-hooks >/dev/null 2>&1
check "dry run creates nothing" test ! -e "$S/ez-start"
"$ROOT/setup" --no-hooks > "$TMP/setup-a.out" 2>&1
check "setup exit 0" test -f "$CORE/manifest.txt"
n=$(ls -d "$S"/ez-*/ 2>/dev/null | wc -l | tr -d ' ')
[ "$n" = "19" ] && ok "19 skills installed" || bad "expected 19 skills, found $n"
check "every skill has SKILL.md" bash -c "for d in '$S'/ez-*/; do test -f \"\$d/SKILL.md\" || exit 1; done"
check "tools installed and executable" test -x "$BIN/ez-notes"
check "settings.json not created without hooks" test ! -e "$SET"
check "doctor passes" "$BIN/ez-doctor"

echo "== setup: refuses to clobber a foreign skill =="
fresh_home b
mkdir -p "$S/ez-start"; echo "mine" > "$S/ez-start/SKILL.md"
expect_fail "refuses same-named foreign skill" "$ROOT/setup" --no-hooks
check "foreign skill untouched" grep -q mine "$S/ez-start/SKILL.md"
check "--force replaces it" "$ROOT/setup" --no-hooks --force
check "replaced content is EZStack" grep -q "name: ez-start" "$S/ez-start/SKILL.md"

echo "== setup: hooks merge into existing settings =="
fresh_home c
mkdir -p "$H/.claude"
cat > "$SET" << 'JSON'
{
  "permissions": {"allow": ["Bash(ls:*)"]},
  "hooks": {"PreToolUse": [{"matcher": "Bash", "hooks": [{"type": "command", "command": "/usr/local/bin/someone-elses-hook"}]}]}
}
JSON
"$ROOT/setup" --hooks > "$TMP/setup-c.out" 2>&1
check "backup written before change" bash -c "ls '$SET'.ezstack-backup-* >/dev/null"
check "other hook preserved" grep -q someone-elses-hook "$SET"
check "permissions preserved" grep -q 'Bash(ls:\*)' "$SET"
cnt=$("$BIN/ez-settings-hook" list | grep -c ezstack/bin)
[ "$cnt" = "3" ] && ok "3 EZStack hooks registered" || bad "expected 3 hooks, found $cnt"
"$ROOT/setup" --hooks > /dev/null 2>&1
cnt=$("$BIN/ez-settings-hook" list | grep -c ezstack/bin)
[ "$cnt" = "3" ] && ok "re-running setup is idempotent" || bad "hooks duplicated: $cnt"
check "settings.json is valid JSON" python3 -c "import json;json.load(open('$SET'))"

echo "== settings tool refuses bad JSON =="
fresh_home d
mkdir -p "$H/.claude"; echo '{ not json' > "$SET"
"$ROOT/setup" --no-hooks >/dev/null 2>&1
expect_fail "refuses invalid JSON" "$BIN/ez-settings-hook" add PreToolUse Bash "\"$CORE/bin/ez-careful-check\""
check "invalid file left untouched" grep -q '{ not json' "$SET"
expect_fail "refuses non-EZStack command" "$BIN/ez-settings-hook" add PreToolUse Bash "/bin/evil"

echo "== careful hook decisions =="
fresh_home e; "$ROOT/setup" --no-hooks >/dev/null 2>&1
for pair in \
  "ls -la|pass" "npm test && npm run build|pass" "git checkout -b feature|pass" "rm -rf node_modules|pass" \
  "cat .env.example|pass" "git commit -m 'remove the old rm -rf step'|pass" \
  "rm -rf ./src|ask" "git reset --hard HEAD~1|ask" "git push origin feature|ask" "git push -f origin feature|ask" \
  "psql -c 'DROP TABLE users'|ask" "curl -X POST https://example.com -d a=1|ask" "cat .env|ask" \
  "vercel --prod|ask" "bash -c 'rm -rf /var/data'|ask" "echo hi; git clean -fd|ask" \
  "rm -rf /|deny" "rm -rf ~|deny" "sudo rm -rf /etc|deny" "git push --force origin main|deny"; do
  cmd="${pair%|*}"; want="${pair##*|}"; got="$(decision "$cmd")"
  [ "$got" = "$want" ] && ok "careful: $want for: $cmd" || bad "careful: wanted $want got $got for: $cmd"
done
"$BIN/ez-config" set careful off >/dev/null
[ "$(decision 'git reset --hard')" = "pass" ] && ok "careful off lets commands pass" || bad "careful off did not pass"
"$BIN/ez-config" set careful on >/dev/null
check "careful log has no command text" bash -c "! grep -q -e 'reset --hard' -e 'HEAD~1' -e 'users' -e 'src' '$EZSTACK_HOME/state/careful.log' && test -s '$EZSTACK_HOME/state/careful.log'"
out="$(echo 'garbage' | "$BIN/ez-careful-check")"; [ -z "$out" ] && ok "bad input fails open" || bad "bad input produced output"
expect_fail "unknown config key refused" "$BIN/ez-config" set nonsense x

echo "== freeze hook =="
mkdir -p "$TMP/proj/src" "$TMP/proj/other" "$TMP/proj/ezstack-notes"
"$BIN/ez-freeze" on "$TMP/proj/src" >/dev/null
fz() { printf '{"tool_name":"Edit","tool_input":{"file_path":"%s"},"cwd":"%s"}' "$1" "$TMP/proj" | "$BIN/ez-freeze-check"; }
[ -z "$(fz "$TMP/proj/src/a.txt")" ] && ok "edit inside freeze allowed" || bad "edit inside blocked"
contains "$(fz "$TMP/proj/other/a.txt")" '"deny"' && ok "edit outside freeze denied" || bad "edit outside allowed"
[ -z "$(fz "$TMP/proj/ezstack-notes/01-idea.md")" ] && ok "notes folder stays writable" || bad "notes blocked"
ln -s "$TMP/proj/other" "$TMP/proj/src/escape" 2>/dev/null
contains "$(fz "$TMP/proj/src/escape/a.txt")" '"deny"' && ok "symlink escape denied" || bad "symlink escape allowed"
contains "$(fz "../other/a.txt")" '"deny"' && ok "relative path escape denied" || bad "relative escape allowed"
"$BIN/ez-freeze" off >/dev/null
[ -z "$(fz "$TMP/proj/other/a.txt")" ] && ok "freeze off allows all" || bad "freeze off still blocks"

echo "== notes, detect, context, retro =="
rm -rf "$TMP/app"; mkdir -p "$TMP/app"; cd "$TMP/app"
git init -q . && git config user.email t@example.invalid && git config user.name Tester
cat > package.json << 'JSON'
{"name":"demo","scripts":{"test":"echo t","build":"echo b","lint":"echo l"},"dependencies":{"next":"1","react":"1"}}
JSON
echo "x" > pnpm-lock.yaml; echo "A=1" > .env.example; echo '{}' > vercel.json
git add -A && git commit -q -m "feat: first"
det="$("$BIN/ez-detect")"
contains "$det" "package_manager=pnpm" && ok "detect: package manager" || bad "detect: package manager"
contains "$det" "cmd_test=pnpm test" && ok "detect: test command" || bad "detect: test command"
contains "$det" "deploy_hints=vercel" && ok "detect: deploy hint" || bad "detect: deploy hint"
contains "$det" "node_hints=next,react" && ok "detect: framework hints" || bad "detect: framework hints"
"$BIN/ez-notes" init --gitignore >/dev/null
check "notes folder created" test -f "$TMP/app/ezstack-notes/README.md"
check "gitignore updated" grep -qx "ezstack-notes/" "$TMP/app/.gitignore"
contains "$("$BIN/ez-notes" next)" "run /ez-start" && ok "next before path chosen" || bad "next before path"
"$BIN/ez-notes" set-path add >/dev/null
contains "$("$BIN/ez-notes" next)" "/ez-idea" && ok "next on add path is idea" || bad "next on add path"
echo "# 01" > ezstack-notes/01-idea.md
contains "$("$BIN/ez-notes" next)" "/ez-spec" && ok "next advances after a note" || bad "next did not advance"
"$BIN/ez-notes" approve "test action" "yes please" >/dev/null
check "approval logged" grep -q 'owner said: "yes please"' ezstack-notes/approvals.md
expect_fail "unknown path refused" "$BIN/ez-notes" set-path nonsense
snap="$("$BIN/ez-context-snapshot" --write)"
check "snapshot file written" test -f "$snap"
check "snapshot has branch" grep -q "Branch:" "$snap"
[ "$("$BIN/ez-context-snapshot" latest)" = "$snap" ] && ok "latest snapshot found" || bad "latest snapshot"
echo "x" >> package.json; git commit -qam "fix: tweak"
echo "t" > a.test.js; git add -A; git commit -qm "test: add"
ret="$("$BIN/ez-retro-data" --days 3)"
contains "$ret" "Commits: 3" && ok "retro counts commits" || bad "retro counts"
contains "$ret" "Fix and revert share" && ok "retro reports fix share" || bad "retro fix share"
sess="$(printf '{"cwd":"%s"}' "$TMP/app" | "$BIN/ez-session-start")"
contains "$sess" "EZStack project notes found" && ok "session-start reports notes" || bad "session-start"
cd "$ROOT"

echo "== secrets scan =="
rm -rf "$TMP/sec"; mkdir -p "$TMP/sec"; cd "$TMP/sec"
git init -q . && git config user.email t@example.invalid && git config user.name Tester
fake="AKIA""ABCDEFGHIJKLMNOP"
printf 'const k = "%s";\n' "$fake" > leak.js
echo 'hello' > clean.txt
expect_fail "scan finds an AWS-shaped key" "$BIN/ez-secrets-scan" leak.js
out="$("$BIN/ez-secrets-scan" leak.js 2>&1)"; contains "$out" "$fake" && bad "scan printed the full secret" || ok "scan masks the secret"
check "scan passes a clean file" "$BIN/ez-secrets-scan" clean.txt
printf 'KEY=abc\n' > .env; git add -f .env; git -c core.hooksPath=/dev/null commit -qm env
expect_fail "scan flags a tracked .env" "$BIN/ez-secrets-scan" --all
printf 'x = "%s"  # ezstack-allow\n' "$fake" > allowed.py
check "allow marker respected" "$BIN/ez-secrets-scan" allowed.py
cd "$ROOT"

echo "== probe (local server) =="
mkdir -p "$TMP/site"; echo "hi" > "$TMP/site/index.html"
PORT=$((20000 + RANDOM % 20000))
(cd "$TMP/site" && python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1) & SRV_PID=$!
sleep 1
check "probe: 200 expected and met" "$BIN/ez-probe" "http://127.0.0.1:$PORT/" --expect 200
expect_fail "probe: unmet expectation fails" "$BIN/ez-probe" "http://127.0.0.1:$PORT/nope" --expect 200
check "probe: 404 expected and met" "$BIN/ez-probe" "http://127.0.0.1:$PORT/nope" --expect 404
expect_fail "probe: POST refused without allow-write" "$BIN/ez-probe" "http://127.0.0.1:$PORT/" --method POST
check "probe: repeat works" "$BIN/ez-probe" "http://127.0.0.1:$PORT/" --repeat 2 --interval 0
expect_fail "probe: non-http URL refused" "$BIN/ez-probe" "file:///etc/passwd"

echo "== custom skills dir rewrites paths, link mode, uninstall =="
fresh_home f
"$ROOT/setup" --no-hooks --skills-dir "$TMP/alt-skills" >/dev/null 2>&1
check "custom dir installed" test -f "$TMP/alt-skills/ez-plan/SKILL.md"
check "paths rewritten for custom dir" grep -q "$TMP/alt-skills/ezstack/bin" "$TMP/alt-skills/ez-plan/SKILL.md"
check "no default path left in copy" bash -c "! grep -q '~/.claude/skills/ezstack' '$TMP/alt-skills/ez-plan/SKILL.md'"
fresh_home g
"$ROOT/setup" --no-hooks --link >/dev/null 2>&1
check "link mode makes symlinks" test -L "$S/ez-plan"
"$ROOT/setup" --hooks >/dev/null 2>&1
mkdir -p "$H/.claude"; python3 - "$SET" << 'PY'
import json,sys
p=sys.argv[1]; d=json.load(open(p))
d["hooks"].setdefault("Stop",[]).append({"hooks":[{"type":"command","command":"/usr/local/bin/keepme"}]})
json.dump(d,open(p,"w"))
PY
mkdir -p "$H/proj/ezstack-notes"; echo n > "$H/proj/ezstack-notes/01-idea.md"
"$ROOT/setup" --uninstall >/dev/null 2>&1
check "uninstall removes skills" test ! -e "$S/ez-plan"
check "uninstall removes tools" test ! -e "$CORE"
check "uninstall removes our hooks" bash -c "! grep -q ezstack '$SET'"
check "uninstall keeps other hooks" grep -q keepme "$SET"
check "uninstall keeps project notes" test -f "$H/proj/ezstack-notes/01-idea.md"


echo "== no-terminal downloads =="
fresh_home z
"$ROOT/scripts/build-zips" "$TMP/zips" > "$TMP/zips.out" 2>&1
check "build-zips runs" test -f "$TMP/zips/ezstack-claude-code-skills.zip"
n=$(ls "$TMP/zips/upload" 2>/dev/null | wc -l | tr -d ' ')
[ "$n" = "16" ] && ok "16 upload zips (hook skills left out)" || bad "expected 16 upload zips, found $n"
check "no upload zip for hook skills" bash -c "! ls '$TMP/zips/upload' | grep -E 'ez-(careful|freeze|guard)'"
python3 - "$TMP/zips" > "$TMP/zipcheck.out" 2>&1 << 'PY'
import sys, os, re, zipfile
d = sys.argv[1]; bad = []
allowed = {"name", "description", "license"}
for f in sorted(os.listdir(os.path.join(d, "upload"))):
    name = f[:-4]
    z = zipfile.ZipFile(os.path.join(d, "upload", f))
    names = z.namelist()
    if names != [name + "/SKILL.md"]:
        bad.append("%s: unexpected layout %r" % (f, names)); continue
    t = z.read(names[0]).decode()
    m = re.match(r"^---\n(.*?)\n---\n", t, re.S)
    keys = set(re.findall(r"^([A-Za-z0-9_-]+):", m.group(1), re.M))
    if not keys <= allowed: bad.append("%s: extra keys %s" % (f, sorted(keys - allowed)))
    if "name: " + name not in m.group(1): bad.append("%s: name does not match folder" % f)
    desc = re.search(r"^description:\s*(.*)$", m.group(1), re.M).group(1).strip('"')
    if len(desc) > 1024: bad.append("%s: description too long" % f)
for n in ("ez-auto", "ez-launch", "ez-ship"):
    t = zipfile.ZipFile(os.path.join(d, "upload", n + ".zip")).read(n + "/SKILL.md").decode()
    if "Owner types this command only" not in t: bad.append(n + ": owner-only rule missing")
print("\n".join(bad) if bad else "ok")
sys.exit(1 if bad else 0)
PY
check "upload zips follow Anthropic upload rules" test $? -eq 0
fresh_home z2
mkdir -p "$TMP/unz" && unzip -q "$TMP/zips/ezstack-claude-code-skills.zip" -d "$TMP/unz"
check "code zip has INSTALL.txt" test -f "$TMP/unz/ezstack-skills/INSTALL.txt"
mkdir -p "$S" && cp -R "$TMP/unz/ezstack-skills/skills/." "$S/"
n=$(ls -d "$S"/ez-*/ 2>/dev/null | wc -l | tr -d ' ')
[ "$n" = "19" ] && ok "manual copy gives 19 skills" || bad "manual copy: expected 19, found $n"
check "manual copy keeps tools executable" test -x "$BIN/ez-notes"
check "manual copy: doctor passes" "$BIN/ez-doctor"
check "manual copy: ez-notes works" "$BIN/ez-notes" status
fresh_home z3
cp -R "$ROOT" "$TMP/repo-copy" && chmod -x "$TMP/repo-copy/bin/"* && rm -rf "$TMP/repo-copy/.git"
"$TMP/repo-copy/setup" --no-hooks > "$TMP/setup-z3.out" 2>&1 || bash "$TMP/repo-copy/setup" --no-hooks > "$TMP/setup-z3.out" 2>&1
check "setup restores the executable bit" test -x "$BIN/ez-notes"

echo "== Windows: Microsoft Store python stub =="
# A fake PATH: real system tools, but python3 is a stub in a WindowsApps folder that
# fails like the Store shortcut does. No other Python is visible.
REALPY="$(command -v python3)"
SYS="$TMP/sysbin"; mkdir -p "$SYS" "$TMP/WindowsApps" "$TMP/realpy" "$TMP/pylaunch"
for t in bash sh env cat dirname basename sed grep cp rm mkdir chmod ln wc tr awk uname printf mktemp git ls head tail sort cut date touch mv readlink; do
  p="$(command -v "$t" 2>/dev/null)" && ln -sf "$p" "$SYS/$t"
done
cat > "$TMP/WindowsApps/python3" << 'STUB'
#!/bin/sh
echo "Python was not found; run without arguments to install from the Microsoft Store, or disable this shortcut from Settings > Apps > Advanced app settings > App execution aliases." >&2
exit 9009
STUB
chmod +x "$TMP/WindowsApps/python3"
STUBPATH="$TMP/WindowsApps:$SYS"
fresh_home stub
out="$(PATH="$STUBPATH" "$ROOT/bin/ez-python" --store-stub)"
[ "$out" = "python3" ] && ok "ez-python spots the Store stub" || bad "store-stub said: $out"
expect_fail "ez-python --find rejects the stub" env PATH="$STUBPATH" "$ROOT/bin/ez-python" --find
PATH="$STUBPATH" "$ROOT/setup" > "$TMP/setup-stub.out" 2>&1; rc=$?
[ "$rc" = "3" ] && ok "setup with only the stub exits 3" || bad "setup with stub exit $rc"
check "stub: skills still installed" test -f "$S/ez-plan/SKILL.md"
check "stub: tools still installed" test -x "$BIN/ez-notes"
check "stub: no hooks written" bash -c "! grep -qs ezstack '$SET'"
check "stub: setup explains the Store shortcut" grep -q "Microsoft Store shortcut" "$TMP/setup-stub.out"
check "stub: setup says how to install Python" grep -q "python.org" "$TMP/setup-stub.out"
PATH="$STUBPATH" "$BIN/ez-doctor" > "$TMP/doctor-stub.out" 2>&1
check "doctor warns about the stub" grep -q "^warn.*Microsoft Store shortcut" "$TMP/doctor-stub.out"
check "doctor does not call the stub ok" bash -c "! grep -q '^ok.*python' '$TMP/doctor-stub.out'"
check "doctor warns hooks are off" grep -qE "^warn.*(hooks|settings.json)" "$TMP/doctor-stub.out"

echo "== Windows: real python under another name =="
ln -sf "$REALPY" "$TMP/realpy/python"
PATH="$TMP/WindowsApps:$TMP/realpy:$SYS" "$ROOT/setup" > "$TMP/setup-realpy.out" 2>&1; rc=$?
[ "$rc" = "0" ] && ok "setup finds 'python' past the stub" || bad "setup realpy exit $rc"
check "setup saves the working python" grep -q "realpy/python" "$CORE/python-path"
cnt=$(PATH="$TMP/WindowsApps:$TMP/realpy:$SYS" "$BIN/ez-settings-hook" list | grep -c ezstack/bin)
[ "$cnt" = "3" ] && ok "hooks registered with python, not python3" || bad "hooks: $cnt"
# Hooks run with the stub first on PATH and still work, thanks to the saved choice.
d="$(hook_json 'git push --force origin main' | PATH="$TMP/WindowsApps:$SYS" "$BIN/ez-careful-check" | "$REALPY" -c 'import json,sys
t=sys.stdin.read().strip(); print(json.loads(t)["hookSpecificOutput"]["permissionDecision"] if t else "pass")')"
[ "$d" = "ask" ] || [ "$d" = "deny" ] && ok "careful hook runs past the stub ($d)" || bad "careful hook under stub: $d"
PATH="$TMP/WindowsApps:$TMP/realpy:$SYS" "$BIN/ez-doctor" > "$TMP/doctor-realpy.out" 2>&1
check "doctor: python works" grep -q "^ok    python works" "$TMP/doctor-realpy.out"
check "doctor: hooks ok (3)" grep -q "^ok    always-on hooks registered (3)" "$TMP/doctor-realpy.out"

echo "== Windows: py launcher only =="
fresh_home pylaunch
printf '#!/bin/sh\n[ "$1" = "-3" ] && shift\nexec "%s" "$@"\n' "$REALPY" > "$TMP/pylaunch/py"; chmod +x "$TMP/pylaunch/py"
PATH="$TMP/WindowsApps:$TMP/pylaunch:$SYS" "$ROOT/setup" > "$TMP/setup-py.out" 2>&1; rc=$?
[ "$rc" = "0" ] && ok "setup uses py -3 when that is all there is" || bad "setup py exit $rc"
check "py -3 saved" grep -qx -- "-3" "$CORE/python-path"

echo "== Windows: hook entries ask for Git Bash =="
fresh_home winshell
EZ_HOOK_SHELL=bash "$ROOT/bin/ez-settings-hook" add SessionStart "" "\"$CORE/bin/ez-session-start\"" >/dev/null
check "EZ_HOOK_SHELL adds shell: bash" grep -q '"shell": "bash"' "$SET"

echo "== Windows helpers are present and plain =="
for f in setup.cmd setup.ps1 install.ps1 install.sh; do check "$f exists" test -f "$ROOT/$f"; done
check "install.sh parses" bash -n "$ROOT/install.sh"
check "setup.cmd uses CRLF line endings" grep -q $'\r$' "$ROOT/setup.cmd"
echo
echo "passed: $pass   failed: $fail"
[ "$fail" -eq 0 ]
