# Guia de contribuição — SicoloS

Obrigado por contribuir! Este guia vale para **todos os repositórios** da organização SicoloS.
As regras completas estão em [GOVERNANCE.md](GOVERNANCE.md); este guia é o caminho prático.

> ⚠️ **Nossos repositórios são públicos.** Nunca faça commit de senhas, tokens, chaves, certificados, strings de conexão,
> dados de clientes, planilhas reais ou prints de telas com dados sensíveis. Use variáveis de ambiente / cofre de segredos
> e arquivos `.env` (ignorados pelo Git). Se algo vazar, avise imediatamente (veja [SECURITY.md](SECURITY.md)) e **revogue a credencial**.

## Ambiente

Requisito: **Python 3.13** ou superior e Git.

```bash
python3.13 -m venv .venv
source .venv/bin/activate
python -m pip install -e ".[dev]"
```

No Windows (PowerShell):

```powershell
py -3.13 -m venv .venv
.venv\Scripts\activate
python -m pip install -e ".[dev]"
```

## Verificações

Rode antes de abrir o PR; são as mesmas da CI:

```bash
ruff check .
ruff format --check .
mypy
bandit -r src
coverage run -m pytest
coverage report          # mínimo de 90%
```

## Fluxo

1. Comece por uma **issue** (bug, feature, tarefa de robô, RFC ou proposta de ADR).
2. Crie uma branch a partir de `main` com um dos prefixos: `feature/`, `fix/`, `hotfix/`, `release/`, `experiment/`, `docs/` ou `chore/`. Formato: `tipo/numero-issue-descricao-curta`.
3. Faça a menor mudança coesa que resolva o problema, com testes. Correção de bug vem com teste de regressão.
4. Atualize a documentação e o `CHANGELOG.md` quando a mudança for visível.
5. Use mensagens no padrão Conventional Commits, tipo e escopo em inglês, descrição em português: `fix(queue): reprocessa itens com status "Falha"`.
6. Abra o PR preenchendo o template: objetivo, motivação, evidência de testes, impacto e ADR/RFC relacionadas.
7. Aguarde o **CI verde** e **1 aprovação** (de alguém que não seja o autor; quando houver CODEOWNERS, o dono do código). Merge por **squash**; apague a branch.
8. Mudança arquitetural significativa precisa de ADR; funcionalidade grande precisa de RFC aceita antes do código.

**Não é permitido push direto na `main`**, nem force push.

## Estilo

- Código, docstrings, mensagens de exceção e de log em inglês; documentação narrativa em português.
- Type hints em tudo; MyPy estrito sem erros.
- Docstrings no estilo Google em todo nome público.
- Sem dependências novas sem justificativa no PR.
- SQL: palavras reservadas em MAIÚSCULAS; scripts idempotentes e versionados.
- Robôs RPA: logs claros por etapa, exceções de negócio × sistema, itens de fila reprocessáveis.
- Power Platform: exporte soluções sem credenciais nem conexões pessoais.

## Segurança

Nunca commite segredos. Vulnerabilidades: siga [SECURITY.md](SECURITY.md), sem issue pública.
