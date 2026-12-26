# 韩晓寒录屏软件 - 卸载脚本
$ErrorActionPreference = "SilentlyContinue"
$AppName = "韩晓寒录屏软件"
$AppId = "HanXiaohanRecorder"
$InstallDir = Join-Path $env:LOCALAPPDATA "Programs\$AppId"

Write-Host "==> 卸载 $AppName"

Get-Process | Where-Object { $_.ProcessName -eq $AppName } | ForEach-Object { $_.Kill(); Start-Sleep -Milliseconds 400 }

foreach ($lnk in @((Join-Path ([Environment]::GetFolderPath("Desktop")) "$AppName.lnk"),
                   (Join-Path ([Environment]::GetFolderPath("Programs")) "$AppName.lnk"))) {
    if (Test-Path $lnk) { Remove-Item -Force $lnk; Write-Host "    已删除 $lnk" }
}

$UninstallKey = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\$AppId"
if (Test-Path $UninstallKey) { Remove-Item -Recurse -Force $UninstallKey }

if (Test-Path $InstallDir) {
    Remove-Item -Recurse -Force $InstallDir
    Write-Host "    已删除 $InstallDir"
}

Write-Host "==> 已卸载。配置与日志保留在 $env:APPDATA\$AppId（可手动删除）" -ForegroundColor Green
