#!/usr/bin/env sh
# Instala as seis skills preservando referências entre pastas.
set -eu
cd "$(dirname "$0")/.."
dest="${HOME}/.claude/skills"
mkdir -p "$dest"
for name in product-experience produto-fluxos design-visual componentes-interacoes navegacao-responsividade auditoria-ux-ui; do
  mkdir -p "$dest/$name"
  cp -R "skills/$name/." "$dest/$name/"
done
echo "Seis skills instaladas em $dest."
