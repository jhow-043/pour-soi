# Pour-soi | Baseline documental de engenharia v1.0

**Consolidação original:** 09/12/2026, após aprovação dos tratamentos RT-01 a RT-18.
**Reconciliação documental:** 11/12/2026, na M00-T02.
**Atualização de governança:** decisão final do proprietário na M00-T03.
**Escopo:** v1.0 do produto. **Autoridade:** proprietário.
A baseline técnica `foundation-v1.0.0` depende da homologação do M00.

## 1. Fontes e precedência

As oito cópias técnicas abaixo preservam a identificação das versões oficiais. Os originais
Word e ativos de design ficam no arquivo privado. A presente baseline explicita as decisões
supervenientes, sem reescrever os documentos históricos. ACV-003 v1.1 é a referência
normativa de requisitos; ACV-004 complementa a expressão visual; ACV-005 define arquitetura;
ACV-006 planejamento; ACV-007 qualidade; ACV-008 operação. A
[Constituição](../../CONSTITUTION.md) estabelece a hierarquia operacional e os
[ADRs](../adr/README.md) formalizam as decisões de arquitetura com referência a estas fontes.
Se houver conflito não tratado, bloquear a tarefa e solicitar decisão; não resolver
automaticamente pela data de um arquivo.

- [ACV-001_Visao_e_Iniciacao_v0.2](ACV-001_Visao_e_Iniciacao_v0.2.md)
- [ACV-002_Descoberta_e_Definicao_do_Produto_v1.0](ACV-002_Descoberta_e_Definicao_do_Produto_v1.0.md)
- [ACV-003_Especificacao_de_Requisitos_de_Software_v1.1](ACV-003_Especificacao_de_Requisitos_de_Software_v1.1.md)
- [ACV-004_Identidade_Visual_e_UX_UI_v1.0](ACV-004_Identidade_Visual_e_UX_UI_v1.0.md)
- [ACV-005_Arquitetura_de_Software_v1.0](ACV-005_Arquitetura_de_Software_v1.0.md)
- [ACV-006_Planejamento_do_Desenvolvimento_v1.0](ACV-006_Planejamento_do_Desenvolvimento_v1.0.md)
- [ACV-007_Qualidade_e_Homologacao_v1.0](ACV-007_Qualidade_e_Homologacao_v1.0.md)
- [ACV-008_Implantacao_e_Operacao_v1.0](ACV-008_Implantacao_e_Operacao_v1.0.md)

## 2. Consolidações aprovadas

| ID | Regra vigente | Estado / ação |
|---|---|---|
| RT-01 | GitHub público; dados, administração, credenciais e originais privados. | Estrutura inicial e templates básicos integrados na [PR #3](https://github.com/jhow-043/pour-soi/pull/3); T01 concluída. |
| RT-02 | A ordem inicial do acervo é A–Z, lista e paginação 25 (50/100 opcionais); a ordem histórica da descoberta não prevalece. | Aplicar ACV-003/004. |
| RT-03 | Monitoramento externo e canal de alerta validado antes da publicação. Telegram permanece futuro; nenhuma stack dedicada inicial. | Preparar interfaces M00; validação externa M08. |
| RT-04 | Scheduler para tarefas internas, systemd timers para backup/host; um executor por rotina. Solicitações administrativas autorizadas sem Docker Socket. | Contrato e teste M00 antes de Ready. |
| RT-05 | Ferramentas adicionais ACV-007 integram M00; mutação seletiva e testes significativos. Nenhum limiar de mutation score inventado. | Backlog consolidado. |
| RT-06 | Protótipo v0.2 aprovado conceitualmente pelo proprietário, com ressalva de contraste das etiquetas no tema escuro. | Corrigir e testar na implementação; WCAG não homologada. |
| RT-07 | Computador local primeiro; VPS Linux preferencial depois, Debian Stable preferencial, sem contratação antecipada. | Dimensionamento conforme medições M07/M08. |
| RT-08 | Revisar documentação técnica pública, retirar informações pessoais desnecessárias e evidências sensíveis; originais/ativos ficam privados. | Cópias textuais integradas na [PR #1](https://github.com/jhow-043/pour-soi/pull/1); revisar novas publicações. Licença aberta depende de decisão específica. |
| RT-09 | Revisão independente do agente e autorização humana de integração são controles distintos; não exigir autoaprovação formal impossível. PR não confiável sem segredos/runner pessoal. | M00-T03/T18/T20: verificar permissões, configurar e demonstrar controles efetivos. |
| RT-10 | Recuperação do proprietário mediante comando local de emergência separado da CLI normal, restrito ao operador do host, auditável e com revogação de sessões. | ADR/contrato antes de M01; sem reset público ou elevação por token. |
| RT-11 | Nunca reutilizar ID público, inclusive após restore antigo. Registro durável de emissão/reserva fora do ponto restaurável do banco; bloquear novas emissões sem limite seguro comprovado. | ADR e ensaios antes de M02; detalhar perda conjunta e reconciliação. |
| RT-12 | Backup consistente entre banco e mídias com coordenação de escritas/retenção e manifesto de snapshot; verificar falha parcial e concorrência. | M00-T22/T20, antes de dados reais; cópia no mesmo disco não cumpre 3-2-1. |
| RT-13 | Ocultar/excluir revoga acesso via API, pesquisa, caches e URLs de mídia controladas, preservando mídias compartilhadas ainda publicadas. | Contrato e falhas de invalidação antes de M02; cópias de terceiros fora do controle. |
| RT-14 | Validar precisão da nota antes do NUMERIC(3,1), em todas as interfaces; distinguir autosave e versão explícita, detectar conflitos. | Especificação e testes antes de M02. |
| RT-15 | Definir esquema versionado de exportação, importação, IDs, atomicidade e erros; exportação aberta não é backup completo. | Planejar M00/M06, contrato antes de implementar. |
| RT-16 | Provedores externos são candidatos, não seleção final; validar termos, custos, quotas, direitos e procedência. Restringir importação por URL contra endereços internos. | M00/M06; aprovação e testes antes da integração. |
| RT-17 | Chrome, Firefox, Edge e Safari no plano; WebKit não substitui teste de Safari real. | M00 matriz; validação efetiva antes da release. |
| RT-18 | Fixar versões compatíveis de ferramentas, runtimes e ECC; validar hooks, CI, Ansible, agentes. | Toolchain e base Ansible homologadas no ambiente de ensaio da T04. ECC, hooks e CI seguem nas tarefas responsáveis. |

Os tratamentos acima foram aprovados na conversa de 09/12/2026. O parecer original
[REVIEW-RT-v0.1.md](REVIEW-RT-v0.1.md) preserva referências, justificativas e o estado de sua data.
Os ADRs iniciais registram decisões de origem e indicam onde os detalhes em aberto serão
definidos e validados.

### Governança GitHub aprovada no encerramento da M00-T03

A RT-09 opera com uma única conta pessoal GitHub. O proprietário publica e integra
em sua sessão autenticada no WSL e registra separadamente o parecer, com autoria
técnica e SHA, e a autorização para o mesmo candidato. Implementador e revisor usam
sessões e clones independentes. As proteções da main permanecem obrigatórias.

Na preparação local prevista na RT-07, o WSL atende ao desenvolvimento e a VM
Debian atende aos testes e à homologação. A reprodução da VM está documentada no
[procedimento da T03](M00-T03-VM.md). VS Code, ECC e acesso público continuam
disponíveis. O isolamento absoluto do IDE fica fora dos requisitos de encerramento
da T03, conforme a [decisão e as evidências registradas](../../specs/m00-t03.md).
Mudanças de configuração do host exigem autorização específica.

| Fontes históricas | Aplicação da decisão |
|---|---|
| ACV-003 RNF-022 e RNF-023 | Governança de agentes verificável e ECC no desenvolvimento, sem mudança em runtime. |
| ACV-005 Q49–Q53 | Isolamento das sessões, custódia da conta e PR por squash. Gates de CI/CD seguem os critérios vigentes. |
| ACV-006 Q03–Q07, Q17–Q18, Q23–Q25 e Anexo D | Handoff local, clones separados, publicação do parecer pelo proprietário e registro distinto da autorização. |
| ACV-007 Q17–Q18 e ACV-008 | Homologação por evidências, reprodução em Debian limpo e ensaio de permissões em repositório descartável. Produção segue o plano operacional vigente. |

O [ADR-007](../adr/007-entrega-e-implantacao.md) detalha o efeito sobre entrega e
implantação. O ADR-003 continua regendo a identidade dentro da aplicação. As cópias
dos ACVs e o parecer RT original registram suas decisões históricas.

## 3. Regras invariantes para a execução

- Produto pessoal, cultural, não comercial, somente proprietário escreve análises pessoais, avalia e autoriza publicação; visitante anônimo consulta. Integrações operam apenas nos escopos autorizados; sem IA obrigatória em runtime.
- Monólito modular: Python/FastAPI, PostgreSQL, SQLAlchemy/Alembic, Next.js/TypeScript, Docker Compose, Nginx; fila PostgreSQL e worker/scheduler. Portas explícitas e domínio independente; evitar abstrações sem valor.
- SDD, fatias verticais, TDD/BDD quando aplicável, Harness/Context Engineering e avaliação por evidências. WIP inicial: duas implementações independentes, uma revisão; migrations concorrentes proibidas. Clones separados entre implementação e revisão, com ambientes isolados.
- Definition of Ready antes de execução; Definition of Done e Quality Gates antes de merge. Cobertura de núcleo ≥80% com testes reais; 100% dos requisitos obrigatórios validados na release; zero S1/S2 e vulnerabilidades críticas conhecidas; não reduzir controles para aprovar mudanças. Nenhuma validação não executada conta como aprovada.
- Código, comentários e commits em inglês; interface e documentação em português. Revisão independente e autorização humana. Proteger `main`; CI/CD sem segredos para PRs não confiáveis; publicação de artefato homologado por digest, com autorização do proprietário.
- Preservar identidade artística, WCAG 2.2 AA e controles aplicáveis ASVS nível 2; direitos e procedência de mídias. Sem ativos culturais substitutos gerados. Alterações estruturais e direção artística dependem de autorização.
- Backups 3-2-1 como objetivo operacional, pg_dump/Restic, retenção 7 dias/4 semanas/12 meses, RPO 24 h e RTO 4 h a comprovar. Nenhuma operação destrutiva ou contratação sem aprovação.

## 4. Roadmap e entrada no M00

M00 fundação de engenharia; M01 núcleo administrativo; M02 primeira fatia de álbuns; M03 jogos/animes; M04 experiência pública; M05 gestão avançada; M06 integrações/portabilidade; M07 homologação integral; M08 release pública. Consultar ACV-006 Anexo B para épicos, features e alocação dos RF.

O [backlog consolidado](M00-BACKLOG.md) e o [grafo JSON](M00-DAG.json) preservam os 27 IDs e
os complementos ACV-007/008. Esta reconciliação parte do histórico Git e das PRs localizadas.
A configuração de Issues e Projects pertence à T03. Cada tarefa exige DoR e evidências próprias.

O acompanhamento operacional usa o Project privado Pour-soi nº 3 e os
[milestones do repositório](https://github.com/jhow-043/pour-soi/milestones).
A [especificação da T03](../../specs/m00-t03.md) registra a verificação do inventário,
das proteções e dos templates.

| Marco | Estado e evidência |
|---|---|
| Cópias técnicas | Oito ACVs, baseline, parecer transversal, backlog e DAG integrados na [PR #1](https://github.com/jhow-043/pour-soi/pull/1). |
| Governança | Constituição e [AGENTS.md](../../AGENTS.md) integrados na [PR #2](https://github.com/jhow-043/pour-soi/pull/2). |
| M00-T01 | Concluída. Estrutura do monorepo, ignore, modelos básicos e [especificação](../../specs/m00-t01.md) integrados na [PR #3](https://github.com/jhow-043/pour-soi/pull/3), com a [revisão independente dos quatro critérios](https://github.com/jhow-043/pour-soi/pull/3#pullrequestreview-6302648996). |
| M00-T02 | Concluída. [Especificação](../../specs/m00-t02.md), [parecer independente final](https://github.com/jhow-043/pour-soi/pull/4#issuecomment-7634101153) e [integração pelo proprietário na PR #4](https://github.com/jhow-043/pour-soi/pull/4). |
| M00-T03 | Concluída com a integração da [PR #80](https://github.com/jhow-043/pour-soi/pull/80). [Decisão de encerramento e evidências](../../specs/m00-t03.md#decisão-de-encerramento). |
| M00-T04 | Concluída. [Registro de homologação](../../specs/m00-t04.md#registro-de-homologação) e [integração na PR #81](https://github.com/jhow-043/pour-soi/pull/81). |

A consulta às PRs #1 e #2 confirmou a integração. O histórico consultado dessas PRs
não contém registros de revisão independente ou de aprovação separada da integração.

A T03 consolidou as [evidências de 21/12/2026](../../specs/m00-t03.md#evidências-de-homologação-em-21122026)
da VM Debian e do laboratório público. O proprietário aceitou o alcance desses
ensaios para a homologação. O parecer do papel Linux documenta a integração no
laboratório. A revisão oficial e a autorização do proprietário identificam o SHA
da entrega na PR #80.

## 5. Fronteiras e pendências

Não publicar originais Word, protótipo, imagens, credenciais, backups, topologia real, relatórios sensíveis ou dados culturais privados sem revisão e autorização adequadas. Esta versão é textual; a referência artística original deve permanecer disponível ao proprietário e aos agentes autorizados. Antes da publicação, revisar as cópias e direitos de ativos. Não há promessa de anonimato: o repositório público tem autoria e histórico visíveis.

As versões da toolchain inicial constam no [guia de desenvolvimento](DEVELOPMENT.md).
O versionamento das futuras dependências da aplicação, os contratos de API e demais
contratos em aberto nos ADRs, a infraestrutura definitiva,
o domínio, os custos, o destino externo de backup e os alertas externos seguem pendentes. Os
[modelos de qualidade](../quality/templates/README.md) e os
[modelos operacionais](../operations/templates/README.md) aguardam evidências de execução
das tarefas responsáveis. A entrada no M01 depende da homologação do M00 e da tag técnica
`foundation-v1.0.0`, ainda pendente.
