#!/usr/bin/env bash
# Aplica (cria/atualiza) as labels de labels.json em todos os repositórios da organização.
# Requisitos: gh (autenticado com permissão de escrita nos repos) e jq.
#
# Uso:
#   ./scripts/sync-labels.sh [--dry-run] [--prune-defaults] [--org ORG] [--repo REPO]
#
#   --dry-run          apenas mostra o que seria feito
#   --prune-defaults   remove as labels padrão do GitHub (bug, enhancement, question...) que não estão em labels.json
#   --org ORG          organização (padrão: SicoloS-Tec)
#   --repo REPO        aplica somente nesse repositório (padrão: todos)
set -euo pipefail

ORG="SicoloS-Tec"
DRY_RUN=false
PRUNE=false
ONLY_REPO=""
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LABELS_FILE="$DIR/labels.json"
DEFAULT_LABELS=("bug" "documentation" "duplicate" "enhancement" "good first issue" "help wanted" "invalid" "question" "wontfix")

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=true ;;
    --prune-defaults) PRUNE=true ;;
    --org) ORG="$2"; shift ;;
    --repo) ONLY_REPO="$2"; shift ;;
    -h|--help) sed -n '2,12p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida: $1" >&2; exit 1 ;;
  esac
  shift
done

command -v gh >/dev/null || { echo "gh não encontrado" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq não encontrado" >&2; exit 1; }
jq empty "$LABELS_FILE"

if [[ -n "$ONLY_REPO" ]]; then
  REPOS=("$ONLY_REPO")
else
  mapfile -t REPOS < <(gh repo list "$ORG" --limit 1000 --no-archived --json name -q '.[].name')
fi

echo "Organização: $ORG | Repositórios: ${#REPOS[@]} | dry-run: $DRY_RUN | prune-defaults: $PRUNE"

for repo in "${REPOS[@]}"; do
  echo "==> $ORG/$repo"
  while IFS=$'\t' read -r name color desc; do
    if $DRY_RUN; then
      echo "   [dry-run] label: $name"
    else
      gh label create "$name" --repo "$ORG/$repo" --color "$color" --description "$desc" --force >/dev/null
      echo "   ok: $name"
    fi
  done < <(jq -r '.[] | [.name, .color, .description] | @tsv' "$LABELS_FILE")

  if $PRUNE; then
    for old in "${DEFAULT_LABELS[@]}"; do
      if jq -e --arg n "$old" 'any(.[]; .name == $n)' "$LABELS_FILE" >/dev/null; then continue; fi
      if $DRY_RUN; then
        echo "   [dry-run] removeria label padrão: $old"
      else
        gh label delete "$old" --repo "$ORG/$repo" --yes >/dev/null 2>&1 && echo "   removida: $old" || true
      fi
    done
  fi
done
echo "Concluído."
