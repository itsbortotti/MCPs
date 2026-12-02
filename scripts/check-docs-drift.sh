#!/usr/bin/env bash
# Drift check: caminhos citados entre crases em AGENTS.md, rules (.cursor/rules) e
# regras de negócio (regras-negocio/) que não existem mais no repo.
# Só confere caminhos cujo primeiro trecho é um diretório da própria raiz
# (ex.: scripts/x.sh, .cursor/rules/x.mdc). Caminhos de outros repos são ignorados.
# Uso:
#   ./scripts/check-docs-drift.sh [raiz-do-repo]
# Exit 0 = sem drift; 1 = achou caminho quebrado; 2 = erro de uso.

set -euo pipefail

ROOT="${1:-.}"
if [[ ! -d "$ROOT" ]]; then
  echo "raiz não encontrada: $ROOT" >&2
  exit 2
fi
ROOT="$(cd "$ROOT" && pwd)"

collect_docs() {
  if [[ -f "$ROOT/AGENTS.md" ]]; then
    echo "$ROOT/AGENTS.md"
  fi
  find "$ROOT/.cursor/rules" "$ROOT/regras-negocio" -type f \( -name '*.mdc' -o -name '*.md' \) 2>/dev/null || true
}

# Devolve 0 se o token é um caminho deste repo que deve existir.
# Trecho com placeholder (<>, *, {}, …) não é caminho fixo: ignora.
is_checkable_path() {
  local tok="$1" first
  case "$tok" in
    *"<"*|*"*"*|*"{"*|*"…"*) return 1 ;;
  esac
  # Comando com argumentos: confere só o primeiro trecho
  first="${tok%% *}"
  first="${first#./}"
  [[ "$first" == */* ]] || return 1
  # Primeiro trecho tem que ser nome de pasta (não "/persona" nem regex)
  [[ "${first%%/*}" =~ ^[A-Za-z0-9._-]+$ ]] || return 1
  # chamados/ é local (gitignored) e tem nome por ticket: fora do check
  [[ "${first%%/*}" != "chamados" ]] || return 1
  [[ -d "$ROOT/${first%%/*}" ]] || return 1
  CHECK_PATH="$first"
  return 0
}

FOUND=0
while IFS= read -r doc; do
  rel="${doc#"$ROOT"/}"
  while IFS= read -r hit; do
    line="${hit%%:*}"
    tok="${hit#*:}"
    tok="${tok#\`}"
    tok="${tok%\`}"
    if is_checkable_path "$tok" && [[ ! -e "$ROOT/$CHECK_PATH" ]]; then
      echo "DRIFT: $rel:$line -> $CHECK_PATH"
      FOUND=$((FOUND + 1))
    fi
  done < <(grep -no '`[^`]*`' "$doc" || true)
done < <(collect_docs)

if [[ "$FOUND" -gt 0 ]]; then
  echo "resultado: $FOUND caminho(s) quebrado(s)"
  exit 1
fi
echo "resultado: sem drift"
exit 0
