# M00-T03 | Isolamento e homologação da governança GitHub

A [decisão de 15/12/2026](BASELINE.md#governança-github-aprovada-em-15122026) usa
uma única conta pessoal GitHub no Windows do proprietário. Implementador e revisor
atuam em sessões e clones independentes no Debian WSL. A VM Debian adicional
continua obrigatória para a homologação da T03. O procedimento abaixo prepara os
ensaios, cujos resultados devem ser registrados na [especificação](../../specs/m00-t03.md).
A CI permanece na T18.

## Intervenções em sequência

| Etapa | Ação do proprietário | Evidência que permite avançar |
|---|---|---|
| 1. Inventariar | Abra o VS Code e o ECC pelo caminho habitual e obtenha o diagnóstico somente leitura descrito abaixo. No Windows, confirme as distribuições com `wsl.exe --list --verbose` e quais extensões, ferramentas e conectores atendem cada sessão. | Relatórios sanitizados dos perfis efetivamente usados, com os canais necessários à rotina identificados. |
| 2. Aprovar a separação | Revise com o implementador o diagnóstico e a menor mudança capaz de isolar a sessão administrativa. Autorize cada alteração de Windows ou WSL antes de aplicá-la. | Mapa de canais com a configuração aprovada, responsáveis e verificações previstas. Se a proposta comprometer a rotina, o proprietário decide entre as alternativas descritas abaixo. |
| 3. Autorizar o lab | Reserve um repositório GitHub descartável na conta existente e uma VM Debian sem credenciais do proprietário. Confirme o destino de cada ensaio e as fixtures fictícias. | URL e SHA inicial do lab, ruleset efetivo equivalente ao real e identificação da VM. |
| 4. Fazer os controles positivos | No Windows, confirme autenticação e cofre, teste a proteção no lab, publique o parecer independente e execute o squash da PR descartável com a autorização registrada. | Ator, cabeças antes e depois, decisão, registros separados e referência ao parecer. Os agentes fornecem as provas negativas e o relatório do segundo Debian. |
| 5. Publicar a entrega oficial | Confira o bundle, a autoria do parecer e o SHA. Publique o avanço direto da branch já existente e os registros autorizados. | A PR aberta aponta para o SHA conferido. Provas pendentes continuam registradas e bloqueiam o encerramento da T03. |

### Primeiro diagnóstico, sem mudanças

Execute no terminal que o implementador usa no VS Code/ECC e repita no terminal
do revisor quando ele estiver disponível. Rode na raiz do clone de cada papel.

```bash
bash scripts/m00-t03-audit-wsl.sh
```

O comando registra presença ou ausência de sinais locais, sem valores de
credenciais, sem login e sem rede. Indique qual foi o papel e o modo de abrir a
sessão. No Windows, informe somente a distribuição e a versão WSL pertinentes e
quais canais o VS Code/ECC de cada papel usa. Consulte também se há conectores
externos com escrita ou sessões do proprietário disponíveis aos agentes.
Nenhum desses passos exige abrir um cofre ou alterar configuração.

## Controles a verificar nas sessões reais

| Canal | Controle esperado e prova |
|---|---|
| Windows e outros clones | Identifique volumes Windows, compartilhamentos, montagens explícitas e diretórios pessoais. Em cada perfil, prove que é possível ler sua própria fixture e negado acessar um arquivo fictício do proprietário ou escrever no clone do outro papel. Restrinja a capacidade de remontar volumes ou elevar privilégios. |
| Interoperabilidade | Verifique execução de executáveis Windows, `WSLENV` e presença de caminhos Windows. Teste a recusa de invocar um executável fictício do host. Avalie `automount`, `fstab` e `interop` por distribuição somente se necessário e com autorização. Desabilitar montagem automática deixa em aberto montagens manuais por processos com permissão. |
| VS Code e ECC | Identifique extensões locais/remotas, comandos, hooks e agentes que realmente rodam. Verifique `VSCODE_IPC_HOOK_CLI`, WSLg e ferramentas do host. Conserve editar, testar, revisar e ler recursos públicos. Isole o processo que executa comandos do agente de RPCs capazes de abrir o navegador ou invocar a sessão administrativa. |
| Cofres, Git e sockets | Revise Git global/local/incluído, helpers, `askpass`, cofre `gh`, agente SSH e GPG, D-Bus, Docker e sockets expostos. Verifique se o perfil efetivo alcança apenas agentes e serviços próprios previstos. Use arquivos e sockets fictícios para os controles positivos, sem tentar extrair uma credencial real. |
| Ambiente e rede | Confira presença de variáveis de credencial, proxies, redirecionamentos e acesso a serviços no host, inclusive pelo localhost em rede espelhada. Preserve o acesso público necessário por leitores anônimos. Um canal de Git público pode aceitar fetch e ainda impedir recepção de pushes. Prove o bloqueio de escrita no canal efetivamente disponível, inclusive quando o acesso passa por ferramentas fora do WSL. |
| Conectores e serviços externos | Confira permissões na interface que executa as ferramentas. Retire dos perfis dos agentes conexões capazes de operar como proprietário. Confirme que o revisor e o implementador não conseguem pedir uma escrita por browser, conector ou proxy autenticado. |

Registre a configuração efetiva dos dois papéis depois de reabrir as sessões.
Opções do WSL, o cofre e as permissões de conectores atuam em camadas diferentes.
Ausência de uma variável ou de um comando no `PATH` é só um sinal de inventário.
[Configuração do WSL](https://learn.microsoft.com/en-us/windows/wsl/wsl-config) ·
[Interoperabilidade do WSL](https://learn.microsoft.com/en-us/windows/dev-environment/wsl-interop)

### Se o WSL não atender ao critério

Compare as alternativas com o proprietário antes de alterar o ambiente.

- **Conter o processo do agente no WSL.** Manter VS Code como editor e ECC no
  perfil que possa executar localmente, com montagens e sockets limitados.
  Comprovar a produtividade e executar de novo as provas de isolamento pelos
  comandos reais da extensão e do terminal.
- **Usar VS Code com conexão a uma VM Debian isolada.** Preservar a interface do
  editor e usar a VM para os comandos ou a sessão que não possa ser contida no
  WSL. Informar o impacto sobre desempenho, instalação e handoff. A alteração do
  ambiente habitual depende de decisão do proprietário.

Em ambos os casos, use uma leitura anônima de documentação, dependências e Git
quando ela puder ser isolada. Para um canal sem essa garantia, use a cópia pública
verificada ou o cache de dependências como entrada. Mantenha a T03 bloqueada
enquanto qualquer caminho de escrita oficial continuar acessível ao agente.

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

Primeiro, no Windows, compare as regras efetivas retornadas por `gh api` para
`repos/jhow-043/pour-soi/rules/branches/main` e
`repos/<lab_repo>/rules/branches/main`. Compare os tipos e parâmetros, retirando
somente IDs e origem do ruleset. A preparação de regras no lab cabe ao proprietário
e a comparação é feita antes de qualquer ensaio. Registre os SHAs usando
`gh api "repos/<lab_repo>/branches/main" --jq .commit.sha` e
`gh api "repos/<lab_repo>/git/ref/heads/test/write-probe" --jq .object.sha`.

Em cada perfil Debian já inventariado, use um clone descartável com commit fictício
descendente da branch de prova. Preencha o nome do lab confirmado pelo proprietário
e os números dos registros fictícios. Registre os códigos de saída e confirme o
estado pelo Windows depois de cada tentativa. As operações abaixo se destinam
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
| Recusa de escrita dos agentes | Nos dois perfis reais, tente push para `test/write-probe` apenas no lab, alteração via API da Issue fictícia e merge da PR descartável elegível. Verifique também os conectores expostos em cada perfil. Registre a barreira encontrada e confira refs, Issue e PR inalteradas. Demonstre em leitura pública o destino correto ou, para canal deliberadamente bloqueado, a política e o controle positivo no Windows. Uma falha de DNS isolada é insuficiente. |
| Proteção da main contra push direto | No Windows, confirme escrita do proprietário em uma branch comum do lab. Faça um commit fictício não vinculado a uma PR sobre a base do lab e tente um push direto para `refs/heads/main` no lab explicitamente identificado. Registre a recusa da regra que exige PR e a main no mesmo SHA. Se aceitar, bloqueie a homologação. |
| Autoria independente | O implementador entrega a branch local e o proprietário a publica no lab. O revisor abre um clone separado no SHA publicado e entrega o parecer com autoria técnica, SHA, data e evidências. O proprietário publica esse parecer e sua autorização em registros separados. |
| SHA incorreto e squash autorizado | Com uma PR fictícia elegível, confirme que a verificação para um SHA anterior recusa integração. O proprietário só então usa o SHA do parecer favorável e executa squash no lab. Confira o ator do merge, o novo SHA, seu único pai igual à base anterior e o diff. Proteja a operação com `--match-head-commit`. [Comando de merge](https://cli.github.com/manual/gh_pr_merge) |
| Formulários | No navegador autenticado do proprietário, abra o seletor de Issue e confirme opção, prefixo e seções sem enviar no repositório real. No lab com os mesmos blobs de templates, abra a PR descartável e confira os campos de evidenciação, autoria, SHA e autorização antes do envio. Compare com o ACV-006 Anexo D. |

A homologação inclui provas reais no lab e na VM. A existência do procedimento,
um ruleset consultado pela API ou uma fixture que passa cobre somente sua
respectiva evidência. Preserve os registros do lab até a revisão. O proprietário
decide eventual limpeza em separado.

## Segundo Debian e entrega das evidências

1. Em VM Debian limpa, registre versão, Git, SSH, Bash, jq e Perl. Configure
   autoria local para o ensaio, sem importar chaves, tokens, perfis de navegador,
   cofre, mounts ou sockets do proprietário. Prepare dois clones separados no
   SHA em avaliação, por leitura pública ou a partir do bundle verificado.
2. Repita o diagnóstico, os controles de presença/ausência com fixtures fictícias
   e as provas de recusa de escrita do lab. Confirme leitura pública ou entrada
   por bundle, commits locais, autoria verificável e separação do outro checkout.
   Faça o controle positivo de publicação e autenticação somente no Windows.
3. Execute `bash tests/m00-github-importers.sh` e registre resultado, links e SHA.
   O proprietário confronta as prévias autenticadas do Windows com o inventário
   vigente e a versão testada dos scripts.
4. Entregue uma matriz com os cinco critérios, esperado, observado, código de
   saída, ambiente e link, classificando cada resultado como aprovado, falhou
   ou pendente. Sanitizar as evidências antecede a publicação. Guarde saídas
   sensíveis fora do repositório público. Provas de isolamento voltam a ser
   obrigatórias após mudanças de perfil, de extensões/conectores ou da barreira.

A transferência e publicação estão no [procedimento Git e GitHub](GITHUB-SETUP.md).

## Plano de execução na VM Debian 13 do VirtualBox

| Ordem | Responsável e ação | Evidência e condição de avanço |
|---|---|---|
| 1 · Preparar | O proprietário identifica a VM existente e confirma se seu estado serve como Debian limpo para a T03. Se necessário, escolhe um snapshot limpo já disponível ou aprova um clone descartável da VM. Identifica a versão do VirtualBox, revisa a rede e mantém pastas compartilhadas, área de transferência, arrastar e soltar, redirecionamentos e acessos administrativos fora dos perfis de ensaio. Transfere o bundle por canal local aprovado e confere SHA-256 e ref. | Versões do host VirtualBox, convidado e ferramentas; identificação da base da VM; inventário sanitizado das integrações; bundle e SHA conferidos. |
| 2 · Reproduzir | Implementador e revisor abrem sessões sem privilégios administrativos, com usuários e clones Linux separados na VM, no mesmo SHA de entrega. Registram autoria fictícia com configuração Git local, testam commit em branch de prova, leitura pública pelos canais previstos, acesso à própria fixture e recusa de acesso aos recursos fictícios do outro papel. Repetem a auditoria, os ensaios de barreira após reabrir as sessões e a suíte dos importadores. | CA-01/02 na VM. Registrar também as provas correspondentes nos dois perfis reais do WSL, incluindo o acesso efetivo via VS Code/ECC e conectores. |
| 3 · Conferir o real | No Windows nativo, o proprietário verifica SSH, `gh`, origem da credencial e ruleset efetivo da main. Confere a Issue #55, os estados da T04, os 75 IDs, 9 milestones, 51 vínculos pai–filho, 63 bloqueios, campos e visões. Executa as duas prévias autenticadas e compara com o inventário. Abre o seletor de Issue e confere o template da branch padrão contra o Anexo D. | CA-01 a CA-04 no ambiente administrativo. Registro dos SHAs e regras, das prévias e da inspeção visual. Qualquer divergência volta para avaliação antes de aplicar um lote. |
| 4 · Ensaiar no lab | Mediante autorização do proprietário, use somente o lab descartável e as fixtures da seção anterior. Confirme a equivalência das regras, a elegibilidade da PR fictícia e os estados iniciais. Nos dois perfis reais do WSL e nos da VM, execute as provas negativas de push, escrita de API e merge. O proprietário confirma refs e registros após cada tentativa, demonstra publicação em branch comum e rejeição de push autenticado à main. Instale no lab os blobs dos dois templates do candidato e confira o seletor de Issue e o preenchimento da PR. | CA-03/04. Recusas atribuídas ao controle observado, ramo comum gravável pelo proprietário, main preservada, formulários conferidos. Pare se um perfil de agente conseguir escrever. |
| 5 · Revisar e autorizar | O revisor entrega parecer independente do lab, com autoria técnica, SHA, conclusão e evidências. O proprietário publica o parecer atribuído e registra a decisão separadamente. Prova recusa por SHA divergente e só então efetua o squash autorizado do SHA certo, verificando ator, pai, árvore e diff. O revisor também avalia o SHA do bundle da T03 em clone separado e entrega parecer próprio para a PR #80. | CA-05 e revisão da entrega oficial. Registre parecer, autorização, cabeça da PR e base observada separadamente. |
| 6 · Registrar a homologação | O proprietário avalia a matriz CA-01 a CA-05, a revisão do candidato e os resultados de regressão. A publicação, o squash oficial e o fechamento da Issue #55 seguem decisões próprias do proprietário. Após integração autorizada, ele confirma os templates publicados na branch padrão e reconcilia backlog, DAG, Issue e Project com as evidências. | Vincular o SHA avaliado, as referências sanitizadas e a decisão do proprietário. Qualquer critério sem prova continua pendente. |

### Pontos para decisão do proprietário

- Autorizar o uso da VM, o canal de transferência e o lab, com nome, visibilidade compatível
  com rulesets, fixtures e regras aprovadas. Se a VM já tiver sido usada, registrar a origem
  do snapshot ou clone que fornece a base limpa.
- Se os perfis efetivos do WSL falharem, aprovar ajustes pontuais por perfil ou formalizar a
  VM como ambiente de execução de um ou dos dois papéis. Mudar o ambiente de trabalho aprovado
  exige alinhar Constituição, AGENTS, baseline, ADR-007 e critérios da T03. A VM adicional de
  homologação continua exigida enquanto a decisão vigente se aplicar.
- Confirmar a sequência de conferência dos templates. A branch padrão real entrega os
  templates vigentes, o lab demonstra os blobs candidatos e a conferência da versão
  publicada ocorre depois da integração autorizada.
- Decidir se a autorização oficial também deve vincular o SHA da base observada. O
  `--match-head-commit` verifica a cabeça da PR. Se a main avançar, a conferência da base
  permite ao proprietário decidir se o diff precisa de nova avaliação.
