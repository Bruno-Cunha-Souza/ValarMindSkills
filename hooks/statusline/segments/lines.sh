#!/bin/bash
# lines — segmento de statusline. Linhas adicionadas (verde) e removidas
# (vermelho) na sessão, de cost.total_lines_added / total_lines_removed.

[ -z "${STATUSLINE_JSON:-}" ] && exit 0
command -v jq >/dev/null 2>&1 || exit 0

added=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.cost.total_lines_added // empty' 2>/dev/null)
removed=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.cost.total_lines_removed // empty' 2>/dev/null)
[ -z "$added$removed" ] && exit 0

printf '\033[38;5;70m%s\033[0m \033[38;5;240m|\033[0m \033[38;5;160m%s\033[0m' \
  "${added:-0}" "${removed:-0}"
