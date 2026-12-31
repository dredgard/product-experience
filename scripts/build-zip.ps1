# Gera dois pacotes em dist\:
#  - product-experience.zip        somente coordenadora (claude.ai não validado): pasta product-experience/ no topo
#  - product-experience-plugin.zip formato plugin: manifesto e todas as seis skills
# Usa barras "/" nos caminhos internos (Compress-Archive do PowerShell 5.1 usa "\", o que quebra uploads).
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'skills\product-experience'
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null

function New-Zip($zipPath, $entries) {
    if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
    $zip = [IO.Compression.ZipFile]::Open($zipPath, 'Create')
    try {
        foreach ($e in $entries) {
            [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $e.File, $e.Name) | Out-Null
        }
    } finally { $zip.Dispose() }
    Write-Host "Gerado: $zipPath"
}

$skillFiles = Get-ChildItem $src -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring($src.Length + 1) -replace '\\', '/'
    [pscustomobject]@{ File = $_.FullName; Rel = $rel }
}

New-Zip (Join-Path $dist 'product-experience.zip') ($skillFiles | ForEach-Object {
    @{ File = $_.File; Name = "product-experience/$($_.Rel)" } })

$pluginEntries = @(@{ File = (Join-Path $root '.claude-plugin\plugin.json'); Name = '.claude-plugin/plugin.json' })
$skillsRoot = Join-Path $root 'skills'
$pluginEntries += Get-ChildItem $skillsRoot -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring($skillsRoot.Length + 1) -replace '\\', '/'
    @{ File = $_.FullName; Name = "skills/$rel" }
}
New-Zip (Join-Path $dist 'product-experience-plugin.zip') $pluginEntries
