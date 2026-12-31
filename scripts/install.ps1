# Instala as seis skills preservando referências entre pastas.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $HOME '.claude\skills'
$names = @('product-experience','produto-fluxos','design-visual','componentes-interacoes','navegacao-responsividade','auditoria-ux-ui')
foreach ($name in $names) {
    $target = Join-Path $dest $name
    New-Item -ItemType Directory -Force $target | Out-Null
    Copy-Item -Path (Join-Path $root "skills\$name\*") -Destination $target -Recurse -Force
}
Write-Host "Seis skills instaladas em $dest."
