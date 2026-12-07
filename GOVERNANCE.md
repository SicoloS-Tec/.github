# Governança — SicoloS

Padrões de engenharia da organização SicoloS. Todo contribuidor segue estas regras.
O caminho prático do dia a dia está em [CONTRIBUTING.md](CONTRIBUTING.md); a segurança, em [SECURITY.md](SECURITY.md).

## 1. Repositórios

Novos projetos nascem a partir do repositório modelo `template-projeto`. Arquivos de comunidade (contribuição, conduta, segurança, suporte, templates de issue e de PR) são herdados do repositório `.github` da organização quando o projeto não tiver os próprios.

Os repositórios da organização são **públicos**. Nenhum segredo, credencial ou dado de cliente pode ser versionado.

## 2. Branches

- Permanente: `main`. Commits diretos e force push em `main` são proibidos.
- Temporárias: `feature/*`, `fix/*`, `hotfix/*`, `release/*`, `experiment/*`, `docs/*` e `chore/*`.
- Formato sugerido: `tipo/numero-issue-descricao-curta` (minúsculas, hífens, sem acentos).

## 3. Pull Requests

Toda mudança entra por Pull Request, com:

- objetivo e motivação;
- evidência de testes (comandos e resultados);
- impacto (produção, filas, contratos, agendamentos);
- ADR, RFC e issues relacionadas, quando houver.

Merge por **squash**, com o título do PR em Conventional Commits. Os checks obrigatórios da CI precisam passar. É exigida **1 aprovação** de alguém que não seja o autor (quando houver CODEOWNERS, do dono do código).

## 4. Commits e versões

- Conventional Commits: tipo e escopo em inglês (`feat(banco):`, `fix(queue):`, `docs:`), descrição em português.
- Tipos: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.
- Mudança incompatível: `!` no tipo (`feat!:`) ou rodapé `BREAKING CHANGE:`.
- Versionamento semântico. Tags: `v<versão>` (ex.: `v1.2.0`). Em repositórios com mais de um pacote, `<distribuição>/v<versão>`.
- Changelog no formato Keep a Changelog.

## 5. Decisões (RFC e ADR)

- Funcionalidades grandes ou mudanças transversais começam por **RFC** em `docs/rfc/`, **aceita antes da implementação**. Abra a issue com o formulário *RFC* e, aceita a discussão, um PR com o documento `NNNN-titulo.md`.
- Mudanças arquiteturais significativas exigem **ADR** em `docs/adr/`. Abra a issue com o formulário *Proposta de ADR* e um PR com o documento.
- O mapa das decisões do repositório fica em `docs/DECISIONS.md`.
- Modelos: `docs/rfc/0000-template.md` e `docs/adr/0000-template.md` (vêm no `template-projeto`).

## 6. Padrões de código

- **Python 3.13+**. Type hints em tudo; MyPy em modo estrito, sem erros.
- Docstrings no estilo Google, em inglês, em todo nome público.
- Código, mensagens de exceção e de log em inglês; documentação narrativa em português.
- Ruff (lint, inclusive regras `S` equivalentes ao Bandit, e formatação) e Bandit na CI.
- SQL: palavras reservadas em MAIÚSCULAS; scripts idempotentes e versionados.
- Robôs RPA: logs claros por etapa, tratamento de exceções de negócio × sistema, itens de fila reprocessáveis.
- Power Platform: exporte soluções sem credenciais nem conexões pessoais.

## 7. Testes

- Toda funcionalidade nova tem testes; toda correção de bug tem teste de regressão.
- Cobertura mínima de **90%** (linhas e ramos), verificada pela CI (`coverage`). O limiar pode ser ajustado no workflow do repositório, com justificativa no PR.
- A CI roda em **Linux e Windows**, no Python 3.13 (outras versões, se o repositório declarar).

## 8. Dependências

Dependência nova exige justificativa no PR: manutenção, adoção, histórico de segurança, licença e cadência de releases. Bibliotecas abandonadas não são adotadas. O Dependabot atualiza Actions e pacotes semanalmente.

## 9. Segurança

Política em [SECURITY.md](SECURITY.md). Segredos nunca são commitados. Mudanças em criptografia, autenticação, segredos, rede ou carregamento de plugins exigem revisão de segurança no PR.

## 10. Depreciação

Funcionalidades depreciadas continuam disponíveis por pelo menos uma versão MINOR, salvo questão de segurança. Toda depreciação é documentada no CHANGELOG.

## 11. Releases

Cada release tem notas no CHANGELOG. Depois do merge em `main`, crie a tag anotada (`git tag -a v1.2.0 -m "v1.2.0" && git push origin v1.2.0`). O workflow de release roda os testes, constrói os artefatos, gera o SHA-256 e publica a release no GitHub, **sem** enviar a um índice de pacotes (PyPI etc.), salvo decisão explícita por RFC.

## 12. Classificação de issues

Use os rótulos da organização (tipo, prioridade, status, área, RFC, ADR). Formulários: bug, feature, tarefa de robô RPA, RFC e proposta de ADR.

## 13. Definition of Done

Uma entrega está concluída quando:

- a implementação segue os contratos e a arquitetura acordada;
- type hints e docstrings estão completos;
- Ruff, formatação, MyPy, Bandit e Pytest passam, com a cobertura mínima;
- documentação, exemplos e CHANGELOG estão atualizados, se aplicável;
- o PR foi revisado conforme a seção 3;
- a CI passou;
- nenhum segredo ou dado de cliente entrou no diff.

## 14. Visão

As automações da SicoloS (robôs, filas, orquestradoras e integrações) precisam ser sustentáveis por várias equipes e por muitos anos. Extensibilidade, manutenibilidade, observabilidade e segurança têm prioridade sobre velocidade de curto prazo.
