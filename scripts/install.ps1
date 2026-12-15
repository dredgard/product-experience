# Instalação manual no Claude Code (Windows), sem o sistema de plugins.
# Copia a skill para %USERPROFILE%\.claude\skills\product-experience (vale para todos os projetos).
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$skills = Join-Path $HOME '.claude\skills'
$dest = Join-Path $skills 'product-experience'
New-Item -ItemType Directory -Force $skills | Out-Null
if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
Copy-Item (Join-Path $root 'skills\product-experience') $dest -Recurse
Write-Host "Instalado em $dest. Abra uma nova sessão do Claude Code."
