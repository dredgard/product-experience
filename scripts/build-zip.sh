#!/usr/bin/env sh
# Gera dist/product-experience.zip para upload no claude.ai e no ChatGPT.
# O ZIP contém a pasta product-experience/ no topo, com SKILL.md dentro.
set -e
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/product-experience.zip
cd skills
zip -r ../dist/product-experience.zip product-experience -x '*.DS_Store'
echo "Gerado: dist/product-experience.zip"
