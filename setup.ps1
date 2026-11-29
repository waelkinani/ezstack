# EZStack quick setup for Windows.
# Easiest: double-click setup.cmd in this folder. Or, in PowerShell:
#   powershell -ExecutionPolicy Bypass -File .\setup.ps1
# It finds Git Bash, checks for a real Python 3, and runs "bash setup" for you.
# Extra arguments go to setup, for example: .\setup.ps1 --dry-run
# It installs into your user folder (%USERPROFILE%\.claude\skills) and sends nothing anywhere.
# EZStack by EZBiz, a product line of EZTeck. MIT licensed.

$here = Split-Path -Parent $MyInvocation.MyCommand.Path

function Find-GitBash {
  $list = @()
  if ($env:CLAUDE_CODE_GIT_BASH_PATH) { $list += $env:CLAUDE_CODE_GIT_BASH_PATH }
  foreach ($root in @($env:ProgramFiles, $env:ProgramW6432, ${env:ProgramFiles(x86)}, (Join-Path $env:LOCALAPPDATA 'Programs'))) {
    if ($root) { $list += (Join-Path $root 'Git\bin\bash.exe') }
  }
  $git = Get-Command git.exe -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($git) {
    # git.exe lives in Git\cmd or Git\mingw64\bin. bash.exe lives in Git\bin.
    $d = Split-Path -Parent $git.Source
    for ($i = 0; $i -lt 3; $i++) {
      $d = Split-Path -Parent $d
      if ($d) { $list += (Join-Path $d 'bin\bash.exe') }
    }
  }
  foreach ($c in $list) {
    # Never pick C:\Windows\System32\bash.exe, which is WSL, not Git Bash.
    if ($c -and ($c -notlike "*\System32\*") -and (Test-Path $c)) { return $c }
  }
  return $null
}

function Test-RealPython([string]$exe, [string[]]$extra) {
  # The Microsoft Store shortcut fails this test, a real Python passes it.
  $old = $ErrorActionPreference
  $ErrorActionPreference = 'Continue'
  try {
    & $exe @extra -c "import sys; sys.exit(0 if sys.version_info[0] == 3 else 1)" 2>$null | Out-Null
    return ($LASTEXITCODE -eq 0)
  } catch {
    return $false
  } finally {
    $ErrorActionPreference = $old
  }
}

function Find-Python {
  foreach ($name in @('python3', 'python')) {
    foreach ($cmd in @(Get-Command "$name.exe" -All -ErrorAction SilentlyContinue)) {
      if (Test-RealPython $cmd.Source @()) { return $cmd.Source }
    }
  }
  $py = Get-Command py.exe -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($py -and (Test-RealPython $py.Source @('-3'))) { return 'py -3' }
  return $null
}

Write-Host ''
Write-Host 'EZStack quick setup for Windows' -ForegroundColor Magenta
Write-Host '-------------------------------'

$bash = Find-GitBash
if (-not $bash) {
  Write-Host ''
  Write-Host 'Git Bash was not found.' -ForegroundColor Yellow
  Write-Host 'Claude Code on Windows uses Git Bash too, so install it once:'
  Write-Host '  1. Download Git for Windows from https://git-scm.com/downloads/win'
  Write-Host '  2. Install it with the default options.'
  Write-Host '  3. Run this setup again.'
  exit 1
}
Write-Host "Git Bash: $bash"

$python = Find-Python
if ($python) {
  Write-Host "Python:   $python"
} else {
  Write-Host 'Python:   not found (the Microsoft Store shortcut does not count)' -ForegroundColor Yellow
  Write-Host '          The skills will still install. The 3 safety hooks need Python.'
}

$script = (Join-Path $here 'setup') -replace '\\', '/'
if (-not (Test-Path (Join-Path $here 'setup'))) {
  Write-Host "Cannot find the setup file next to setup.ps1 ($here)." -ForegroundColor Red
  exit 1
}
Write-Host ''
& $bash $script @args
$rc = $LASTEXITCODE

Write-Host ''
if ($rc -eq 0) {
  Write-Host 'DONE. EZStack is installed.' -ForegroundColor Green
  Write-Host 'Restart Claude Code, open it in ANY project folder, and type /ez-start'
} elseif ($rc -eq 3) {
  Write-Host 'ALMOST DONE. The skills are installed, but the safety hooks are not on yet.' -ForegroundColor Yellow
  Write-Host 'Install Python 3 from https://www.python.org/downloads/'
  Write-Host 'On the first installer screen, tick "Add python.exe to PATH".'
  Write-Host 'Then run this setup again (double-click setup.cmd).'
} else {
  Write-Host "Setup stopped with an error (code $rc). Read the message above." -ForegroundColor Red
  Write-Host 'Help: https://github.com/waelkinani/ezstack/blob/main/docs/troubleshooting.md'
}
exit $rc
