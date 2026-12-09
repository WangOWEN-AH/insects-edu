param([string]$Repo, [string]$Branch = "main")
$ErrorActionPreference = 'Continue'
$git = "D:\Git\cmd\git.exe"
$site = $PSScriptRoot

if (-not $Repo) { $Repo = Read-Host "Repo URL (e.g. git@github.com:user/insects-edu.git)" }
if (-not $Repo) { Write-Host "No repo URL, exit"; exit 1 }

Write-Host "=== 1/4 init ===" -ForegroundColor Cyan
if (-not (Test-Path "$site\.git")) {
    & $git -C $site init -q
    & $git -C $site checkout -b $Branch 2>$null
}

Write-Host "=== 2/4 add + commit ===" -ForegroundColor Cyan
& $git -C $site add -A
& $git -C $site commit -m "deploy: insects edu plan site" 2>$null

Write-Host "=== 3/4 remote ===" -ForegroundColor Cyan
$remotes = & $git -C $site remote
if ($remotes -notcontains "origin") { & $git -C $site remote add origin $Repo }
else { & $git -C $site remote set-url origin $Repo }

Write-Host "=== 4/4 push ===" -ForegroundColor Cyan
& $git -C $site push -u origin $Branch
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Push failed. Check:" -ForegroundColor Yellow
    Write-Host "  1. Run D:\Git\allow_git.bat first (Controlled Folder Access)"
    Write-Host "  2. SSH key not added to GitHub, or wrong repo URL"
    exit 1
}

$name = ($Repo -split '[:/]')[-1] -replace '\.git$',''
$user = ($Repo -split '[:/]')[-2]
Write-Host ""
Write-Host "Pushed. Now set Settings - Pages - Source: $Branch / (root)" -ForegroundColor Green
Write-Host "URL: https://$user.github.io/$name/" -ForegroundColor Green