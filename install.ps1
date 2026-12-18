#Requires -Version 5.1
# Установка настроек Zed из этого репозитория.
# Запуск: powershell -ExecutionPolicy Bypass -File .\install.ps1

$ErrorActionPreference = "Stop"

$repoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$zedDir = Join-Path $env:APPDATA "Zed"

New-Item -ItemType Directory -Force -Path $zedDir | Out-Null

function Install-ZedFile {
    param(
        [Parameter(Mandatory = $true)][string]$Source,
        [Parameter(Mandatory = $true)][string]$Destination
    )

    if (-not (Test-Path $Source)) {
        Write-Warning "Не найден файл: $Source"
        return
    }

    if (Test-Path $Destination) {
        $backup = "$Destination.bak-" + (Get-Date -Format "yyyyMMdd-HHmmss")
        Copy-Item -Path $Destination -Destination $backup -Force
        Write-Host "Бэкап: $backup"
    }

    Copy-Item -Path $Source -Destination $Destination -Force
    Write-Host "Установлено: $Destination"
}

Install-ZedFile -Source (Join-Path $repoDir "zed\settings.json") -Destination (Join-Path $zedDir "settings.json")
Install-ZedFile -Source (Join-Path $repoDir "zed\AGENTS.md") -Destination (Join-Path $zedDir "AGENTS.md")

$extensionsFile = Join-Path $repoDir "zed\extensions.txt"
if (Test-Path $extensionsFile) {
    Write-Host ""
    Write-Host "Расширения — установи через 'zed: extensions':"
    Get-Content $extensionsFile |
        Where-Object { $_ -and -not $_.StartsWith("#") } |
        ForEach-Object { Write-Host "  - $_" }
}

Write-Host ""
Write-Host "Готово. Перезапусти Zed, чтобы настройки применились."
Write-Host "Не забудь поставить шрифт JetBrains Mono: https://www.jetbrains.com/lp/mono/"
