# EZStack one-line install for Windows. Paste this into PowerShell:
#   irm https://raw.githubusercontent.com/waelkinani/ezstack/main/install.ps1 | iex
#
# What it does, and nothing else:
#   1. Clones EZStack into %USERPROFILE%\ezstack with git (or runs git pull if it is already there).
#      Set EZSTACK_DIR first to use another folder.
#   2. Runs setup.ps1 from that folder, which finds Git Bash and runs "bash setup".
# The only network use is git clone or git pull from github.com.
# You can read this file first: https://github.com/waelkinani/ezstack/blob/main/install.ps1
# EZStack by EZBiz, a product line of EZTeck. MIT licensed.

& {
  $repo = 'https://github.com/waelkinani/ezstack.git'
  $dir = $env:EZSTACK_DIR
  if (-not $dir) { $dir = Join-Path $env:USERPROFILE 'ezstack' }

  Write-Host ''
  Write-Host 'EZStack install' -ForegroundColor Magenta

  $git = Get-Command git.exe -ErrorAction SilentlyContinue
  if (-not $git) {
    Write-Host 'Git is not installed. Claude Code on Windows needs it too.' -ForegroundColor Yellow
    Write-Host '  1. Download Git for Windows from https://git-scm.com/downloads/win'
    Write-Host '  2. Install it with the default options.'
    Write-Host '  3. Open a new PowerShell window and paste the install line again.'
    return
  }

  if (Test-Path (Join-Path $dir '.git')) {
    Write-Host "Updating $dir"
    git -C $dir pull --ff-only
  } elseif (Test-Path $dir) {
    Write-Host "$dir already exists and is not an EZStack clone. Move it, or set EZSTACK_DIR to another folder." -ForegroundColor Yellow
    return
  } else {
    Write-Host "Downloading EZStack into $dir"
    git clone --depth 1 $repo $dir
  }
  if ($LASTEXITCODE -ne 0) {
    Write-Host 'git did not finish. Check your internet connection and try again.' -ForegroundColor Red
    return
  }

  # A child PowerShell with Bypass, so the default script policy does not block setup.ps1.
  powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $dir 'setup.ps1')
  Write-Host ''
  Write-Host "EZStack source folder: $dir  (keep it; to update later, run the same install line again)"
}
