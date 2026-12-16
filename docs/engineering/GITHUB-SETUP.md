# Configuração do Git e GitHub no Debian

## Estação de trabalho

1. Confirme a resolução de `github.com` e `api.github.com` e instale os pacotes Debian
   `git`, `openssh-client`, `gh`, `jq` e `curl`, conforme disponíveis. Registre as versões
   de Git, OpenSSH, `gh` e `jq`. Em WSL, use um terminal em sessão com rede e cofre
   operacionais. A instalação no sistema exige a conta administradora da estação.
2. Em um clone, configure a identidade aprovada para esse repositório. O nome e o endereço
   dos commits são públicos. Use o endereço `noreply` informado nas configurações da conta
   GitHub se quiser manter o e-mail pessoal privado. Confira a autoria no terminal
   antes de publicar.

```bash
git config --local user.name 'NOME CONFIRMADO'
git config --local user.email 'ENDEREÇO NOREPLY CONFIRMADO'
git config --local user.useConfigOnly true
git var GIT_AUTHOR_IDENT
```

3. Reutilize uma chave pessoal autorizada para o dispositivo ou crie uma Ed25519 com frase
   secreta fora do repositório. Confira se o caminho escolhido está livre antes de criar
   a chave. Carregue a chave no `ssh-agent` da sessão e cadastre apenas o arquivo `.pub`
   em **Settings → SSH and GPG keys** da conta. Faça essas operações em terminal próprio.

```bash
install -d -m 700 ~/.ssh
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_pour_soi
ssh-add ~/.ssh/id_ed25519_pour_soi
ssh -T -o IdentitiesOnly=yes -i ~/.ssh/id_ed25519_pour_soi git@github.com
```

Se o `ssh-agent` estiver ausente, inicie-o na sua sessão antes de usar `ssh-add`.
Antes de aceitar a chave do servidor no primeiro acesso, compare o fingerprint com
a [lista oficial](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints).
Se a porta 22 estiver bloqueada, teste
[SSH em ssh.github.com:443](https://docs.github.com/en/authentication/troubleshooting-ssh/using-ssh-over-the-https-port)
e registre a opção correspondente na sua configuração SSH. A saudação do `ssh -T`
deve identificar a conta esperada. O GitHub pode retornar código 1 mesmo após autenticar,
pois o serviço SSH fornece acesso Git ·
[Como testar a conexão](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection).

Para a chave com nome específico, configure `IdentityFile` e `IdentitiesOnly yes` na
entrada aplicável do `~/.ssh/config` ou no alias da conta. Preserve entradas de outras
contas. Troque a URL do remoto apenas no repositório autorizado.

```bash
git remote set-url origin git@github.com:jhow-043/pour-soi.git
git ls-remote --exit-code origin refs/heads/main
git fetch origin
git worktree add -b chore/m00-t03 CAMINHO_LIVRE origin/main
```

Para um fork, mantenha o upstream público em `upstream` e o remoto de publicação em
`origin`. Empurre apenas a branch de trabalho com a identidade aprovada. Preserve as
branches e worktrees registradas, inclusive quando o caminho de uma worktree antiga
estiver indisponível.

## GitHub CLI e permissões

O [procedimento de isolamento e ensaios](M00-T03-ENSAIOS.md) define os ambientes
do proprietário, do implementador e do revisor. O terminal, o cofre, o agente
SSH e as conexões GitHub do proprietário ficam fora do alcance das sessões de
implementação e de revisão.

1. Use uma sessão própria com Secret Service acessível e cofre desbloqueado. Antes de
   autorizar OAuth, teste a gravação, leitura e remoção de um valor fictício no mesmo
   cofre, usando a ferramenta da estação. Valide com a mesma conta e sessão que
   executarão o `gh`. A ausência de um gerenciador de credenciais funcional bloqueia o
   login persistente.
2. Abra `gh auth login --hostname github.com --git-protocol ssh --web`. Acrescente
   `--skip-ssh-key` quando a versão oferecer a opção. Se a CLI perguntar, dispense o
   envio de chave pela CLI quando ela já estiver registrada. Faça a autenticação no
   navegador do titular. Verifique `gh auth status --hostname github.com` e
   `gh api --hostname github.com user --jq .login` na própria sessão.
3. Confirme no `auth status` que a origem é o cofre. Algumas versões gravam em
   `hosts.yml` se o cofre falhar. Se ocorrer, interrompa, revogue o credenciamento
   recém-criado e trate o registro de fallback na sessão do titular antes de tentar
   novamente. Preserve outras entradas. Evite `--show-token`, rastreamento de shell
   e logs de cabeçalhos durante qualquer operação autenticada.
   [Manual de autenticação da CLI](https://cli.github.com/manual/gh_auth_login)

| Operação | Credencial e responsabilidade |
| --- | --- |
| Git em fork e abertura de PR | Use a conta autorizada no fork. A escrita na branch do repositório principal, quando necessária, cabe ao proprietário. |
| Milestones, Issues, labels, sub-issues e dependências | Credencial limitada a `jhow-043/pour-soi` com `Issues: write`. Valide os escopos no terminal autorizado. |
| Project privado | Sessão com acesso ao Project. Para a CLI, o proprietário pode autorizar `gh auth refresh --hostname github.com --scopes project` na sua própria sessão. |
| Proteção clássica e acesso administrativo | O proprietário consulta a interface ou usa credencial granular `Administration: read` na sua sessão. A interface administrativa do proprietário trata mudanças autorizadas. |
| Parecer e decisão de integração | O revisor independente registra o parecer sobre o SHA. O proprietário registra a decisão humana separadamente. A T03 termina na abertura da PR. |

Em leitura, compare a regra pelo ID, a aplicação à branch e a proteção clássica. Rode
os comandos administrativos na sessão do proprietário. Um `403` é falha de acesso e
exige registro. O ruleset `main-protection`, ID `29140337`, permanece ativo e prevalecem
todos os controles efetivos encontrados.

```bash
repo=jhow-043/pour-soi
gh api "repos/$repo/rulesets/29140337" --jq '{id, name, enforcement, conditions, rules, bypass_actors}'
gh api "repos/$repo/rules/branches/main"
gh api "repos/$repo/branches/main/protection"
```

O ruleset exige PR, squash e resolução das conversas, bloqueia force push e exclusão
e aplica histórico linear. A lista de bypass vazia e a exigência de PR são controles
técnicos. Com zero aprovações obrigatórias no ruleset, a revisão independente e a
decisão do proprietário pertencem ao fluxo registrado. Confira quem tem capacidade
de integrar uma PR elegível por meio de permissões de usuário, app e credenciais.
O `Contents: write` pode permitir a operação de merge via API se as regras e o acesso
do ator permitirem. Restrinja o uso de credenciais por etapa e registre eventuais
capacidades mais amplas como limitações. [Permissões de PR e merge](https://docs.github.com/en/rest/pulls/pulls)

Faça testes de push direto e de merge com duas identidades somente em repositório
isolado autorizado, com dados fictícios e controles equivalentes. Compare os SHAs
antes e depois das negativas e registre a resposta da plataforma. Na `main` real,
a verificação usa leitura da API. Workflows, checks, segredos de qualquer ambiente
e runners de PRs não confiáveis ficam na validação da
[T18](M00-BACKLOG.md#m00-t18--f004) conforme o [ADR-007](../adr/007-entrega-e-implantacao.md).

## Importação inicial no GitHub

O executante recebe a worktree da T03. Gere o manifesto local e compare a prévia com a
API antes de gravar. Rode um lote por vez. Guarde somente a prévia sanitizada, os
links e o resumo das operações. Em caso de erro, preserve as entidades existentes e
refaça a prévia para retomar pelos IDs. Um limite da plataforma pode interromper o
lote com alterações parciais já confirmadas. Respeite o tempo indicado pela API.

Para usar uma credencial granular de curta duração, o titular pode disponibilizá-la
como `GH_TOKEN` somente aos comandos do lote, em terminal próprio e isolado. Retire-a
da sessão após o uso. Mantenha a sessão de Projects e o acesso administrativo fora
desse contexto. Credenciais ficam fora dos arquivos, logs e argumentos dos comandos.

```bash
perl scripts/m00-github-manifest.pl > /tmp/pour-soi-m00-manifest.json
bash scripts/m00-github-issues.sh public-preview  # API pública
bash scripts/m00-github-issues.sh preview         # sessão autenticada
bash scripts/m00-github-issues.sh apply
bash scripts/m00-github-issues.sh preview
```

A operação inicial espera 9 milestones, 75 Issues, 51 vínculos pai–filho, 63 dependências
nativas e 4 novos labels. O lote fecha as Issues T01 e T02 com motivo `completed` e
preserva as demais. A segunda prévia deve ter zero operações pendentes para o lote.
Os IDs no título identificam Issues existentes. O importador consulta os bloqueadores
de todos os épicos, features e tarefas do manifesto. Colisões de ID, outros pais e
dependências excedentes ou duplicadas bloqueiam o lote antes de qualquer gravação.
O importador só edita o bloco de dependências no corpo das tarefas preexistentes.
Gere a listagem verificável de
ID, número e URL em leitura após o lote.

```bash
gh api --paginate 'repos/jhow-043/pour-soi/issues?state=all&per_page=100' \
  --jq '.[] | select(has("pull_request") | not)
    | (.title | capture("^\\[(?<id>[^]]+)\\]").id) as $id
    | [$id, .number, .html_url] | @tsv' | sort
```

## Configuração do Project

1. Liste os Projects de `jhow-043` e confirme o quadro do Pour-soi. Reutilize um quadro
   correspondente inequívoco. Se ausente, crie um Project v2 privado chamado **Pour-soi**
   na conta proprietária. Vincule-o ao repositório e preserve as permissões existentes.
2. Em **Settings → Fields**, configure `Status` com `Backlog`, `Ready`, `In Progress`,
   `Review`, `Validation`, `Done` e `Blocked`. Adicione `ID` e `Especialização` como
   texto, `Prioridade` como seleção única `P0`–`P3`, `Complexidade` com `C1`–`C4` e
   `Risco` com `R1`–`R4`. Use os campos nativos de milestone, labels e responsável.
   Configure **Quadro M00** como quadro com colunas por `Status` e filtro
   `milestone:"M00 · Fundação de engenharia"`. Configure **Roadmap** como tabela
   agrupada por milestone. Preserve o WIP de duas
   implementações independentes, uma revisão simultânea e um milestone ativo.
3. Antes de importar, confirme as transições automáticas do Project. A promoção para
   `Ready` depende da DoR e de todas as dependências concluídas. A revisão da PR da T03
   usa `Review` quando aberta. Ao preparar o quadro, T01/T02 ficam em `Done`.

```bash
gh project list --owner jhow-043
gh project link NUMERO_DO_PROJECT --owner jhow-043 --repo jhow-043/pour-soi
bash scripts/m00-github-project.sh NUMERO_DO_PROJECT preview
bash scripts/m00-github-project.sh NUMERO_DO_PROJECT apply
bash scripts/m00-github-project.sh NUMERO_DO_PROJECT preview
```

O importador de itens espera as 75 Issues e os campos já configurados. Ele preenche
os campos ausentes e usa o manifesto para inicializar um `Status` em branco.
Um `Status` já atribuído é preservado, inclusive `Backlog` após uma devolução
deliberada e o estado de tarefas históricas. Confira os itens e estados nas duas
visões e no relatório da API. Após
a configuração, o proprietário pode retirar o escopo `project` da sessão usada
só para essa tarefa.

Os testes de regressão dos dois importadores usam fixtures locais e rodam sem
conexão autenticada. Execute `bash tests/m00-github-importers.sh` no checkout.

## Validação dos templates e entrega

Abra o seletor **New issue** com uma sessão autorizada, selecione **Tarefa de
engenharia** e confira o prefixo e as seções esperadas sem criar uma Issue de
ensaio no repositório real. Na comparação da branch, abra o formulário de PR e
confira o preenchimento com objetivo, contexto, evidências, riscos e os registros
distintos de revisão e aprovação. Complete a PR com a Issue da T03, o SHA revisável,
a prévia e o resultado do lote, as regras observadas e os testes efetuados ou
bloqueados. Examine os registros públicos para evitar dados privados. Abra a PR e
encaminhe ao proprietário para designação de revisão independente.

Para atualizar uma PR existente a partir de um bundle, o proprietário faz a
publicação no seu próprio terminal. Confirme a URL de `origin`, o SHA esperado
no handoff e o conteúdo do bundle. Um avanço remoto desde o início da correção
exige reconciliação antes de publicar.

```bash
set -e
branch=chore/m00-t03
bundle=/caminho/da/entrega.bundle
git fetch origin "refs/heads/$branch"
published=$(git rev-parse FETCH_HEAD)
git bundle verify "$bundle"
git fetch "$bundle" "refs/heads/$branch"
candidate=$(git rev-parse FETCH_HEAD)
git merge-base --is-ancestor "$published" "$candidate"
git log --oneline "$published..$candidate"
git push origin "$candidate:refs/heads/$branch"
```

O push é um avanço direto da branch da PR existente. A nova revisão deve referenciar
o SHA publicado e o resultado dos ensaios. O estado operacional segue a decisão
registrada na Issue e no Project.
