# Configuração do Git e GitHub

A [decisão de governança](BASELINE.md#governança-github-aprovada-no-encerramento-da-m00-t03)
usa WSL para desenvolvimento e reserva a publicação e a integração no GitHub
à sessão autenticada do proprietário nesse ambiente. A VM Debian atende aos
testes e à homologação.
Consulte o [guia de preparação da VM](M00-T03-VM.md) e o
[procedimento de ensaios](M00-T03-ENSAIOS.md).

## Sessão exclusiva do proprietário no Debian WSL

- Use Git, OpenSSH e `gh` do WSL, em sessão reservada ao proprietário. Registre
  versões, conta e origem da credencial. Mantenha a chave SSH privada com frase
  secreta e o token do `gh` em armazenamento seguro do proprietário no WSL.
  Confira o fingerprint oficial do host antes de `ssh -T git@github.com`.
  O GitHub pode confirmar a conta e retornar código 1.
  [Fingerprints oficiais](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints)
- Na sessão exclusiva, o proprietário usa `gh auth login --hostname github.com --git-protocol ssh --web`
  quando necessário e confere `gh auth status --hostname github.com` e `gh api user --jq .login`.
  Se houver fallback para armazenamento em arquivo, trate a origem da credencial antes
  de prosseguir. Autorize o escopo `project` quando a operação exigir.
  [Manual de autenticação](https://cli.github.com/manual/gh_auth_login)
- Mantenha o cofre, o navegador autenticado, helpers, agentes SSH, proxies e conectores
  de escrita fora dos perfis da VM. Confira também os conectores que executam fora dela.
  O [inventário WSL](../../scripts/m00-t03-audit-wsl.sh) registra sinais locais sem logins
  ou valores de credenciais. Execute-o na sessão do proprietário quando necessário.

No clone administrativo, o proprietário confere autoria, destino e regras aplicadas.

```bash
git remote -v
git config --local user.name 'NOME CONFIRMADO'
git config --local user.email 'ENDEREÇO NOREPLY CONFIRMADO'
git config --local user.useConfigOnly true
git var GIT_AUTHOR_IDENT
gh api 'repos/jhow-043/pour-soi/rulesets/29140337' --jq '{id, enforcement, rules, bypass_actors}'
gh api 'repos/jhow-043/pour-soi/rules/branches/main'
gh api 'repos/jhow-043/pour-soi/branches/main/protection'
```

Registre o SHA da main, o ruleset e as regras efetivas. Registre também a presença
da proteção clássica ou seu código HTTP.

## Implementação e revisão

Cada papel usa sua própria sessão e seu próprio clone, com autoria Git local e
evidências próprias. Worktrees permanecem no clone do respectivo papel. O revisor
recebe o SHA, os critérios e as evidências para conferência independente.

Use canais de leitura pública e downloads. Preserve VS Code e ECC no WSL
e mantenha a autenticação e os conectores de escrita do proprietário sob sua
custódia. A fixação do ECC e de seus hooks permanece na T24.

## Transferência de bundle e parecer

1. No clone de desenvolvimento, o implementador prepara o bundle e o handoff com a tarefa, PR, base,
   SHA de destino, ref, hashes SHA-256 e resultados. O revisor entrega um parecer
   Markdown com autoria técnica, data, SHA, conclusão e evidências.
2. O proprietário recebe apenas os arquivos regulares identificados por um canal
   local aprovado. Uma mídia temporária de leitura é uma opção de entrada na VM.
   Confira os hashes, mantenha a recepção fora do cofre e abra o parecer como texto.
3. No Debian WSL, em seu clone administrativo, o proprietário confere as refs e
   recebe apenas a ref do bundle declarada no handoff. A publicação e o squash
   oficial são decisões próprias do proprietário. Divergência de SHA ou avanço da
   branch remota exige nova conferência.

```bash
# Clone de desenvolvimento, na branch do implementador.
git bundle create entrega-t03.bundle refs/heads/chore/m00-t03
git bundle verify entrega-t03.bundle
sha256sum entrega-t03.bundle
```

```bash
# Clone administrativo do proprietário no WSL. Preencha conforme o handoff.
ref=refs/heads/chore/m00-t03
base=SHA_PUBLICADO_VERIFICADO
expected=SHA_DO_BUNDLE
bundle=/caminho/conferido/entrega-t03.bundle
case "$(git remote get-url origin)" in
    git@github.com:jhow-043/pour-soi.git|https://github.com/jhow-043/pour-soi.git) ;;
    *) exit 2 ;;
esac
case "$(git remote get-url --push origin)" in
    git@github.com:jhow-043/pour-soi.git|https://github.com/jhow-043/pour-soi.git) ;;
    *) exit 2 ;;
esac
git fetch --no-tags origin "$ref" || exit
[[ $(git rev-parse FETCH_HEAD) == "$base" ]] || exit 2
git bundle verify "$bundle" || exit
git bundle list-heads "$bundle"
git -c submodule.recurse=false fetch --no-tags "$bundle" "$ref" || exit
candidate=$(git rev-parse FETCH_HEAD) || exit
[[ $candidate == "$expected" ]] || exit 2
git merge-base --is-ancestor "$base" "$candidate" || exit
git --no-pager diff --no-ext-diff --no-textconv "$base" "$candidate"
```

Depois das conferências e havendo autorização para publicar, o proprietário pode
usar `git push origin "$candidate:$ref"` para avançar a branch existente. Na PR,
registra separadamente o parecer atribuído ao revisor e a autorização de integração.
Um novo SHA exige nova revisão e autorização.

Para a PR #80, use o roteiro único do handoff, que reúne a publicação, a
integração vinculada ao SHA e a reconciliação da Issue #55 e do Project #3.

## Issues, milestones e Project

O proprietário faz a prévia autenticada no Debian WSL, com versões
verificadas de Bash, Perl, jq e gh. Rode apenas a cópia dos scripts inspecionada e
aprovada para essa sessão exclusiva.

```bash
perl scripts/m00-github-manifest.pl
bash scripts/m00-github-issues.sh preview
bash scripts/m00-github-project.sh 3 preview
```

Os dois comandos `preview` devem indicar zero operações pendentes após a importação.
Compare 9 milestones, 75 Issues, 51 vínculos de pai–filho e 63 dependências com o
manifesto. Os importadores bloqueiam bloqueadores excedentes antes de gravar e
preservam estados já atribuídos. O Project nº 3 é privado e vinculado ao repositório.
Confira os campos de planejamento e as visualizações **Quadro M00** e **Roadmap**.
O proprietário atualiza estados operacionais e aplica um lote somente após
conferir a prévia, quando a mudança estiver autorizada. Em caso de falha, refaça a
prévia e retome pelos IDs existentes. Os testes com fixtures rodam no Debian com
`bash tests/m00-github-importers.sh`.

Referências públicas para evidência do inventário podem ser extraídas em leitura.

```bash
gh api --paginate 'repos/jhow-043/pour-soi/issues?state=all&per_page=100' \
  --jq '.[] | select(has("pull_request") | not)
    | (.title | capture("^\\[(?<id>[^]]+)\\]").id) as $id
    | [$id, .number, .html_url] | @tsv' | sort
```
