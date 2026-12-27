#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ -f .git/MERGE_HEAD ]; then
  echo "Ya hay un merge en curso. Resuélvelo o ejecuta: git merge --abort"
  git status
  exit 1
fi

if [ -n "$(git status --porcelain)" ]; then
  echo "El árbol de trabajo tiene cambios. Deja el repo limpio antes de abrir el conflicto."
  git status
  exit 1
fi

git switch develop
git merge feature/menu-luis --no-edit
git merge feature/menu-ana --no-edit || true

echo
echo "Conflicto abierto en carta.txt"
echo "Revisa los marcadores <<<<<<< ======= >>>>>>> y el estado con: git status"
echo
git status
echo
echo "----- carta.txt -----"
cat carta.txt
