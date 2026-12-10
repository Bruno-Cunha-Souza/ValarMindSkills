#!/bin/bash
# statusline — composer genérico do statusline.
#
# Lê o JSON enviado pelo Claude Code via stdin uma única vez, exporta como
# STATUSLINE_JSON e renderiza uma linha por entrada de ROWS. Em cada linha,
# executa os segmentos em ordem e concatena as saídas não-vazias com ` | `.
# Linhas sem nenhum segmento visível são omitidas.
#
# Usage in ~/.claude/settings.json:
#   "statusLine": { "type": "command", "command": "bash /path/to/hooks/statusline/statusline.sh" }

STATUSLINE_JSON=""
if [ ! -t 0 ]; then
  STATUSLINE_JSON=$(cat 2>/dev/null || true)
fi
export STATUSLINE_JSON

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROWS=(
  "git lines"
  "model context rate-limits"
)
SEPARATOR=$(printf ' \033[38;5;240m|\033[0m ')

render_row() {
  local out="" seg script piece
  for seg in $1; do
    script="$DIR/segments/${seg}.sh"
    [ -f "$script" ] || continue
    piece=$(bash "$script" 2>/dev/null || true)
    [ -z "$piece" ] && continue
    out="${out:+$out$SEPARATOR}$piece"
  done
  printf '%s' "$out"
}

OUT=""
for row in "${ROWS[@]}"; do
  rendered=$(render_row "$row")
  [ -z "$rendered" ] && continue
  OUT="${OUT:+$OUT$'\n'}$rendered"
done

printf '%s' "$OUT"
