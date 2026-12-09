# Pour-soi | Revisão transversal da engenharia

Versão 0.1 • 08/12/2026 • Parecer histórico; tratamento aprovado posteriormente em 09/12/2026. Ver BASELINE.md.

## 1. Escopo e método

Revisão dos arquivos disponíveis nesta conversa, sem consultar ou modificar as cópias do Drive: ACV-001 v0.2, ACV-002 v1.0, ACV-003 v1.1, ACV-004 v1.0 e ACV-005 a ACV-008 v1.0. Foram extraídos textos e tabelas dos oito DOCX e consultados os Markdown disponíveis dos ACV-005 a 008. A revisão é de conteúdo e planejamento; não é auditoria de segurança do código, certificação, revisão visual integral ou homologação da aplicação. Os originais ficam preservados.

Verificação programática: 44 RF, 69 RN, 35 RNF, 44 UC, 44 CA-RF e 35 CA-RNF, sem duplicações ou lacunas nas respectivas séries. Os 44 RF aparecem na alocação dos milestones M01 a M06 do Anexo B do ACV-006. Isso verifica presença de IDs, não suficiência semântica de cada feature. As 27 tarefas possuem 58 arestas originais e 63 após os complementos de qualidade e operação; não há ciclos nem referências inexistentes.

## 2. Consolidações de decisões já aprovadas

| ID | Referência | Consolidação |
|---|---|---|
| RT-01 | ACV-005 Q51; ACV-006 Anexo A T01 e pendências | Repositório público por decisão posterior do proprietário. Administração e dados continuam privados. Primeiro commit README realizado; T01 ainda não concluída. |
| RT-02 | ACV-002 05.4; ACV-003 1.4, RN-043; ACV-004 06.3 | Ordem inicial A–Z; a ordem por conclusão da descoberta é histórica. |
| RT-03 | ACV-003 1.2 e RNF-016; ACV-005 Q54; ACV-008 Q11/Q15 | Monitoramento externo e canal de alerta validado na publicação; Telegram continua futuro. Não ampliar para uma stack dedicada. |
| RT-04 | ACV-005 Q55; ACV-008 Q12 | Scheduler para rotinas internas; systemd timers para backup e tarefas do host. Um único executor por rotina. Solicitações pelo painel/CLI precisam de integração autorizada, sem socket Docker na aplicação. |
| RT-05 | ACV-005 Q59; ACV-006 Anexo A; ACV-007 Q04 e Q09 | Mutação seletiva e ferramentas adicionais da qualidade fazem parte do M00; sem inventar limiar de mutação ou testes artificiais. |
| RT-06 | ACV-003 7.7 e seção 08; ACV-004 controle de versão; ACV-005 Q23 | Registrar aprovação conceitual e do protótipo v0.2 relatada na conversa, com ressalva de contraste. Não declarar WCAG homologada. Atualizar estado documental sem apagar histórico. |
| RT-07 | ACV-005 Q50; ACV-008 Q01–03 | Uso local primeiro; VPS preferencial posterior; Debian Stable preferencial; contratação e dimensionamento definitivo dependem de medições. |

## 3. Questões que exigem decisão ou refinamento

| ID | Prioridade e referência | Problema e recomendação |
|---|---|---|
| RT-08 | P0 antes da publicação documental; ACV-005 Q51, ACV-006 T01/T02, ACV-007 Q18 | Originais contêm identificação do proprietário; um repositório público torna arquivos, histórico e parte das evidências acessíveis. Propor documentação técnica pública revisada e originais no Drive privado; retirar dados pessoais desnecessários, topologia real, credenciais, conteúdo cultural privado e evidências sensíveis. Não publicar protótipo/ativos sem verificar direitos. Sem licença de código aberto até decisão específica. |
| RT-09 | P0 M00; ACV-005 Q51–53, ACV-006 T03/T18/T20 | Separar revisão independente do agente e aprovação humana efetiva em projeto solo. Verificar identidade autora e permissões do GitHub; proteger main sem exigir autoaprovação formal impossível. Workflows de PR não confiável sem segredos nem execução em runner pessoal; aprovação de produção separada. Não declarar gate ativo antes de teste. |
| RT-10 | P0 antes de M01; ACV-003 RF-033/UC-035, ACV-005 Q38/Q40/Q41 | CLI normal usa API, mas recuperação do único proprietário precisa funcionar sem sessão válida. Propor comando local de emergência separado, restrito ao operador do host, com auditoria, revogação de sessões e sem reset público ou token de integração com poderes de proprietário. Formalizar contrato antes da implementação. |
| RT-11 | P0 antes de M02; ACV-003 RN-017/RF-009, ACV-005 Q28/Q32/Q55 | Restore de snapshot antigo pode reduzir a sequência e esquecer IDs publicados depois do backup. Propor registro durável de IDs emitidos/reservados fora do ponto restaurável do banco, com reconciliação antes de reabrir publicação. Se não houver prova do limite seguro, bloquear novas emissões até reconciliação; nunca reutilizar. Definir garantia e cenário de perda conjunta no ADR. Não afirmar que sequência PostgreSQL ou tabela de tombstones isoladamente resolve. |
| RT-12 | P0 antes de backup com dados reais; ACV-005 Q55, ACV-007 Q16, ACV-008 Q07/Q12 | Dump do banco e cópia de mídia em momentos distintos podem divergir. Propor coordenação de escrita/retencão de arquivos e manifesto de snapshot para recuperação consistente. Testar publicação/remoção concorrente, restore e falha parcial. Um backup no mesmo disco não cumpre 3-2-1. |
| RT-13 | P0 antes de M02; ACV-003 RN-016/RN-038/RN-069, ACV-005 Q21/Q46 | Cache estático e URLs diretas de mídia precisam respeitar ocultação/exclusão. Especificar política de revogação, comportamento em falha de invalidação e teste de mídia compartilhada. Não prometer revogação de cópias externas. |
| RT-14 | P0 antes de M02; ACV-003 RF-001/011 e ACV-005 Q27 | NUMERIC(3,1) pode arredondar valores na entrada: validar precisão antes da persistência e testar todas as interfaces. Definir versão explícita versus autosave e conflitos. |
| RT-15 | P1 M00/M06; ACV-003 RF-019/020/034, ACV-005 Q38 | Definir esquema e versionamento do pacote de exportação, política de importação e IDs, atomicidade por item/lote, erros e autorização. Distinguir exportação aberta de backup completo. |
| RT-16 | P1 M00/M06; ACV-003 RF-014/037–040 e 7.6, ACV-005 Q37/Q45 | Provedores candidatos não estão aprovados definitivamente. Validar direitos, termos, quotas, licença de ativos, retenção e origem; testar importação por URL contra acesso a endereços internos. |
| RT-17 | P1 M00; ACV-003 RNF-030, ACV-007 Q13 e Anexo B | Manter Chrome, Firefox, Edge e Safari no plano. WebKit automatizado é complemento, não evidência de Safari real. Registrar validações não executadas e obter acesso ao navegador antes da release. |
| RT-18 | P1 M00; ACV-005 Q13/Q59; ACV-006 T04/T24; ACV-007/008 anexos | Fixar versões compatíveis de runtimes, ferramentas e ECC; configurar e testar hooks, CI, Ansible e agentes. Não presumir que ferramentas ou controles já estão instalados. |

## 4. Grafo consolidado do M00

Arestas adicionais (tarefa depende de pré-requisito): T16 → T09; T21 → T09/T14; T17 → T21; T20 → T21. Fonte: ACV-007 Anexo B e ACV-008 Anexo A. Os 27 IDs são preservados; tarefas amplas poderão ser subdivididas após refinamento DoR. A ordem abaixo é uma ordenação topológica possível, não uma agenda ou autorização para ultrapassar o WIP de duas implementações e uma revisão.

`T01, T02, T04, T03, T05, T08, T06, T12, T07, T22, T09, T10, T11, T13, T14, T16, T15, T21, T17, T18, T24, T25, T19, T23, T26, T20, T27`.

## 5. Próximos passos

1. Aprovar propostas de tratamento, em especial RT-08 a RT-12; não converter questões abertas em requisitos definitivos por conta própria.
2. Preparar baseline documental pública revisada, Constituição, AGENTS.md e ADRs iniciais; preservar versões oficiais privadas e manter registro de decisões supervenientes. Não reproduzir dados pessoais ou ativos sem necessidade.
3. Consolidar M00 em backlog versionado com DoR, complementos dos anexos, templates e dependências; configurar GitHub, proteção e controles verificáveis.
4. Executar e homologar M00 antes de iniciar M01. Domínio, custos, VPS, destino remoto real e validações de infraestrutura definitiva permanecem pendentes para M08.

## 6. Estado da revisão

Parecer elaborado e verificações estruturais realizadas. Nenhum ACV original foi alterado; nenhum arquivo ou Issue foi publicado no GitHub durante esta revisão. Não foram executados testes do software, infraestrutura ou controles de segurança. O parecer não substitui a revisão de cada requisito/contrato na implementação, nem aprova automaticamente as propostas de alteração. 
