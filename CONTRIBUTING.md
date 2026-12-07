# Guia de contribuição — SicoloS

Obrigado por contribuir! Este guia vale para **todos os repositórios** da organização SicoloS.

> ⚠️ **Nossos repositórios são públicos.** Nunca faça commit de senhas, tokens, chaves, certificados, strings de conexão,
> dados de clientes, planilhas reais ou prints de telas com dados sensíveis. Use variáveis de ambiente / cofre de segredos
> e arquivos `.env` (ignorados pelo Git). Se algo vazar, avise imediatamente (veja [SECURITY.md](SECURITY.md)) e **revogue a credencial**.

## 1. Fluxo de trabalho

1. Toda alteração começa por uma **issue** (bug, feature ou tarefa de robô).
2. Crie uma **branch** a partir da `main` atualizada.
3. Faça commits pequenos, no padrão Conventional Commits.
4. Abra um **Pull Request** para `main` preenchendo o template.
5. Aguarde o **CI verde** e **1 aprovação** (de alguém que não seja o autor; quando houver CODEOWNERS, o dono do código).
6. Faça o merge (**squash merge** como padrão) e apague a branch.

**Não é permitido push direto na `main`**, nem force push. A proteção da branch é configurada em cada repositório.

## 2. Nome das branches

Formato: `tipo/numero-issue-descricao-curta` (minúsculas, hífens, sem acentos).

| Prefixo | Uso | Exemplo |
|---|---|---|
| `feature/` | Nova funcionalidade ou novo robô | `feature/42-robo-conciliacao-bancaria` |
| `fix/` | Correção de bug | `fix/57-timeout-work-queue` |
| `hotfix/` | Correção urgente em produção | `hotfix/60-credencial-expirada` |
| `docs/` | Somente documentação | `docs/63-readme-orquestradora` |
| `chore/` | Manutenção, dependências, CI | `chore/65-atualiza-ruff` |

## 3. Commits (Conventional Commits)

Formato: `tipo(escopo opcional): descrição no imperativo, em português`

```
feat(banco): adiciona leitura de extrato em lote
fix(queue): reprocessa itens com status "Falha"
docs: atualiza instruções de execução local
chore(deps): atualiza pytest para 8.x
```

Tipos: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.
Mudança incompatível: use `!` (`feat!: ...`) ou o rodapé `BREAKING CHANGE:`.
O **título do PR** também segue esse padrão (validado pelo workflow `pr-title`), pois ele vira a mensagem do squash.

## 4. Pull Requests

- Um PR = um assunto. Prefira PRs pequenos (até ~400 linhas).
- Vincule a issue: `Closes #123`.
- Marque como **Draft** enquanto não estiver pronto para revisão.
- Inclua evidências: saída de testes, logs (sem dados sensíveis), prints anonimizados.
- Responda a todos os comentários antes do merge.
- Revisor: confira lógica, tratamento de exceções, logs, segredos, testes e impacto em produção.

## 5. Padrões de código

- **Python**: formatado e validado com **ruff** (`ruff check .` e `ruff format .`); testes com **pytest**.
- **SQL**: palavras reservadas em MAIÚSCULAS, scripts idempotentes e versionados.
- **Robôs RPA**: logs claros por etapa, tratamento de exceções de negócio × sistema, itens de Work Queue reprocessáveis.
- **Power Platform**: exporte soluções (`.zip`/unpacked) sem credenciais nem conexões pessoais.
- Todo código novo deve ter teste ou justificativa no PR.

## 6. Ambiente local

```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -e ".[dev]"
ruff check . && ruff format --check .
pytest
```

## 7. Dúvidas

Veja [SUPPORT.md](SUPPORT.md). Para conduta, veja o [Código de Conduta](CODE_OF_CONDUCT.md).
