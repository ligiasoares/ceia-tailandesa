#!/bin/sh
# Envia as mudanças. O Cloudflare publica sozinho em https://ceia-tailandesa.pages.dev/
set -e
cd "$(dirname "$0")"
git add index.html img publicar.sh .gitignore
git diff --cached --quiet || git commit -qm "Atualiza a página"
git push -q origin main
