#!/usr/bin/env bash
# Aplica proteção na branch main de todos os repositórios (plano Free: só funciona em repos PÚBLICOS).
# Regras: PR obrigatório, 1 aprovação, dismiss de aprovações antigas, aprovação do CODEOWNER,
# conversas resolvidas, status checks obrigatórios, histórico linear, sem force push, sem delete, vale para admins.
#
# Uso:
#   STATUS_CHECKS="ci / Lint (ruff)" ./scripts/protect-main.sh [--dry-run] [--org ORG] [--repo REPO]
#
# STATUS_CHECKS: nomes dos checks separados por "|" (padrão abaixo). ATENÇÃO: o nome exato aparece na aba
# "Checks" do PR depois da primeira execução do CI; ajuste aqui se for diferente.
# Requisitos: gh (Owner da org) e jq.
set -euo pipefail

ORG="SicoloS-Tec"
DRY_RUN=false
ONLY_REPO=""
BRANCH="main"
STATUS_CHECKS="${STATUS_CHECKS:-ci / quality|ci / tests (ubuntu-latest, 3.13)|ci / tests (windows-latest, 3.13)|pr-title / Validar título do PR}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=true ;;
    --org) ORG="$2"; shift ;;
    --repo) ONLY_REPO="$2"; shift ;;
    -h|--help) sed -n '2,12p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida: $1" >&2; exit 1 ;;
  esac
  shift
done

command -v gh >/dev/null || { echo "gh não encontrado" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq não encontrado" >&2; exit 1; }

# Monta o JSON da proteção
CHECKS_JSON=$(printf '%s' "$STATUS_CHECKS" | jq -R 'split("|") | map(select(length>0)) | map({context: .})')
PAYLOAD=$(jq -n --argjson checks "$CHECKS_JSON" '{
  required_status_checks: { strict: true, checks: $checks },
  enforce_admins: true,
  required_pull_request_reviews: {
    required_approving_review_count: 1,
    dismiss_stale_reviews: true,
    require_code_owner_reviews: true,
    require_last_push_approval: false
  },
  restrictions: null,
  required_linear_history: true,
  allow_force_pushes: false,
  allow_deletions: false,
  required_conversation_resolution: true
}')

if [[ -n "$ONLY_REPO" ]]; then
  REPOS=("$ONLY_REPO")
else
  mapfile -t REPOS < <(gh repo list "$ORG" --limit 1000 --no-archived --visibility public --json name -q '.[].name')
fi

echo "Organização: $ORG | Repositórios: ${#REPOS[@]} | branch: $BRANCH | dry-run: $DRY_RUN"
echo "Status checks: $STATUS_CHECKS"

for repo in "${REPOS[@]}"; do
  if [[ "$repo" == ".github" ]]; then
    # O repo .github não tem o CI de Python; protege sem status checks.
    body=$(jq 'del(.required_status_checks) | .required_status_checks = null' <<<"$PAYLOAD")
  else
    body="$PAYLOAD"
  fi
  if $DRY_RUN; then
    echo "[dry-run] $ORG/$repo -> PUT branches/$BRANCH/protection"
  else
    echo "$body" | gh api -X PUT "repos/$ORG/$repo/branches/$BRANCH/protection" --input - >/dev/null \
      && echo "ok: $ORG/$repo" || echo "FALHOU: $ORG/$repo (branch $BRANCH existe? repo é público?)"
  fi
done
