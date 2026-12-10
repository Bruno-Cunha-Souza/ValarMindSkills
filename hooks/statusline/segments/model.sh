#!/bin/bash
# model — segmento de statusline. Nome do modelo seguido do nível de effort
# (quando presente), ex.: "Opus 5.5  high".

[ -z "${STATUSLINE_JSON:-}" ] && exit 0
command -v jq >/dev/null 2>&1 || exit 0

name=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.model.display_name // empty' 2>/dev/null)
effort=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.effort.level // empty' 2>/dev/null)
[ -z "$name" ] && exit 0

if [ -n "$effort" ]; then
  printf '%s  %s' "$name" "$effort"
else
  printf '%s' "$name"
fi
