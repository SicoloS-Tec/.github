# Política de Segurança — SicoloS

A segurança é um princípio de projeto: requisitos de segurança entram desde a arquitetura, e não numa fase separada.

Princípios: Secure by Design, menor privilégio, defesa em profundidade, Zero Trust, segurança da cadeia de suprimentos, builds reproduzíveis, dependências explícitas e monitoramento contínuo de vulnerabilidades.

## Versões suportadas

Damos suporte de segurança à **branch `main`** e à **última versão publicada** (release) de cada repositório. Antes da 1.0, só a série mais recente recebe correções.

## Como reportar uma vulnerabilidade

**Não abra uma issue pública** para vulnerabilidades ou vazamento de credenciais.

Use um destes canais privados:

1. **Relato privado de vulnerabilidade do GitHub**: aba **Security → Report a vulnerability** do repositório afetado.
2. **E-mail**: contato@sicolos.com.br *(TODO confirmar e-mail de segurança)*, com o assunto `[SEGURANÇA] <repositório>`.

Inclua, se possível: repositório e versão/commit, descrição, passos para reproduzir, prova de conceito (se houver) e impacto estimado.

## Prazos de resposta (meta)

| Etapa | Prazo |
|---|---|
| Confirmação de recebimento | até 2 dias úteis |
| Avaliação inicial e severidade | até 5 dias úteis |
| Correção ou plano de mitigação | conforme severidade (críticas: o mais rápido possível) |

## Divulgação

Vulnerabilidades são tratadas em privado até haver correção. Depois: release corrigida, nota no CHANGELOG e aviso de segurança no GitHub; CVE quando aplicável. Pedimos que aguarde a correção antes de divulgar publicamente. Daremos o devido crédito a quem reportar, se desejar.

## Segredos expostos em repositórios

Nossos repositórios são **públicos**. Se uma senha, token, chave de API, certificado ou dado de cliente for commitado por engano:

1. **Revogue/rotacione a credencial imediatamente** (apagar o commit não basta, pois o histórico e forks podem guardá-lo).
2. Avise pelos canais acima.
3. Só depois limpe o histórico, se necessário.

**Secret scanning** e **Push protection** devem permanecer ativados (gratuitos em repositórios públicos).

## Gestão de segredos

Segredos nunca são commitados, nem gravados em código, arquivos de configuração ou logs. Origem: variáveis de ambiente, cofres de segredos ou secret stores de CI/CD. Arquivos `.env` são ignorados pelo Git.

Contas de serviço de robôs seguem o menor privilégio. Logs e prints de evidência não carregam dados pessoais (LGPD).

## Cadeia de suprimentos

- Análise estática na CI: regras `S` do Ruff (equivalentes ao Bandit) e o próprio **Bandit**.
- Ações do GitHub fixadas por SHA, com a versão em comentário; workflows com permissão mínima.
- Dependabot para Actions e dependências Python, semanal.
- Releases publicam o SHA-256 de cada artefato; não há publicação automática em índice de pacotes.
- Evolução prevista: SBOM, artefatos assinados e proveniência.

## Controles do GitHub

Devem ser habilitados conforme o plano permitir (gratuitos em repositórios públicos): alertas e atualizações de segurança do Dependabot, secret scanning com push protection, CodeQL, dependency review e reporte privado de vulnerabilidades. O passo a passo das configurações da organização está descrito no plano de configuração interno; em cada repositório, use **Settings → Code security**.

## Diretrizes de código seguro

Evite: credenciais no código, execução dinâmica não validada, desserialização insegura, injeção de comandos, injeção de SQL, path traversal e arquivos temporários inseguros. Toda entrada externa é não confiável.

Mudanças em criptografia, autenticação, segredos, rede ou carregamento de plugins exigem revisão de segurança no PR.

## Resposta a incidentes

1. Avaliar a severidade.
2. Isolar os componentes afetados.
3. Produzir a correção, com teste de regressão.
4. Publicar a versão corrigida.
5. Publicar as notas de release e o aviso de segurança.
6. Analisar a causa raiz.
7. Atualizar a documentação, se necessário.
