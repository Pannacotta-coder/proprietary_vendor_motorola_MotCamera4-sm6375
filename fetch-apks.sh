#!/usr/bin/env bash
# Descarga los APK de Moto Camera 4 (release motcamera4-apks) y los extrae aqui.
set -euo pipefail

REPO="Pannacotta-coder/proprietary_vendor_motorola_MotCamera4-sm6375"
TAG="motcamera4-apks"
HERE=$(cd -- "$(dirname -- "$0")" && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

echo "== Descargando partes (3 GB)"
for p in motcamera4-full.tar.part-aa motcamera4-full.tar.part-ab SHA256SUMS.parts; do
    gh release download "$TAG" --repo "$REPO" --pattern "$p" --clobber -D "$TMP"
done

echo "== Verificando"
( cd "$TMP" && sha256sum -c SHA256SUMS.parts )

echo "== Extrayendo"
cat "$TMP"/motcamera4-full.tar.part-* | tar -xf - -C "$HERE"
echo "== Listo: $(find "$HERE" -name '*.apk' | wc -l) APK"
