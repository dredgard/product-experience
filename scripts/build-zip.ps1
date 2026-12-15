# Gera dist\product-experience.zip para upload no claude.ai e no ChatGPT.
# O ZIP contém a pasta product-experience/ no topo, com SKILL.md dentro.
# Usa barras "/" nos caminhos internos (Compress-Archive do PowerShell 5.1 usa "\", o que quebra uploads).
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'skills\product-experience'
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
$zipPath = Join-Path $dist 'product-experience.zip'
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
$zip = [IO.Compression.ZipFile]::Open($zipPath, 'Create')
try {
    Get-ChildItem $src -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring($src.Length + 1) -replace '\\', '/'
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, "product-experience/$rel") | Out-Null
    }
} finally { $zip.Dispose() }
Write-Host "Gerado: $zipPath"
