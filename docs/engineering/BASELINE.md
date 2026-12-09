# Pour-soi | Baseline documental de engenharia v1.0

**Data:** 09/12/2026. **Estado:** consolidação documental após aprovação do tratamento RT-01 a RT-18. Não confundir com a baseline técnica `foundation-v1.0.0`, que só será emitida após homologação do M00. **Escopo:** v1.0 do produto. **Autoridade:** proprietário.

## 1. Fontes e precedência

As oito cópias técnicas abaixo preservam a identificação das versões oficiais. Os originais Word e ativos de design ficam no arquivo privado. A presente baseline explicita as decisões supervenientes, sem reescrever os documentos históricos. ACV-003 v1.1 é a referência normativa de requisitos; ACV-004 complementa a expressão visual; ACV-005 define arquitetura; ACV-006 planejamento; ACV-007 qualidade; ACV-008 operação. A constituição e os ADRs futuros devem respeitar este conjunto. Se houver conflito não tratado, bloquear a tarefa e solicitar decisão; não resolver automaticamente pela data de um arquivo.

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
| RT-01 | GitHub público; dados, administração, credenciais e originais privados. | Repositório e commit inicial já registrados na conversa; T01 não encerrada. |
| RT-02 | A ordem inicial do acervo é A–Z, lista e paginação 25 (50/100 opcionais); a ordem histórica da descoberta não prevalece. | Aplicar ACV-003/004. |
| RT-03 | Monitoramento externo e canal de alerta validado antes da publicação. Telegram permanece futuro; nenhuma stack dedicada inicial. | Preparar interfaces M00; validação externa M08. |
| RT-04 | Scheduler para tarefas internas, systemd timers para backup/host; um executor por rotina. Solicitações administrativas autorizadas sem Docker Socket. | Contrato e teste M00 antes de Ready. |
| RT-05 | Ferramentas adicionais ACV-007 integram M00; mutação seletiva e testes significativos. Nenhum limiar de mutation score inventado. | Backlog consolidado. |
| RT-06 | Protótipo v0.2 aprovado conceitualmente pelo proprietário, com ressalva de contraste das etiquetas no tema escuro. | Corrigir e testar na implementação; WCAG não homologada. |
| RT-07 | Computador local primeiro; VPS Linux preferencial depois, Debian Stable preferencial, sem contratação antecipada. | Dimensionamento conforme medições M07/M08. |
| RT-08 | Revisar documentação técnica pública, retirar informações pessoais desnecessárias e evidências sensíveis; originais/ativos ficam privados. | Cópias textuais preparadas; revisão humana antes de publicar. Sem licença aberta até decisão específica. |
| RT-09 | Revisão independente do agente e autorização humana de integração são controles distintos; não exigir autoaprovação formal impossível. PR não confiável sem segredos/runner pessoal. | M00-T03/T18/T20: verificar permissões, configurar e demonstrar controles efetivos. |
| RT-10 | Recuperação do proprietário mediante comando local de emergência separado da CLI normal, restrito ao operador do host, auditável e com revogação de sessões. | ADR/contrato antes de M01; sem reset público ou elevação por token. |
| RT-11 | Nunca reutilizar ID público, inclusive após restore antigo. Registro durável de emissão/reserva fora do ponto restaurável do banco; bloquear novas emissões sem limite seguro comprovado. | ADR e ensaios antes de M02; detalhar perda conjunta e reconciliação. |
| RT-12 | Backup consistente entre banco e mídias com coordenação de escritas/retenção e manifesto de snapshot; verificar falha parcial e concorrência. | M00-T22/T20, antes de dados reais; cópia no mesmo disco não cumpre 3-2-1. |
| RT-13 | Ocultar/excluir revoga acesso via API, pesquisa, caches e URLs de mídia controladas, preservando mídias compartilhadas ainda publicadas. | Contrato e falhas de invalidação antes de M02; cópias de terceiros fora do controle. |
| RT-14 | Validar precisão da nota antes do NUMERIC(3,1), em todas as interfaces; distinguir autosave e versão explícita, detectar conflitos. | Especificação e testes antes de M02. |
| RT-15 | Definir esquema versionado de exportação, importação, IDs, atomicidade e erros; exportação aberta não é backup completo. | Planejar M00/M06, contrato antes de implementar. |
| RT-16 | Provedores externos são candidatos, não seleção final; validar termos, custos, quotas, direitos e procedência. Restringir importação por URL contra endereços internos. | M00/M06; aprovação e testes antes da integração. |
| RT-17 | Chrome, Firefox, Edge e Safari no plano; WebKit não substitui teste de Safari real. | M00 matriz; validação efetiva antes da release. |
| RT-18 | Fixar versões compatíveis de ferramentas, runtimes e ECC; validar hooks, CI, Ansible, agentes. | M00-T04/T24 e tarefas correlatas; nada é considerado instalado. |

Os tratamentos acima foram aprovados na conversa de 09/12/2026. Os detalhes dos contratos, ADRs, versões, condições de falha e testes ainda precisam ser definidos e validados antes da tarefa dependente. O parecer original [REVIEW-RT-v0.1.md](REVIEW-RT-v0.1.md) contém referências e justificativas.

## 3. Regras invariantes para a execução

- Produto pessoal, cultural, não comercial, somente proprietário escreve análises pessoais, avalia e autoriza publicação; visitante anônimo consulta. Integrações operam apenas nos escopos autorizados; sem IA obrigatória em runtime.
- Monólito modular: Python/FastAPI, PostgreSQL, SQLAlchemy/Alembic, Next.js/TypeScript, Docker Compose, Nginx; fila PostgreSQL e worker/scheduler. Portas explícitas e domínio independente; evitar abstrações sem valor.
- SDD, fatias verticais, TDD/BDD quando aplicável, Harness/Context Engineering e avaliação por evidências. WIP inicial: duas implementações independentes, uma revisão; migrations concorrentes proibidas. Git worktree por implementação e ambientes isolados.
- Definition of Ready antes de execução; Definition of Done e Quality Gates antes de merge. Cobertura de núcleo ≥80% com testes reais; 100% dos requisitos obrigatórios validados na release; zero S1/S2 e vulnerabilidades críticas conhecidas; não reduzir controles para aprovar mudanças. Nenhuma validação não executada conta como aprovada.
- Código, comentários e commits em inglês; interface e documentação em português. Revisão independente e autorização humana. Proteger `main`; CI/CD sem segredos para PRs não confiáveis; publicação de artefato homologado por digest, com autorização do proprietário.
- Preservar identidade artística, WCAG 2.2 AA e controles aplicáveis ASVS nível 2; direitos e procedência de mídias. Sem ativos culturais substitutos gerados. Alterações estruturais e direção artística dependem de autorização.
- Backups 3-2-1 como objetivo operacional, pg_dump/Restic, retenção 7 dias/4 semanas/12 meses, RPO 24 h e RTO 4 h a comprovar. Nenhuma operação destrutiva ou contratação sem aprovação.

## 4. Roadmap e entrada no M00

M00 fundação de engenharia; M01 núcleo administrativo; M02 primeira fatia de álbuns; M03 jogos/animes; M04 experiência pública; M05 gestão avançada; M06 integrações/portabilidade; M07 homologação integral; M08 release pública. Consultar ACV-006 Anexo B para épicos, features e alocação dos RF.

O [backlog consolidado](M00-BACKLOG.md) preserva os 27 IDs e incorpora os complementos ACV-007/008. O [grafo JSON](M00-DAG.json) é uma representação planejada, ainda não sincronizada com GitHub Issues. Cada tarefa precisa de refinamento DoR e evidências. M00-T01: repositório criado e README inicial, ainda faltam estrutura e controles. M00-T02: documentação preparada, falta versionamento e constituição/AGENTS/ADRs. Demais tarefas não executadas nesta atividade.

## 5. Fronteiras e pendências

Não publicar originais Word, protótipo, imagens, credenciais, backups, topologia real, relatórios sensíveis ou dados culturais privados sem revisão e autorização adequadas. Esta versão é textual; a referência artística original deve permanecer disponível ao proprietário e aos agentes autorizados. Antes da publicação, revisar as cópias e direitos de ativos. Não há promessa de anonimato: o repositório público tem autoria e histórico visíveis.

As versões exatas de dependências, configuração GitHub, ADRs e contratos de API, infraestrutura definitiva, domínio, custos, destino remoto real, alertas externos e resultados de homologação continuam pendentes. Os arquivos são planejamento; nenhuma implementação ou teste da aplicação foi realizado. A tag técnica `foundation-v1.0.0` não foi criada.

Próxima ação: revisar este pacote, importar as cópias técnicas ao repositório por branch/PR, preparar CONSTITUTION.md e AGENTS.md, ADRs, templates e backlog operacional. Não executar M01 antes de M00 homologado.
