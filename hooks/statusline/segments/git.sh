#!/bin/bash
# git — segmento de statusline. Mostra a branch atual (roxo, sublinhado).
#
# Usa `git branch --show-current` no diretório da sessão; se vazio (fora de
# repo ou HEAD destacado), cai para workspace.git_worktree do JSON.

[ -z "${STATUSLINE_JSON:-}" ] && exit 0
command -v jq >/dev/null 2>&1 || exit 0

dir=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.workspace.current_dir // .cwd // empty' 2>/dev/null)

branch=""
if [ -n "$dir" ] && command -v git >/dev/null 2>&1; then
  # --no-optional-locks: o statusline roda a cada refresh e não deve
  # disputar o index.lock com git rodando em paralelo.
  branch=$(git --no-optional-locks -C "$dir" branch --show-current 2>/dev/null)
fi
if [ -z "$branch" ]; then
  branch=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.workspace.git_worktree // empty' 2>/dev/null)
fi
[ -z "$branch" ] && exit 0

printf '\033[4;38;5;133m%s\033[0m' "$branch"
