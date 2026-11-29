<#
.SYNOPSIS
  Release builder for ETS2 / ATS Stream Overlay Cockpit v0.0.5.
  Copyright (c) 2026 FooZzee. All Rights Reserved. Licensed under Proprietary Freeware License.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

$ScriptPath = if ($MyInvocation.MyCommand.Path -and (Test-Path -LiteralPath $MyInvocation.MyCommand.Path)) {
    $MyInvocation.MyCommand.Path
} elseif ($PSScriptRoot) {
    Join-Path $PSScriptRoot 'build-release.ps1'
} else {
    Join-Path (Get-Location).Path 'scripts\build-release.ps1'
}

$Root = Split-Path -Parent (Split-Path -Parent $ScriptPath)
$Version = 'v0.0.5'
$PubGh = Join-Path $Root '_publish_github'
$DistGh = Join-Path $Root '_dist_github'
$PubRel = Join-Path $Root '_publish_release'
$StageZip = Join-Path $Root '_stage_zip_tmp'
$LogoPath = Join-Path $Root 'assets\img\logo.png'

foreach ($reqAsset in @('assets\img\logo.png', 'assets\img\Stream_Overlay_Cockpit_RU.jpg', 'assets\img\Stream_Overlay_Cockpit_EN.jpg', 'assets\img\rTruckSim.png')) {
    $fullReq = Join-Path $Root $reqAsset
    if (-not (Test-Path -LiteralPath $fullReq)) {
        throw "Required release asset not found: $fullReq"
    }
}

# 1. Гарантируем UTF-8 with BOM на всех .ps1 скриптах
$utf8Bom = New-Object System.Text.UTF8Encoding($true)
Get-ChildItem -Path (Join-Path $Root 'scripts') -Filter '*.ps1' | ForEach-Object {
    $txt = [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8)
    [System.IO.File]::WriteAllText($_.FullName, $txt, $utf8Bom)
}
$rootBuildPs1 = Join-Path $Root 'build-release.ps1'
if (Test-Path -LiteralPath $rootBuildPs1) {
    $txt = [System.IO.File]::ReadAllText($rootBuildPs1, [System.Text.Encoding]::UTF8)
    [System.IO.File]::WriteAllText($rootBuildPs1, $txt, $utf8Bom)
}

# 2. Чистая сборка _publish_github и _stage_zip_tmp
foreach ($dir in @($PubGh, $StageZip)) {
    if (Test-Path -LiteralPath $dir) { Remove-Item -LiteralPath $dir -Recurse -Force }
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}
if (-not (Test-Path -LiteralPath $PubRel)) {
    New-Item -ItemType Directory -Path $PubRel -Force | Out-Null
} else {
    Get-ChildItem -Path $PubRel -Filter 'RELEASE_NOTES_v*.md' -ErrorAction SilentlyContinue | Remove-Item -Force
}

# 3. Синхронизация _dist_github (строго сохраняя .git и .gitattributes)
if (-not (Test-Path -LiteralPath $DistGh)) { New-Item -ItemType Directory -Path $DistGh -Force | Out-Null }
Get-ChildItem -Path $DistGh -Force | Where-Object { $_.Name -notin @('.git', '.gitattributes') } | ForEach-Object {
    Remove-Item -LiteralPath $_.FullName -Recurse -Force
}

$repoDirs = @('assets', 'redist', 'scripts', 'build-installer')
foreach ($d in $repoDirs) {
    Copy-Item -Path (Join-Path $Root $d) -Destination (Join-Path $PubGh $d) -Recurse -Force
    Copy-Item -Path (Join-Path $Root $d) -Destination (Join-Path $DistGh $d) -Recurse -Force
}

$repoRootFiles = @(
    '.gitignore', 'build-and-install-plugin.bat', 'CHANGELOG.en.md', 'CHANGELOG.md', 'CHANGELOG.ru.md',
    'commands.en.md', 'commands.md', 'commands.ru.md', 'config.example.js', 'Configure-Overlay.bat',
    'Configure-Overlay.vbs', 'ets2-desktop.html', 'Install-Overlay.bat', 'LICENSE',
    'README.en.md', 'README.md', 'README.ru.md', "RELEASE_NOTES_$Version.md",
    'Start-Overlay.bat', 'start-telemetry.bat', 'Update-Overlay.bat'
)
foreach ($f in $repoRootFiles) {
    $src = Join-Path $Root $f
    if (-not (Test-Path -LiteralPath $src)) { throw "Missing required repo file: $f" }
    Copy-Item -LiteralPath $src -Destination (Join-Path $PubGh $f) -Force
    Copy-Item -LiteralPath $src -Destination (Join-Path $DistGh $f) -Force
}

# 4. Строгая очистка состава _stage_zip_tmp (ТОЛЬКО рабочие файлы оверлея для portable .zip и Setup .exe)
Copy-Item -Path (Join-Path $Root 'redist') -Destination (Join-Path $StageZip 'redist') -Recurse -Force

$stageScripts = Join-Path $StageZip 'scripts'
New-Item -ItemType Directory -Path $stageScripts -Force | Out-Null
Get-ChildItem -Path (Join-Path $Root 'scripts') -File | Where-Object { $_.Name -ne 'build-release.ps1' } | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $stageScripts $_.Name) -Force
}

foreach ($assetSub in @('css', 'fonts', 'js', 'sounds')) {
    $srcSub = Join-Path $Root "assets\$assetSub"
    if (Test-Path -LiteralPath $srcSub) {
        Copy-Item -Path $srcSub -Destination (Join-Path $StageZip "assets\$assetSub") -Recurse -Force
    }
}

$stageIcons = Join-Path $StageZip 'assets\icons'
New-Item -ItemType Directory -Path $stageIcons -Force | Out-Null
Get-ChildItem -Path (Join-Path $Root 'assets\icons') -Filter '*.ico' -File | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $stageIcons $_.Name) -Force
}

$stageImg = Join-Path $StageZip 'assets\img'
New-Item -ItemType Directory -Path $stageImg -Force | Out-Null
foreach ($runtimeImg in @('logo.png', 'pipboy-logo.png')) {
    $imgSrc = Join-Path $Root "assets\img\$runtimeImg"
    if (Test-Path -LiteralPath $imgSrc) {
        Copy-Item -LiteralPath $imgSrc -Destination (Join-Path $stageImg $runtimeImg) -Force
    }
}

$runtimeRootFiles = @(
    'build-and-install-plugin.bat', 'CHANGELOG.en.md', 'CHANGELOG.ru.md',
    'commands.en.md', 'commands.ru.md', 'config.example.js', 'Configure-Overlay.bat',
    'Configure-Overlay.vbs', 'ets2-desktop.html', 'Install-Overlay.bat', 'LICENSE',
    'Start-Overlay.bat', 'start-telemetry.bat', 'Update-Overlay.bat'
)
foreach ($f in $runtimeRootFiles) {
    $src = Join-Path $Root $f
    if (-not (Test-Path -LiteralPath $src)) { throw "Missing required runtime file: $f" }
    Copy-Item -LiteralPath $src -Destination (Join-Path $StageZip $f) -Force
}

# 5. Упаковка пользовательского ZIP
$zipPath = Join-Path $PubRel "Stream_Overlay_Cockpit-$Version.zip"
if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath -Force }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($StageZip, $zipPath, [System.IO.Compression.CompressionLevel]::Optimal, $false)
Remove-Item -LiteralPath $StageZip -Recurse -Force

Copy-Item -LiteralPath (Join-Path $Root "RELEASE_NOTES_$Version.md") -Destination (Join-Path $PubRel "RELEASE_NOTES_$Version.md") -Force

# 6. Компиляция EXE-установщика через csc.exe с вшитым логотипом InstallerLogo.png
$csc = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$wpfDir = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319\WPF'
$exePath = Join-Path $PubRel "Stream_Overlay_Cockpit_Setup_$Version.exe"
if (Test-Path -LiteralPath $exePath) { Remove-Item -LiteralPath $exePath -Force }

& $csc /nologo /target:winexe /platform:anycpu /optimize+ `
    "/out:$exePath" `
    "/win32icon:$(Join-Path $Root 'build-installer\app.ico')" `
    "/resource:$zipPath,OverlayPackage.zip" `
    "/resource:$LogoPath,InstallerLogo.png" `
    "/r:System.dll" `
    "/r:System.Core.dll" `
    "/r:System.Drawing.dll" `
    "/r:System.Windows.Forms.dll" `
    "/r:System.IO.Compression.dll" `
    "/r:System.IO.Compression.FileSystem.dll" `
    "/r:System.Xaml.dll" `
    "/r:$wpfDir\PresentationFramework.dll" `
    "/r:$wpfDir\PresentationCore.dll" `
    "/r:$wpfDir\WindowsBase.dll" `
    "$(Join-Path $Root 'build-installer\InstallerApp.cs')"

if ($LASTEXITCODE -ne 0) { throw "csc.exe failed with exit code $LASTEXITCODE" }
Write-Output "RELEASE_BUILD_SUCCESS=True"
