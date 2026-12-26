#!/bin/zsh
# Rellena el correo de contacto y el nombre en todas las páginas.
# Uso: ./rellenar.sh "correo@ejemplo.com" "Tu nombre o estudio"
set -e
[[ $# -eq 2 ]] || { echo 'Uso: ./rellenar.sh "correo@ejemplo.com" "Tu nombre o estudio"'; exit 1; }
cd "$(dirname "$0")"
for f in *.html; do
  CORREO="$1" NOMBRE="$2" perl -pi -e 's/\{\{CORREO\}\}/$ENV{CORREO}/g; s/\{\{NOMBRE\}\}/$ENV{NOMBRE}/g' "$f"
done
if grep -q "{{" *.html; then echo "Quedan marcadores sin rellenar:"; grep -n "{{" *.html; else echo "Listo: correo y nombre rellenados en todas las páginas."; fi
