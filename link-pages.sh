#!/bin/bash
set -eu
cd "$(dirname "$0")"
url=${1%/}/
[[ "$url" =~ ^https://[a-zA-Z0-9.-]+(/[a-zA-Z0-9._/-]*)/$ || "$url" =~ ^https://[a-zA-Z0-9.-]+/$ ]] || { echo "Pasá la URL HTTPS de Pages"; exit 1; }
page=$(curl -fsSL "$url")
[[ "$page" == *'Ezequiel Steger · Engineering workspace'* && "$page" == *'function openFile('* ]] || { echo 'El portfolio aún no está disponible en esa URL. README intacto.'; exit 1; }
grep -q '<!-- workspace -->' README.md || { echo 'Revisá README.md, falta el marcador.'; exit 1; }
sed -i "s|<!-- workspace -->|**[Open interactive portfolio ↗]($url)**|" README.md
echo 'Enlace verificado y agregado. Revisá git diff README.md'
