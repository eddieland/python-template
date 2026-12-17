#!/usr/bin/env bash
# Render the template into a directory with one variant's answers: ./scripts/render.sh default build/default.
# Copier renders the working tree, uncommitted changes included (--vcs-ref HEAD), and the rendered project is a git
# repository with one commit, as a new project would be.
set -euo pipefail

variant=$1
dest=$2

case $variant in
  default) answers=() ;;
  oldest) answers=(--data python_min=3.10 --data pypi=false --data docs=false) ;;
  *) echo "unknown variant: $variant" >&2; exit 2 ;;
esac

uvx copier copy --trust --defaults --vcs-ref HEAD --quiet \
  --data project_name=example-pkg --data "description=An example package rendered from the template" \
  "${answers[@]}" . "$dest"

git -C "$dest" init --quiet --initial-branch main
git -C "$dest" add --all
git -C "$dest" -c user.name=template -c user.email=template@example.com commit --quiet -m "chore: render the template"
