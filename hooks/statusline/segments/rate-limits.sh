#!/bin/bash
# rate-limits — segmento de statusline. Percentual usado dos limites de 5h e
# 7 dias (rate_limits.*.used_percentage), ex.: "32 | 18". Cada valor some
# quando ausente (o Claude Code só envia rate_limits para assinantes).

[ -z "${STATUSLINE_JSON:-}" ] && exit 0
command -v jq >/dev/null 2>&1 || exit 0

five=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.rate_limits.five_hour.used_percentage // empty | floor' 2>/dev/null)
week=$(printf '%s' "$STATUSLINE_JSON" | jq -r '.rate_limits.seven_day.used_percentage // empty | floor' 2>/dev/null)

if [ -n "$five" ] && [ -n "$week" ]; then
  printf '%s \033[38;5;240m|\033[0m %s' "$five" "$week"
else
  printf '%s' "$five$week"
fi
