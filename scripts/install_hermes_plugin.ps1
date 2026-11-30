# Copies the knowledge-hub Hermes plugin and lecture-notes skill into Hermes (no config changes).
$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "..\hermes_plugin\knowledge_hub"
$dest = Join-Path $env:LOCALAPPDATA "hermes\plugins\knowledge-hub"
New-Item -ItemType Directory -Force $dest | Out-Null
# Files dropped from the plugin must not linger in the installed copy.
$keep = (Get-ChildItem $src -File).Name
Get-ChildItem $dest -File | Where-Object { $_.Name -notin $keep } | Remove-Item
Get-ChildItem $src -File | Where-Object { $_.Extension -in ".py", ".yaml" } | Copy-Item -Destination $dest -Force
Write-Host "Copied plugin to $dest"
Get-ChildItem $dest | Select-Object Name

$skillSrc = Join-Path $PSScriptRoot "..\hermes_plugin\skills\lecture-notes\SKILL.md"
if (Test-Path $skillSrc) {
    $skillDest = Join-Path $env:LOCALAPPDATA "hermes\skills\note-taking\lecture-notes"
    New-Item -ItemType Directory -Force $skillDest | Out-Null
    Copy-Item $skillSrc -Destination (Join-Path $skillDest "SKILL.md") -Force
    Write-Host "Copied lecture-notes skill to $skillDest"
}
