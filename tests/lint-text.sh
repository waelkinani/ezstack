#!/usr/bin/env bash
# Text and structure lint for EZStack. Fails on emojis, em or en dashes, arrows,
# wrong spellings of the brand names, and broken skill headers.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
python3 - << 'PY'
import os, re, sys

root = os.getcwd()
problems = []
files = []
for d, dirs, names in os.walk(root):
    dirs[:] = [x for x in dirs if x not in (".git", "node_modules", "tmp")]
    for n in names:
        files.append(os.path.join(d, n))

emoji = re.compile("[\U0001F300-\U0001FAFF\u2600-\u27BF\u2B00-\u2BFF\uFE0F\u200D\u2190-\u21FF\u2900-\u297F\u27F0-\u27FF]")
bad_brand = re.compile(r"\b(Ezteck|EzTeck|EZteck|Ezbiz|EzBiz|EZbiz|Ezstack|EzStack|EZstack)\b")

for f in files:
    rel = os.path.relpath(f, root)
    if rel == "tests/lint-text.sh":
        continue
    try:
        text = open(f, encoding="utf-8").read()
    except (UnicodeDecodeError, OSError):
        continue
    for n, line in enumerate(text.splitlines(), 1):
        if "\u2014" in line or "\u2013" in line:
            problems.append("%s:%d em or en dash" % (rel, n))
        if emoji.search(line):
            problems.append("%s:%d emoji or arrow symbol" % (rel, n))
        if re.search(r"(->|=>|<-|-->)", line) and not rel.startswith("tests/lint"):
            # allow shell redirects like 2>&1 and ">" but not literal arrows
            problems.append("%s:%d arrow-like text" % (rel, n))
        if bad_brand.search(line):
            problems.append("%s:%d brand spelling" % (rel, n))

# Skill headers.
skills_dir = os.path.join(root, "skills")
for name in sorted(os.listdir(skills_dir)):
    p = os.path.join(skills_dir, name, "SKILL.md")
    if not os.path.isfile(p):
        problems.append("skills/%s: missing SKILL.md" % name)
        continue
    text = open(p, encoding="utf-8").read()
    m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    if not m:
        problems.append("skills/%s: no frontmatter" % name)
        continue
    head = m.group(1)
    try:
        import yaml
        data = yaml.safe_load(head)
    except ImportError:
        data = {}
        for line in head.splitlines():
            if re.match(r"^[a-z-]+:", line):
                k, _, v = line.partition(":")
                data[k] = v.strip().strip('"')
    except Exception as e:
        problems.append("skills/%s: frontmatter is not valid YAML (%s)" % (name, e))
        continue
    if data.get("name") != name:
        problems.append("skills/%s: name field %r does not match folder" % (name, data.get("name")))
    if not data.get("description"):
        problems.append("skills/%s: missing description" % name)
    if data.get("license") != "MIT":
        problems.append("skills/%s: license should be MIT" % name)
    lines = text.count("\n")
    if lines < 40 or lines > 160:
        problems.append("skills/%s: %d lines, expected 40 to 160" % (name, lines))
    for need in ("In plain English", "Approval gate", "Hard rules"):
        if need not in text:
            problems.append("skills/%s: missing section text %r" % (name, need))
    # Every tool path in a skill must exist in bin/.
    for tool in set(re.findall(r"ezstack/bin/(ez-[a-z-]+)", text)):
        if not os.path.exists(os.path.join(root, "bin", tool)):
            problems.append("skills/%s: references missing tool %s" % (name, tool))

if problems:
    print("\n".join(problems))
    print("\nlint failed: %d problem(s)" % len(problems))
    sys.exit(1)
print("lint ok: %d files checked" % len(files))
PY
