# Turbopack external `node_modules` worktree reproduction

Minimal reproduction for a Next.js Turbopack development server rejecting a Git
worktree whose `node_modules` is shared from the main checkout through a symlink.

The base checkout starts normally. The generated worktree fails before compilation
with:

```text
Symlink [project]/node_modules is invalid, it points out of the filesystem root
```

## Reproduce

```bash
pnpm install
./reproduce.sh
```

The script creates a sibling Git worktree, links its `node_modules` to this checkout,
and runs `next dev` from that worktree. It prints the cleanup command before exiting.

Verified with `next@16.4.0-canary.12` on macOS arm64.
