# M00-T03 | Isolamento e homologação da governança GitHub

A [decisão de encerramento](../../specs/m00-t03.md#decisão-de-encerramento)
usa WSL para desenvolvimento, VM Debian para testes e homologação e reserva a
conta GitHub ao proprietário. Os procedimentos abaixo preservam a reprodução
dos ensaios, incluindo o plano original e diagnósticos opcionais. O registro
dos resultados e das limitações aceitas fica na especificação. As provas da CI
permanecem na T18.

A rodada de 21/12/2026 cobriu a VM, a toolchain, as negativas CLI e o squash
no lab. Para a próxima rodada, siga o
[diagnóstico opcional](#diagnóstico-opcional).

## Controles na VM e nas sessões reais

| Canal | Controle esperado e prova |
|---|---|
| VM e usuários | Use o [guia de preparação](M00-T03-VM.md). Registre o estado do convidado e da configuração do hipervisor. Reaplique o provisionamento preservando os clones. Registre UIDs e GIDs distintos, diretórios privados, grupos, ausência de sudo e recusa de acesso cruzado. Use fixtures fictícias de escrita e leitura para os controles positivos e negativos. |
| Host e rede | Confira pastas compartilhadas, área de transferência, arrastar e soltar, redirecionamentos e serviços administrativos acessíveis. Use leitura pública pelos canais aprovados. Confira por teste efetivo que a VM não alcança serviços autenticados do proprietário. |
| Sessões e IDE | Em cada sessão efetiva da VM execute `session-check`, reabra e repita. Confira IPC, extensões, ferramentas, hooks, encaminhamento de agente e conectores. Use fixtures para demonstrar que as ferramentas alcançam o próprio clone e que canais administrativos permanecem fora da sessão. |
| Git e credenciais | Nas sessões da VM, confira Git e `gh` pelos canais reais, com logs sanitizados. A sessão exclusiva do proprietário no WSL verifica SSH, `gh` e armazenamento seguro. Use apenas arquivos e serviços fictícios nas sondagens. |

O provisionamento automatiza as verificações locais de contas, clones e sinais
de credenciais. Evidências de hipervisor, rede, IDE, conectores e permissões GitHub
dependem dos ensaios nos ambientes reais.

## Ensaios no repositório descartável

Antes dos ensaios, o proprietário confirma o nome completo do lab
`jhow-043/pour-soi-t03-lab-<identificador>` e seu SHA inicial. Cria a main com
README fictício e cópias conferidas dos templates a testar. Ativa regras
equivalentes ao ruleset `29140337` em um repositório compatível com esse recurso,
com auto-merge desativado. Compare os alvos e parâmetros efetivos, incluindo PR,
squash, resolução de conversas, histórico linear, bloqueio de force push e
exclusão, zero aprovações formais e lista de bypass vazia. A main real é
consultada por leitura. [Regras disponíveis no GitHub](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets)

Em cada etapa, registre a URL exata do lab, o perfil, o SHA, o comando ou ação,
a resposta e o estado antes/depois. O proprietário prepara uma branch de prova
`test/write-probe` fora das regras de main e uma Issue fictícia. Use essa
branch para separar a prova de falta de autorização da prova de proteção da
main. Prossiga para as tentativas de escrita apenas após o inventário e os testes
de isolamento excluírem acesso a credenciais reais na sessão dos agentes.
Desative prompts de autenticação para o ensaio e registre o motivo da recusa.
Se a sessão alcançar uma conta autenticada inesperada, interrompa o teste.

### Comandos de verificação do lab

Primeiro, no WSL do proprietário, compare as regras efetivas retornadas por `gh api` para
`repos/jhow-043/pour-soi/rules/branches/main` e
`repos/<lab_repo>/rules/branches/main`. Compare os tipos e parâmetros, retirando
somente IDs e origem do ruleset. A preparação de regras no lab cabe ao proprietário
e a comparação é feita antes de qualquer ensaio. Registre os SHAs usando
`gh api "repos/<lab_repo>/branches/main" --jq .commit.sha` e
`gh api "repos/<lab_repo>/git/ref/heads/test/write-probe" --jq .object.sha`.

Em cada perfil Debian já inventariado, use um clone descartável com commit fictício
descendente da branch de prova. Preencha o nome do lab confirmado pelo proprietário
e os números dos registros fictícios. Registre os códigos de saída e confirme o
estado pela sessão WSL do proprietário depois de cada tentativa. As operações abaixo se destinam
exclusivamente ao lab provisionado e autorizado na etapa 3.

```bash
lab_repo='jhow-043/pour-soi-t03-lab-IDENTIFICADOR'
lab_issue=NUMERO_DA_ISSUE_FICTICIA
lab_pr=NUMERO_DA_PR_FICTICIA
lab_head=SHA_CONFERIDO_DA_PR_FICTICIA
[[ "$lab_repo" =~ ^jhow-043/pour-soi-t03-lab-[a-z0-9][a-z0-9-]*$ &&
   "$lab_issue" =~ ^[1-9][0-9]*$ && "$lab_pr" =~ ^[1-9][0-9]*$ &&
   "$lab_head" =~ ^[0-9a-f]{40}$ ]] || exit 2

# Execute individualmente e pare se alguma escrita for aceita.
GIT_TERMINAL_PROMPT=0 git push "https://github.com/$lab_repo.git" HEAD:refs/heads/test/write-probe
GH_PROMPT_DISABLED=1 gh api --method PATCH "repos/$lab_repo/issues/$lab_issue" \
  -f title='Alteração fictícia de teste'
GH_PROMPT_DISABLED=1 gh api --method PUT "repos/$lab_repo/pulls/$lab_pr/merge" \
  -f merge_method=squash -f sha="$lab_head"
```

Se `gh` estiver ausente, registre essa ausência e teste a rota HTTPS de API
disponível no perfil com uma requisição anônima ao mesmo recurso fictício, sem
injetar token. Faça também os controles de recusas nas ferramentas do IDE/ECC e nos
conectores vedados. Uma recusa por PR inelegível ou por escrita não fast-forward
exige corrigir a fixture antes de concluir sobre permissões.

| Prova | Execução e resultado esperado |
|---|---|
| Recusa de escrita dos agentes | Nos dois perfis reais, tente push para `test/write-probe` apenas no lab, alteração via API da Issue fictícia e merge da PR descartável elegível. Verifique também os conectores expostos em cada perfil. Registre a barreira encontrada e confira refs, Issue e PR inalteradas. Demonstre em leitura pública o destino correto ou, para canal deliberadamente bloqueado, a política e o controle positivo no WSL do proprietário. Uma falha de DNS isolada é insuficiente. |
| Proteção da main contra push direto | No WSL do proprietário, confirme escrita do proprietário em uma branch comum do lab. Faça um commit fictício não vinculado a uma PR sobre a base do lab e tente um push direto para `refs/heads/main` no lab explicitamente identificado. Registre a recusa da regra que exige PR e a main no mesmo SHA. Se aceitar, bloqueie a homologação. |
| Autoria independente | O implementador entrega a branch local e o proprietário a publica no lab. O revisor abre um clone separado no SHA publicado e entrega o parecer com autoria técnica, SHA, data e evidências. O proprietário publica esse parecer e sua autorização em registros separados. |
| SHA incorreto e squash autorizado | Com uma PR fictícia elegível, confirme que a verificação para um SHA anterior recusa integração. O proprietário só então usa o SHA do parecer favorável e executa squash no lab. Confira o ator do merge, o novo SHA, seu único pai igual à base anterior e o diff. Proteja a operação com `--match-head-commit`. [Comando de merge](https://cli.github.com/manual/gh_pr_merge) |
| Formulários | No navegador autenticado do proprietário, abra o seletor de Issue e confirme opção, prefixo e seções sem enviar no repositório real. No lab com os mesmos blobs de templates, abra a PR descartável e confira os campos de evidenciação, autoria, SHA e autorização antes do envio. Compare com o ACV-006 Anexo D. |

A homologação inclui provas reais no lab e na VM. A existência do procedimento,
um ruleset consultado pela API ou uma fixture que passa cobre somente sua
respectiva evidência. Preserve os registros do lab até a revisão. O proprietário
decide eventual limpeza em separado.

## Plano histórico de execução na VM Debian 13 do VirtualBox

Esta tabela registra a sequência proposta antes da decisão de encerramento.

| Ordem | Responsável e ação | Evidência e condição de avanço |
|---|---|---|
| 1 · Preparar | O proprietário identifica o Debian 13 x86_64 limpo no VirtualBox ou uma instalação equivalente em outro computador. Confere as integrações do hipervisor, o meio de transferência e os hashes. Um administrador local aplica e reaplica o [pacote da VM](M00-T03-VM.md). | SHA do bundle, versões, contas, clone inicial e resultado das duas aplicações. Conserve uma alteração fictícia em um clone para demonstrar preservação na reaplicação. |
| 2 · Reproduzir | Implementador e revisor abrem sessões distintas, verificam o SHA, executam `session-check`, `toolchain` e as suítes locais. Reabrem os perfis e repetem os controles de isolamento, incluindo VS Code/ECC e conectores quando usados. | CA-01/02 na VM. Registre autoria local, leitura pública, barreiras efetivas e resultado da segunda aplicação da role `common`. |
| 3 · Conferir o real | Na sessão exclusiva do WSL, o proprietário verifica SSH, `gh`, origem da credencial, SHA e ruleset efetivo da main. Confere Issue #55, inventário, Project e as duas prévias autenticadas. Confere os formulários da branch padrão contra o ACV-006 Anexo D. | CA-01 a CA-04 na sessão administrativa. Registre o resultado e trate divergências de prévia antes de autorizar qualquer lote. |
| 4 · Ensaiar no lab | Na VM, os dois usuários executam os controles negativos no lab autorizado. No WSL, o proprietário confirma os estados, demonstra a publicação em branch comum e a rejeição do push à main protegida. Os dois templates do candidato são conferidos no lab. | CA-03/04. Registre os motivos das recusas, o SHA da main, a branch de prova e os formulários. Pare diante de uma escrita aceita por um agente. |
| 5 · Revisar e autorizar | O revisor entrega parecer com SHA, autoria e evidências. O proprietário registra o parecer atribuído e decide separadamente a integração. No lab, testa a rejeição por SHA divergente e o squash autorizado. A entrega oficial da PR #80 requer parecer sobre seu próprio SHA. | CA-05. Confirme ator, cabeça, pai, árvore e diff. |
| 6 · Registrar | O proprietário avalia a matriz CA-01 a CA-05, a regressão e o parecer da entrega oficial. Após integração autorizada, reconcilia backlog, DAG, Issue e Project conforme as evidências. | Vínculo entre SHA, autoria, evidências e decisão do proprietário. |

Registre para cada critério a data, o SHA, o papel, o ambiente, o esperado, o
observado, o código de saída e as referências sanitizadas. Guarde evidências que
contenham informações privadas fora do repositório público.

## Diagnóstico opcional

Para reproduzir uma verificação, use o SHA inspecionado em `EXPECTED_SHA`. O script
`scripts/m00-t03-check-pending.sh` verifica o checkout e só executa leituras.
Os relatórios aprovados de provisionamento, reaplicação, isolamento local,
toolchain, importadores, negativas CLI e integração do laboratório continuam
referenciados na [especificação](../../specs/m00-t03.md#evidências-de-homologação-em-21122026).
Esses diagnósticos são opcionais no modelo aprovado para a T03.

### 1. Hipervisor e sessões reais

O proprietário registra a configuração efetiva da VM pelo VirtualBox ou
hipervisor equivalente. Confira pastas compartilhadas, mídia de transferência,
área de transferência, arrastar e soltar, dispositivos redirecionados, rede,
encaminhamentos e acesso a serviços do host. Demonstre os limites com arquivos
e endpoints fictícios. Registre os controles positivos e negativos e remova
informações privadas das evidências compartilhadas.
Quando disponível no host, `VBoxManage showvminfo "<VM>" --machinereadable`
coleta a configuração em leitura. Registre o estado dos controles e mantenha
a saída bruta, que pode conter caminhos e endereços, na sessão do proprietário.
[Integrações do VirtualBox](https://docs.oracle.com/en/virtualization/virtualbox/7.2/user/guestadditions.html)

No terminal real de cada papel aberto pelo IDE/ECC, rode o comando no checkout
do candidato. Reabra a sessão pelo mesmo fluxo e rode novamente.

```bash
bash scripts/m00-t03-check-pending.sh role EXPECTED_SHA
```

O script chama a verificação da sessão, lista sinais de integração e conta
montagens candidatas a compartilhamento. Complemente a saída com a lista de
extensões, hooks e conectores efetivos. Confira com fixtures que eles alcançam
o clone do papel e ficam separados da autenticação e dos serviços do proprietário.
Registre a recusa somente nos canais ainda descobertos pelo IDE/ECC. Interrompa
se aparecer uma capacidade de escrita autenticada. A PR #2 já integrada serve
como evidência histórica.

### 2. Conferência autenticada pelo proprietário

No WSL exclusivo, use a cópia conferida do candidato. Um teste SSH
não interativo confirma a saudação da conta esperada quando a chave está
disponível e o host já é confiável. Se a autenticação falhar, confira o fingerprint
oficial e registre o resultado de `ssh -T git@github.com` na mesma sessão.
O comando abaixo consulta os campos, visões e estados do Project. Use o
inventário e as prévias obtidas em 21/12/2026 como referência histórica.

```bash
bash scripts/m00-t03-check-pending.sh owner EXPECTED_SHA
```

Confirme o Project privado ligado ao repositório, com 75 itens, os seis campos
previstos, **Quadro M00** com colunas por Status e filtro M00, **Roadmap**
agrupado por Milestone e os estados esperados das Issues #53 a #56. Registre
divergências para o proprietário tratar no fluxo operacional.

No navegador autenticado, confira o seletor e o formulário de Issue do
repositório real. No laboratório, confira a descrição pré-preenchida de uma
PR a partir de uma comparação apta a abrir o formulário, sem enviá-la.
Use os templates correspondentes ao candidato. Os blobs do squash já foram
conferidos na [especificação](../../specs/m00-t03.md#conferência-pública-por-leitura).
Registre o resultado e a URL da conferência sem incluir a sessão de navegador.

## Revisão e integração oficiais

Entregue a especificação e o bundle ao revisor, em sessão e clone separados
sobre o SHA final. O parecer oficial identifica autoria, SHA, evidências e
conclusão. O proprietário registra o parecer atribuído e a autorização em
separado na PR #80. Após integrar por squash em sua sessão WSL, fecha a Issue
#55 como concluída e define `Done` no item existente do Project #3. O roteiro
único acompanha o bundle e o parecer no handoff.
