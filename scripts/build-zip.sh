#!/usr/bin/env sh
# Gera dois pacotes em dist/:
#  - product-experience.zip        apenas coordenadora (arquitetura completa não validada no claude.ai): pasta product-experience/ no topo
#  - product-experience-plugin.zip formato plugin (ChatGPT): .claude-plugin/plugin.json + skills/
set -e
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/product-experience.zip dist/product-experience-plugin.zip
(cd skills && zip -r ../dist/product-experience.zip product-experience -x '*.DS_Store')
zip -r dist/product-experience-plugin.zip .claude-plugin/plugin.json skills -x '*.DS_Store'
echo "Gerados: dist/product-experience.zip e dist/product-experience-plugin.zip"
