#!/bin/sh
set -eu

root=$(git rev-parse --show-toplevel)
worktree="${root}-linked-node-modules-worktree"

if [ -e "$worktree" ]; then
  printf 'Refusing to overwrite existing path: %s\n' "$worktree" >&2
  exit 1
fi

git worktree add --detach "$worktree" HEAD
ln -s "$root/node_modules" "$worktree/node_modules"

printf 'Base checkout: %s\n' "$root"
printf 'Worktree: %s\n' "$worktree"
printf 'node_modules -> %s\n' "$(readlink "$worktree/node_modules")"
printf 'Cleanup: git -C %s worktree remove %s\n' "$root" "$worktree"

cd "$worktree"
pnpm dev
