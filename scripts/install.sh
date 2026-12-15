#!/usr/bin/env sh
# Instalação manual no Claude Code (macOS/Linux), sem o sistema de plugins.
# Copia a skill para ~/.claude/skills/product-experience (vale para todos os projetos).
set -e
cd "$(dirname "$0")/.."
DEST="$HOME/.claude/skills/product-experience"
mkdir -p "$HOME/.claude/skills"
rm -rf "$DEST"
cp -R skills/product-experience "$DEST"
echo "Instalado em $DEST. Abra uma nova sessão do Claude Code."
