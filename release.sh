#!/bin/bash
# Publica en la Chrome Web Store: pushea main y crea el tag con la versión del manifest.
set -e
version=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' src/manifest.json)
[ -n "$(git status --porcelain)" ] && { echo "Hay cambios sin commitear"; exit 1; }
git push origin main
git tag "$version"
git push origin "$version"
echo "Tag $version pusheado: gh run watch para seguir el workflow"
