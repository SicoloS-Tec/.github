# Política de Segurança — SicoloS

## Versões suportadas

Damos suporte de segurança à **branch `main`** e à **última versão publicada** (release) de cada repositório.

## Como reportar uma vulnerabilidade

**Não abra uma issue pública** para vulnerabilidades ou vazamento de credenciais.

Use um destes canais privados:

1. **Relato privado de vulnerabilidade do GitHub**: aba **Security → Report a vulnerability** do repositório afetado.
2. **E-mail**: contato@sicolos.com.br *(TODO confirmar e-mail de segurança)*, com o assunto `[SEGURANÇA] <repositório>`.

Inclua, se possível: descrição, repositório e versão/commit, passos para reproduzir, impacto estimado e sugestão de correção.

## Prazos de resposta (meta)

| Etapa | Prazo |
|---|---|
| Confirmação de recebimento | até 2 dias úteis |
| Avaliação inicial e severidade | até 5 dias úteis |
| Correção ou plano de mitigação | conforme severidade (críticas: o mais rápido possível) |

## Segredos expostos em repositórios

Nossos repositórios são **públicos**. Se uma senha, token, chave de API, certificado ou dado de cliente for commitado por engano:

1. **Revogue/rotacione a credencial imediatamente** (apagar o commit não basta, pois o histórico e forks podem guardá-lo).
2. Avise pelos canais acima.
3. Só depois limpe o histórico, se necessário.

Recomendamos manter **Secret scanning** e **Push protection** ativados (gratuitos em repositórios públicos).

## Boas práticas

- Segredos em variáveis de ambiente, GitHub Secrets ou cofre de senhas, nunca no código.
- Dependências atualizadas via Dependabot; revisar alertas semanalmente.
- Princípio do menor privilégio em contas de serviço usadas por robôs.
- Logs e prints de evidência sem dados pessoais (LGPD).

## Divulgação responsável

Pedimos que aguarde nossa correção antes de divulgar publicamente. Daremos o devido crédito a quem reportar, se desejar.
