#!/bin/sh
# Envia as mudanças ao GitHub. Para irem ao ar, é preciso disparar o deploy no Cloudflare Pages (projeto ceia-tailandesa).
set -e
cd "$(dirname "$0")"
git add index.html img publicar.sh .gitignore
git diff --cached --quiet || git commit -qm "Atualiza a página"
git push -q origin main
