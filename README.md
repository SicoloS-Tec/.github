# .github — Padrões da organização SicoloS

Repositório **público e especial**: o GitHub usa os arquivos daqui como padrão para **todos os repositórios da organização
que não tenham o próprio arquivo** ([documentação](https://docs.github.com/pt/communities/setting-up-your-project-for-healthy-contributions/creating-a-default-community-health-file)).

| O quê | Onde | Como é aplicado |
|---|---|---|
| Página da organização | `profile/README.md` | Automático |
| CONTRIBUTING, CODE_OF_CONDUCT, SECURITY, SUPPORT | raiz | Herdado por repos sem o arquivo |
| GOVERNANCE.md | raiz | **Não** é arquivo de saúde herdado: é a política da org (também vai no `template-projeto`) |
| Issue forms e `config.yml` | `.github/ISSUE_TEMPLATE/` | Herdado (se o repo não tiver a própria pasta `ISSUE_TEMPLATE`) |
| Template de PR | `.github/PULL_REQUEST_TEMPLATE.md` | Herdado por repos sem o arquivo |
| Starter workflows ("New workflow") | `workflow-templates/` | Aparecem em *Actions → New workflow* de todos os repos |
| Workflows reutilizáveis | `.github/workflows/` | Chamados com `uses: SicoloS-Tec/.github/.github/workflows/<arquivo>@main` |
| Labels padrão | `labels.json` + `scripts/sync-labels.sh` | **Não** são herdadas: aplicar via script |
| Branch protection | `scripts/protect-main.sh` | **Não** é herdada no plano Free: aplicar por repo |

## Workflows reutilizáveis

| Arquivo | Para quê |
|---|---|
| `python-ci.yml` | ruff, mypy estrito, bandit e pytest com cobertura (90%), matriz Linux + Windows, Python 3.13 |
| `dotnet-ci.yml` | restore, build e test de soluções .NET |
| `security.yml` | CodeQL + Dependency Review |
| `pr-title.yml` | Valida título do PR no padrão Conventional Commits |
| `release.yml` | Testa, constrói o pacote, gera SHA-256 e cria a Release a partir da tag `vX.Y.Z` (ou `<pacote>/vX.Y.Z`); não publica no PyPI |

## Decisões (RFC e ADR)

Mudanças grandes começam por issue *RFC* ou *Proposta de ADR*. Os documentos ficam em `docs/rfc/` e `docs/adr/` de cada projeto (modelos no `template-projeto`). Regras em [GOVERNANCE.md](GOVERNANCE.md).

## Scripts

```bash
./scripts/sync-labels.sh --dry-run        # mostra o que seria feito
./scripts/sync-labels.sh                  # aplica labels em todos os repos da org
./scripts/protect-main.sh --dry-run       # mostra o que seria feito
./scripts/protect-main.sh                 # protege a branch main de todos os repos
```

Requer `gh` autenticado como Owner da organização (`gh auth login`) e `jq`.
