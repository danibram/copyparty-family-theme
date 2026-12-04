#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" ]]; then
  printf 'Uso: bash preview.sh /ruta/a/copyparty-sfx.py\n' >&2
  exit 1
fi

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
preview_dir=$(mktemp -d "${TMPDIR:-/tmp}/copyparty-family-theme.XXXXXX")
trap 'rm -rf -- "$preview_dir"' EXIT

assets="$preview_dir/theme"
files="$preview_dir/files"
mkdir -p "$assets" "$files/Documentos" "$preview_dir/state"
cat "$repo_dir/theme/icons.css" "$repo_dir/theme/family.css" > "$assets/archivos.css"
cp "$repo_dir/theme/archivos.js" "$assets/"
printf 'Prueba a seleccionar varios archivos y descargarlos en ZIP.\n' > "$files/README.md"
printf 'Este documento es un ejemplo.\n' > "$files/Documentos/Notas.txt"
printf 'nombre,cantidad\nCuadernos,2\n' > "$files/Inventario.csv"

admin_password=$(python3 -c 'from secrets import token_urlsafe; print(token_urlsafe(12))')
reader_password=$(python3 -c 'from secrets import token_urlsafe; print(token_urlsafe(12))')
printf 'Abre http://127.0.0.1:3929/\n'
printf 'Administración: demo / %s\nSolo lectura: lector / %s\n' "$admin_password" "$reader_password"

XDG_CONFIG_HOME="$preview_dir/state" python3 "$1" \
  -i 127.0.0.1 -p 3929 --http-only --no-robots --no-thumb \
  --name Archivos --lang spa --theme 3 --ui-filesz 7 --usernames \
  --shr /s --shr-site http://127.0.0.1:3929/ \
  -e2ds --hist "$preview_dir/state/history" \
  --html-head-s '<link rel="stylesheet" href="/.theme/archivos.css?ce">' \
  --js-browser /.theme/archivos.js --ui-norepl \
  -a "demo:$admin_password" -a "lector:$reader_password" \
  -v "$files::A,demo:r,lector:c,noscript" \
  -v "$assets:/.theme:r:c,shr_who=no"
