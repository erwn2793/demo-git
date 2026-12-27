#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ -f .git/MERGE_HEAD ]; then
  git merge --abort
fi

git switch develop
git reset --hard antes-conflicto
git switch develop

echo
echo "Repo restaurado al punto de partida de la clase."
git status
git log --oneline --graph --all --decorate
