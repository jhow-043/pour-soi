# Configuração do Git e GitHub

A [decisão de governança](BASELINE.md#governança-github-aprovada-em-15122026)
reserva a operação autenticada do GitHub ao proprietário no Windows. O
[procedimento de isolamento e ensaios](M00-T03-ENSAIOS.md) organiza o diagnóstico,
as autorizações específicas e a homologação da T03.

## Windows do proprietário

- Use Git, OpenSSH, `gh` e navegador nativos do Windows no perfil do proprietário.
  Registre as versões e a conta. Use a identidade local aprovada e o e-mail
  `noreply` informado pelo GitHub. Um commit local pode ter autoria diferente da
  conta que publica o commit no GitHub.
- Mantenha a chave SSH privada com frase secreta e o cofre do GitHub CLI no Windows.
  Ao cadastrar uma chave, envie apenas a chave pública. Confirme o fingerprint
  oficial do host e a conta retornada por `ssh -T git@github.com`. A saudação correta
  pode vir com código de saída 1. A autenticação SSH e o protocolo Git são
  verificados no terminal nativo do proprietário.
  [Fingerprints oficiais](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) ·
  [Teste de conexão SSH](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- Na sessão própria, use `gh auth login --hostname github.com --git-protocol ssh --web`
  e confira `gh auth status --hostname github.com` e `gh api user --jq .login`.
  Confirme a origem segura da credencial antes de prosseguir. Se o `gh` registrar
  fallback em `hosts.yml`, interrompa e trate o credenciamento recém-criado na
  própria sessão, preservando as demais entradas. Autorize `project` somente
  quando a operação exigir. Retenha só a informação de conta, origem e escopos.
  [Manual de autenticação](https://cli.github.com/manual/gh_auth_login)
- As conexões de GitHub do proprietário, seu navegador e os helpers de Git ficam
  fora dos perfis de desenvolvimento e revisão. Verifique também conectores e
  serviços executados fora do WSL. Se um login, helper ou conector anterior permitir
  acesso pelos agentes, o proprietário trata esse alcance como impedimento e decide
  sobre a retirada ou revogação pontual antes de habilitar o perfil. O Git
  Credential Manager pode compartilhar o
  cofre do Windows com o WSL quando configurado como helper desse ambiente.
  [Git e credenciais no WSL](https://learn.microsoft.com/en-us/windows/wsl/tutorials/wsl-git)

No clone administrativo, confira a autoria e os destinos. Os comandos de escrita
no GitHub apresentados neste documento são reservados ao proprietário no Windows.

```powershell
git remote -v
git config --local user.name 'NOME CONFIRMADO'
git config --local user.email 'ENDEREÇO NOREPLY CONFIRMADO'
git config --local user.useConfigOnly true
git var GIT_AUTHOR_IDENT
gh api 'repos/jhow-043/pour-soi/rulesets/29140337' --jq '{id, enforcement, rules, bypass_actors}'
gh api 'repos/jhow-043/pour-soi/rules/branches/main'
gh api 'repos/jhow-043/pour-soi/branches/main/protection'
```

Registre se a proteção clássica existe ou qual código HTTP foi retornado. A prova
da proteção efetiva inclui o ruleset ativo, as regras aplicáveis e o SHA,
independentemente da presença de uma regra clássica.

## Desenvolvimento e revisão em Debian WSL

- Use clones Linux separados para a implementação e a revisão, com diretórios
  `.git`, sessões, ambiente de execução e evidências independentes. Worktrees são
  permitidas dentro do clone de um mesmo papel. Use branches curtas e configure a
  identidade local do autor. O revisor recebe o SHA e os critérios e verifica a
  correspondência em seu próprio checkout.
- Preserve VS Code e ECC no uso diário. Valide os canais disponíveis no perfil
  real, inclusive extensões locais e remotas, comandos e hooks do ECC, IDE IPC
  e conectores. O agente pode editar, testar e ler o que é público por canais
  aprovados. O cofre, os helpers do Windows e as sessões administrativas ficam
  fora de seu alcance. A instalação e a fixação de versões do ECC continuam no
  escopo previsto para a T24. [Desenvolvimento com VS Code no WSL](https://code.visualstudio.com/docs/remote/wsl)
- Preserve documentação e downloads públicos e o clone/fetch público onde o
  perfil permite leitura sem autenticação, sem proxy autenticado e sem acesso
  ao host Windows. Se o canal não separar leitura e escrita (por exemplo,
  o Git pode usar `POST` para fetch), use o leitor público disponível ou
  entregue o checkout ou cache verificado por bundle. Um bloqueio por método
  HTTP sozinho não caracteriza os canais permitidos de Git. A escolha de uma
  barreira que prejudique a rotina exige avaliação com o proprietário.

O [diagnóstico de WSL](../../scripts/m00-t03-audit-wsl.sh) identifica sinais de
integração e de configuração sem chamar logins, helpers ou executáveis do Windows.
Ele é um inventário. A aceitação depende também dos ensaios positivos e negativos
nos perfis reais.

## Transferência de bundle e parecer

1. No WSL, o implementador prepara um bundle com a ref da branch e a base
   acordada. Inclua no handoff a tarefa, PR existente, base, SHA de destino, ref,
   hashes SHA-256 dos arquivos e testes ou impedimentos. O revisor produz um
   parecer separado em Markdown, com identificação da sessão, data, SHA,
   conclusão e referências às evidências. Confira antes da entrega se os
   arquivos contêm só material apto à revisão. [Git bundle](https://git-scm.com/docs/git-bundle)
2. Use uma pasta de entrega no disco Linux do agente com arquivos regulares
   `.bundle` e `.md`. A partir do Windows, o proprietário copia explicitamente
   esses arquivos pela pasta WSL selecionada, como
   `\\wsl.localhost\<distribuição>\home\<usuário>\entrega`, ou por um canal local
   aprovado com a mesma direção de transferência. Separe a pasta receptora
   do cofre, dos perfis administrativos e do clone de trabalho. Recuse links,
   pontos de reanálise e arquivos inesperados. Compare os hashes copiados com
   o handoff e abra o parecer como texto. Hashes verificam os bytes da entrega.
3. No clone Windows confiável que contém a base, confira o repositório e o SHA
   remoto esperado, verifique o bundle, busque somente a ref declarada e inspecione
   o diff sem fazer checkout ou executar os arquivos recebidos. A publicação
   posterior é uma operação distinta do proprietário. Se a branch remota
   avançou ou o SHA divergir do handoff, interrompa e reconcilie.

```bash
# WSL, após verificar a base e a branch do handoff.
base=SHA_PUBLICADO_VERIFICADO
branch=chore/m00-t03
git merge-base --is-ancestor "$base" "refs/heads/$branch" &&
  git bundle create entrega-t03.bundle "$base..refs/heads/$branch" &&
  git bundle verify entrega-t03.bundle &&
  sha256sum entrega-t03.bundle
```

```powershell
# Windows, no clone administrativo existente. Preencha conforme o handoff.
$ref = 'refs/heads/chore/m00-t03'
$base = 'SHA_PUBLICADO_VERIFICADO'
$expected = 'SHA_DO_BUNDLE'
$bundle = 'C:\pasta-de-recepcao\entrega-t03.bundle'
$allowed = @('git@github.com:jhow-043/pour-soi.git', 'https://github.com/jhow-043/pour-soi.git')
if ((git remote get-url origin) -cnotin $allowed -or
    (git remote get-url --push origin) -cnotin $allowed) {
    throw 'O clone aponta para outro repositório'
}
Get-FileHash -Algorithm SHA256 -LiteralPath $bundle
git fetch --no-tags origin $ref
if ($LASTEXITCODE -ne 0 -or (git rev-parse FETCH_HEAD) -ne $base) {
    throw 'A branch remota diverge da base do handoff'
}
git bundle verify $bundle
if ($LASTEXITCODE -ne 0) { throw 'Bundle inválido' }
git bundle list-heads $bundle
git -c submodule.recurse=false fetch --no-tags $bundle $ref
if ($LASTEXITCODE -ne 0) { throw 'Falha ao importar a ref declarada' }
$candidate = git rev-parse FETCH_HEAD
if ($candidate -ne $expected) { throw 'SHA diferente do handoff' }
git merge-base --is-ancestor $base $candidate
if ($LASTEXITCODE -ne 0) { throw 'A entrega exige reconciliação' }
git -c core.pager=cat diff --no-ext-diff --no-textconv $base $candidate
```

Depois de conferir hash, ref, diff e permissões, o proprietário pode
publicar a ref existente por avanço direto com
`git push origin "$($candidate):$ref"` no PowerShell. Na PR, publique o parecer
em nome do revisor identificado, com SHA, conclusão e evidências. Registre a
decisão humana em separado. Um SHA novo exige nova revisão e autorização.

## Issues, milestones e Project

O proprietário faz a prévia autenticada no Windows nativo, com versões
verificadas de Bash, Perl, jq e gh. O Bash usado nessa etapa deve chamar o `gh`
do Windows, com seu cofre local. Se essa combinação estiver indisponível, registre
o bloqueio da prévia autenticada e trate os pré-requisitos no Windows. Rode apenas
a cópia dos scripts já inspecionada e aprovada para essa sessão.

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
