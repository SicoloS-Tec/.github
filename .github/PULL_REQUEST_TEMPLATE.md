## Objetivo

O que muda, em uma ou duas frases.

## Motivação

Problema resolvido ou oportunidade atendida. Issue relacionada: #

Closes #

## Impacto

- Áreas / pacotes afetados:
- Muda contrato público? Se sim, CHANGELOG e documentação foram atualizados:
- ADR ou RFC relacionada:
- Impacto em produção (agendamentos, filas, conexões, dependências):

## Evidência de testes

Comandos executados e resultado (sem dados sensíveis).

```text
ruff check . && ruff format --check . && mypy && bandit -r src && coverage run -m pytest && coverage report
```

## Checklist (Definition of Done)

- [ ] O título do PR segue Conventional Commits (tipo e escopo em inglês, descrição em português)
- [ ] A branch segue o padrão `feature/`, `fix/`, `hotfix/`, `release/`, `experiment/`, `docs/` ou `chore/`
- [ ] Type hints e docstrings (estilo Google, em inglês) completos
- [ ] Testes novos ou ajustados; correção de bug com teste de regressão
- [ ] Ruff, formatação, MyPy, Bandit e Pytest passando localmente, com cobertura mínima (90%)
- [ ] Documentação e CHANGELOG atualizados, se necessário
- [ ] **Nenhum segredo, dado pessoal, credencial ou print sensível no diff** (o repositório é público)
- [ ] Dependência nova justificada no PR
