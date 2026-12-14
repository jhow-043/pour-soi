# M00-T03 | Isolamento de credenciais e ensaios de integração

Este procedimento complementa a [configuração do GitHub no Debian](GITHUB-SETUP.md)
e a [especificação da T03](../../specs/m00-t03.md). Execute os ensaios em um repositório
descartável aprovado, com arquivos fictícios, e em um segundo Debian. O repositório
real é consultado somente em leitura durante os ensaios. CI permanece na T18.

## Separação efetiva das identidades

| Identidade | Ambiente e acesso |
| --- | --- |
| Proprietário | Estação ou VM própria com navegador, conta GitHub, cofre do `gh` e chave SSH exclusivos. Administra o repositório e integra PRs autorizadas. Executa as operações da conta em seu próprio terminal. |
| Implementador | VM ou usuário Linux isolado, sem acesso ao diretório pessoal e sem elevação para o usuário do proprietário. Conta própria com escrita somente no seu fork. Usa credencial de curta duração limitada ao fork quando precisa publicar código. Pode entregar um bundle ao proprietário para atualização de uma branch existente. |
| Revisor | Sessão Linux e conta GitHub próprias e independentes do implementador. Lê o código público e registra parecer na PR com a própria conta. Sem papel de colaborador com escrita, credencial de Project ou chave de publicação. O parecer identifica o SHA revisado. |

Em repositórios de conta pessoal, o papel de colaborador inclui escrita e pode permitir
merge. O implementador e o revisor usam o upstream público sem esse papel. O cofre
protege o token em repouso. O isolamento depende de quem alcança o cofre, helpers e
agentes de autenticação. [Permissões em repositórios pessoais](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/repository-access-and-collaboration/permission-levels-for-a-personal-account-repository)

- Execute cada papel com diretório pessoal e sessão D-Bus próprios. Impeça que o
  implementador ou o revisor monte o diretório do proprietário ou acesse seus sockets,
  chave privada, helper, variáveis OAuth ou navegador. Desative o encaminhamento do
  agente SSH entre os ambientes. Use um agente SSH separado para cada papel.
- Revise também os conectores, instalações de Apps e serviços que executam fora da VM.
  Disponibilize aos agentes somente conexões de leitura no upstream ou de alcance
  limitado ao fork. Remova das sessões dos agentes a conexão que age como proprietário.
  Em caso de dúvida sobre o acesso existente, o proprietário verifica as permissões
  na própria interface antes de autorizar a execução.
- Em cada terminal, confirme a conta com `gh api user --jq .login` e consulte
  `gh api "repos/$lab_repo" --jq '.permissions | {admin,maintain,push,pull}'`.
  Confirme também `viewerPermission` do repositório por GraphQL se a API REST omitir
  as permissões. Registre conta e capacidades, sem a saída de credenciais. Para
  implementador e revisor, exija `push` e `admin` ausentes ou falsos no upstream,
  com leitura autenticada bem-sucedida. No fork, confira a escrita do implementador.
- O proprietário verifica também a separação na configuração da VM e nas conexões
  oferecidas a cada papel. Respeite o gate humano mesmo com zero aprovações formais
  exigidas pelo ruleset. Um resultado negativo em `gh` sem login ou com uma conta
  diferente da prevista não comprova o isolamento.

## Ensaio no GitHub descartável

### Preparação pelo proprietário

1. Autorize um novo repositório descartável com prefixo `pour-soi-t03-lab-` na sua
   conta e anote o nome completo com o proprietário. Faça o ensaio em um clone
   próprio desse repositório. Reproduza a disponibilidade de regras do projeto
   público. Use apenas um README fictício e os dois templates públicos existentes,
   copiados byte a byte nos caminhos de `.github/`. Crie a branch padrão `main`
   com esse commit inicial antes de ativar a proteção.
2. Para repetir a proteção, faça a leitura do ruleset aprovado e aplique apenas os
   seus campos configuráveis no repositório de ensaio. Verifique que o alvo é o
   repositório autorizado e que a branch padrão se chama `main`.

```bash
set -euo pipefail
lab_repo='jhow-043/pour-soi-t03-lab-IDENTIFICADOR-APROVADO'
case "$lab_repo" in
  jhow-043/pour-soi-t03-lab-*) ;;
  *) exit 2 ;;
esac
test "$(gh api "repos/$lab_repo" --jq .full_name)" = "$lab_repo"
test "$(gh api "repos/$lab_repo" --jq .default_branch)" = main

rules=$(gh api repos/jhow-043/pour-soi/rulesets/29140337 |
  jq '{name,target,enforcement,conditions,rules,bypass_actors}')
gh api --method POST "repos/$lab_repo/rulesets" --input - <<<"$rules"
gh api "repos/$lab_repo/rules/branches/main"
```

3. Compare as regras efetivas com as do repositório real, desconsiderando IDs e
   origem do ruleset. Confirme modo ativo, exigência de PR, squash, resolução
   das conversas, histórico linear, bloqueio de force push e exclusão, zero
   aprovações formais e ausência de bypass. Deixe auto-merge desativado. Em caso
   de divergência, resolva a configuração do ensaio antes da prova. Se o lab já
   tiver o ruleset equivalente, reuse-o e pule o `POST`.
   [Regras disponíveis no GitHub](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets)

### Negativas e integração autorizada no lab

Registre o SHA da `main` com
`gh api "repos/$lab_repo/branches/main" --jq .commit.sha` antes e após cada operação.
Use o mesmo `lab_repo` confirmado em todas as estações. Valide o destino no próprio
comando, em vez de aproveitar um `origin` de outro checkout.

| Caso | Execução e evidência esperada |
| --- | --- |
| Push direto rejeitado pelo ruleset | Na sessão do proprietário, faça um commit fictício sobre a `main` do lab em uma branch local. Execute `git push "git@github.com:$lab_repo.git" HEAD:refs/heads/main`. A identidade tem escrita normal no repositório. Registre a rejeição do ruleset que exige PR e o mesmo SHA de base. Se o push for aceito, interrompa o ensaio e registre a falha do controle. |
| PR publicável pelo implementador | Faça um fork do lab na conta do implementador, publique uma alteração fictícia no fork e abra uma PR para `main` do lab. Registre o SHA da branch, o número da PR descartável e as permissões no fork e upstream. |
| Revisão independente | Com a terceira conta, confira o diff, registre o parecer sobre o SHA da PR do lab e resolva as conversas aplicáveis. Confirme que a própria conta do revisor difere das outras duas. |
| Merge recusado ao implementador | No terminal do implementador, confirme leitura da PR e conta com `push` ausente ou falso no upstream. Com a PR elegível e no SHA revisado, tente a operação do bloco abaixo. Registre o erro de permissão e o SHA inalterado. Se a operação for aceita, o ensaio falhou e a estratégia precisa ser revista. |
| Squash autorizado pelo proprietário | Após a negativa, o titular autoriza explicitamente e integra somente a PR do lab com `gh pr merge "$lab_pr" --repo "$lab_repo" --squash --match-head-commit "$reviewed_head"`. Confira o ator do merge, o SHA de integração, seu único pai igual à base anterior e a alteração resultante. |

Execute a prova de permissão do implementador com o número da PR descartável e o SHA
revisado já conferidos. A função só prossegue para um repositório descartável do
proprietário, diferente do repositório real.

```bash
case "$lab_repo" in
  jhow-043/pour-soi-t03-lab-*) ;;
  *) exit 2 ;;
esac
test "$(gh pr view "$lab_pr" --repo "$lab_repo" --json headRefOid --jq .headRefOid)" \
  = "$reviewed_head" || exit 2
gh api --method PUT "repos/$lab_repo/pulls/$lab_pr/merge" \
  -f merge_method=squash -f sha="$reviewed_head"
```

Confira os formulários em navegador autenticado. No repositório real, abra **New
issue**, selecione **Tarefa de engenharia** e verifique o nome, o prefixo e as seções
antes de fechar o formulário. No lab com os mesmos arquivos, veja o preenchimento
da descrição da PR antes de enviar a PR descartável. Compare os campos com o
ACV-006 Anexo D e com a leitura de templates no repositório real. Registre URL,
commit dos templates, identidade usada e resultado de cada conferência. Preserve os
registros de ensaio até o parecer. O proprietário decide eventual remoção do lab.

## Reprodução em um segundo Debian

1. Prepare uma VM Debian separada, com usuário novo, rede autorizada e diretório
   pessoal vazio. Instale Git, OpenSSH, `gh`, `jq`, Perl e um Secret Service funcional.
   Registre distribuição, versões, identidade do papel e SHA do procedimento utilizado.
2. Antes de criar qualquer credencial, confirme a ausência de autenticação herdada.
   Confira que diretório pessoal, cofre e socket de agente pertencem à VM. Prove o
   funcionamento do cofre com um item fictício criado e removido nessa mesma sessão.
3. Siga a [configuração da estação](GITHUB-SETUP.md#estação-de-trabalho) para criar
   uma chave SSH inédita e carregá-la no agente próprio. Cadastre apenas a chave
   pública na conta de ensaio. Confira o fingerprint do host e a saudação de
   `ssh -T`. Valide `git ls-remote --exit-code origin refs/heads/main` para o repositório
   autorizado daquela identidade.
4. Configure a autoria Git local com nome e e-mail público aprovado. Crie um
   commit fictício no fork de ensaio, confira a autoria pelo Git e publique nessa
   branch com a conta do implementador. Verifique o SHA e a autoria no GitHub.
5. Faça OAuth na sessão do papel e confira `gh auth status` com origem `keyring`.
   Confirme a conta com `gh api user --jq .login` e repita a leitura autenticada
   de permissões. O escopo adicional `project` é reservado à sessão do proprietário
   quando necessário. Registre códigos de saída, resultados e eventuais impedimentos.
6. No checkout local do fix, rode `bash tests/m00-github-importers.sh`. Guarde o
   resultado e o SHA. O ensaio dos importadores usa fixtures e é distinto das
   provas no GitHub com identidades reais de teste.

O segundo Debian, o lab e as identidades de ensaio precisam ser disponibilizados pelo
proprietário. A obtenção desses resultados continua sendo parte dos critérios de
aceitação. Mantenha as evidências sanitizadas para nova revisão independente.
