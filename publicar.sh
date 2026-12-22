#!/bin/sh
# Publica a página no GitHub Pages (o endereço fica PÚBLICO) e gera o QR Code.
# Rode de novo sempre que mudar algo.
set -e
cd "$(dirname "$0")"
REPO=ceia-tailandesa
USUARIO=$(gh api user -q .login)
[ -d .git ] || git init -q -b main
git add index.html img publicar.sh .gitignore
git diff --cached --quiet || git commit -qm "Atualiza a página"
git remote get-url origin >/dev/null 2>&1 || gh repo create "$REPO" --public --source=. --remote=origin
git push -q -u origin main
gh api "repos/$USUARIO/$REPO/pages" >/dev/null 2>&1 || gh api -X POST "repos/$USUARIO/$REPO/pages" -f 'source[branch]=main' -f 'source[path]=/' >/dev/null
URL="https://$USUARIO.github.io/$REPO/"
[ -d .venv ] || { python3 -m venv .venv && .venv/bin/pip -q install "qrcode[pil]"; }
.venv/bin/python -c "import qrcode,sys; q=qrcode.QRCode(error_correction=qrcode.constants.ERROR_CORRECT_Q,box_size=30,border=4); q.add_data(sys.argv[1]); q.make_image(fill_color='#173a2b',back_color='white').save('qrcode.png')" "$URL"
echo "Endereço: $URL  (leva 1 a 2 minutos para entrar no ar)"
echo "QR Code:  $PWD/qrcode.png"
