> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

# ACV-006 | Planejamento do Desenvolvimento

POUR-SOI · ENGENHARIA DE SOFTWARE

**Versão:** 1.0 | 08/12/2026

**Proprietário:** Proprietário

**Estado:** 25 decisões de planejamento aprovadas; execução ainda não iniciada.

**Diretório lógico:** `05_Desenvolvimento/`

## Finalidade
Transformar os requisitos e a arquitetura aprovados em entregas incrementais, verificáveis e executáveis por agentes, preservando a direção artística e a autoridade do proprietário. O M00 prepara e homologa toda a fundação de engenharia; as funcionalidades são construídas por fatias verticais nos milestones seguintes.

## Base documental
| Referência | Versão / função |
|---|---|
| ACV-001 | v0.2 · Visão e iniciação |
| ACV-002 | v1.0 · Descoberta e definição do produto |
| ACV-003 | v1.1 · ERS/SRS, requisitos e critérios de aceitação |
| ACV-004 | v1.0 · Identidade visual e UX/UI |
| ACV-005 | v1.0 · Arquitetura de software e engenharia |

## Organização deste documento
| Seção | Conteúdo |
|---|---|
| 01–02 | Estratégia e fundação de engenharia |
| 03–04 | Roadmap, épicos e backlog |
| 05–06 | Dependências, prioridade e orquestração |
| 07–08 | Riscos, dívida, entregas e mudanças |
| Anexos A–D | Backlog M00, rastreabilidade e templates |

Os identificadores Q01–Q25 correspondem às decisões aprovadas em entrevista. IDs de épicos, features e tarefas dos anexos são uma proposta operacional derivada dessas decisões; deverão ser revisados antes da criação das Issues. Este documento não substitui a ERS nem altera o escopo aprovado. Não há resultados de testes ou de implantação a declarar.

## 01 | Estratégia de desenvolvimento
### 1.1 / Q01 | Modelo de implementação
Agentic Software Engineering combina SDD (especificações), Vertical Slice Development (entregas completas), Harness Engineering (ambiente verificável), Context Engineering (contexto relevante), TDD (comportamento demonstrado) e Evaluation-Driven Development (avaliação dos agentes). BDD complementa cenários de negócio relevantes. ECC será adaptado seletivamente. Não há dependência de IA em runtime. A estratégia é adequada ao projeto, não uma afirmação de superioridade universal.

Após fundação completa, construir incrementos integrados, sem organizar o desenvolvimento por camadas isoladas nem impor sprints de duração artificial. Validar cedo a primeira fatia de álbuns e ajustar a engenharia com base nos resultados.
### 1.2 / Q02 | Granularidade
Milestone → Epic → Feature → Task → Subtask (opcional). Cada tarefa tem objetivo, contexto, dependências, escopo, aceitação e evidências. Classificar complexidade e risco, não atribuir horas ou Story Points artificiais. Medições reais poderão orientar estimativas posteriores.
### 1.3 / Q03 | Gestão do backlog
GitHub Projects apresenta o fluxo; Issues registram épicos, features e tarefas; Milestones agrupam entregas; Pull Requests registram alterações e revisões. `specs/`, `plan.md` e `tasks.md` versionados são fonte oficial do planejamento técnico. Issues referenciam os arquivos em vez de duplicá-los. Estado operacional fica no GitHub.
| Estado | Condição |
|---|---|
| Backlog | Demanda ainda não pronta |
| Ready | DoR satisfeita e dependências concluídas |
| In Progress | Implementação atribuída e isolada |
| Review | Revisão independente |
| Validation | CI, evidências e aprovação humana |
| Done | DoD satisfeita e integração aprovada |
| Blocked | Impedimento registrado; retornar ao estado adequado após resolução |
### 1.4 / Q04 | WIP e paralelismo
Limite inicial: duas implementações, uma revisão simultânea, uma tarefa por agente e um milestone ativo. Uma worktree e ambiente isolado por implementação. Evitar concorrência no mesmo módulo; serializar migrations. Ajustar os limites somente com evidências de qualidade, custo, conflitos e retrabalho, sem enfraquecer os controles.

## 02 | Fundação do projeto
### 2.1 / Q05 | Fundação técnica completa
O M00 configura e integra ferramentas, governança, agentes, segurança, desenvolvimento, testes, CI/CD, observabilidade, backup, manutenção e gestão antes das funcionalidades. Preparar contratos, scaffolds e infraestrutura necessários, sem implementar antecipadamente todas as tabelas, módulos ou regras de negócio. Configurações de produção dependentes de domínio, servidor e credenciais serão preparadas, mas não declaradas homologadas sem esses recursos.
### 2.2 / Q06 | Ambiente reproduzível
Linux, Docker Compose, Makefile e lockfiles versionados. Instalação a partir de clone limpo, diagnóstico de pré-requisitos e ambientes isolados por worktree: nome de projeto Compose, volumes, banco, portas e dados próprios. Proibir credenciais de produção e alterações globais não autorizadas. Fixar versões suportadas e registrar pré-requisitos.
| Comando | Responsabilidade |
|---|---|
| `make setup` / `make doctor` | Preparar e diagnosticar ambiente |
| `make dev` / `make stop` / `make logs` | Operar serviços locais |
| `make lint` / `make format` / `make typecheck` | Qualidade estática; CI verifica sem reformatar |
| `make test` / `make test-e2e` | Testes unitários, integração e jornadas |
| `make test-mutation` / `make security` | Mutações seletivas e verificações de segurança |
| `make migrate` / `make build` | Migrations explícitas e imagens |
| `make check` | Controles obrigatórios equivalentes ao CI |
### 2.3 / Q07 | Homologação da fundação
Comprovar clone limpo, comunicação entre serviços, integração real frontend–API–PostgreSQL, persistência, rollback de migration de teste, falhas controladas no CI, isolamento, detecção de segredos fictícios, vulnerabilidades de teste, mutações, restauração de banco e arquivos, incidentes de saúde, respeito às instruções dos agentes e deploy/recuperação isolados. Remover fixtures temporárias do runtime; preservar testes de controle. Não inventar resultados.

Aprovação humana, relatório de evidências e tag `foundation-v1.0.0` encerram o M00. Itens dependentes de produção ficam explicitamente pendentes e são retomados no M08. Falhas nos controles obrigatórios da fundação bloqueiam o encerramento.

## 03 | Épicos e milestones
### 3.1 / Q08 | Roadmap aprovado
| ID | Entrega | Resultado verificável |
|---|---|---|
| M00 | Fundação de engenharia | Ambiente e controles operacionais homologados |
| M01 | Núcleo administrativo | Login, sessão, autorização, painel e auditoria inicial |
| M02 | Primeira fatia: álbuns | Cadastro, experiência, rascunho e publicação pública reais |
| M03 | Expansão do acervo | Jogos, animes, classificações e relacionamentos |
| M04 | Experiência pública | Portal, manifesto, listagens, busca e expressão artística |
| M05 | Gestão avançada | Revisitas, versões, recuperação, lixeira e gestão em massa |
| M06 | Integrações e portabilidade | Metadados, CLI, APIs, importação e exportação |
| M07 | Homologação integral | Release Candidate validada, sem bloqueadores |
| M08 | Primeira release pública | Infraestrutura real e v1.0.0 autorizada |

Sequência macro: M00 → M01 → M02 → M03 → M04 → M05 → M06 → M07 → M08. O caminho crítico definitivo depende do DAG detalhado. Segurança, testes e acessibilidade são transversais desde o início; M07 consolida a validação, não a inaugura.
### 3.2 / Q09 | Épicos por capacidade
Cada épico define objetivo funcional ou habilitador, escopo, dependências, features, requisitos e critério de conclusão. O anexo B organiza as capacidades e cobre os RF da ERS. A divisão é por entrega integrada, não por frontend/backend/banco; M00 é uma exceção natural de fundação técnica.
### 3.3 / Q10 | Milestone Quality Gate
Verificar escopo, integração, regressão, segurança, qualidade, arquitetura, documentação, demonstração funcional e aprovação humana. Falha obrigatória, requisito incompleto ou bug crítico bloqueiam. Dívida não crítica pode ser adiada com aprovação explícita e registro. Melhorias fora do escopo vão ao backlog futuro. Registrar tag Git, relatório e pendências autorizadas. Não declarar milestone concluído apenas porque todos os tickets foram fechados.

## 04 | Backlog de desenvolvimento
### 4.1 / Q11 | Definition of Ready (DoR)
Uma tarefa está pronta somente se a especificação estiver aprovada, a rastreabilidade estabelecida, as dependências concluídas, o escopo delimitado, os critérios verificáveis, o contexto disponível, os testes esperados definidos e a granularidade adequada. Ambiguidades relevantes bloqueiam; decisões locais compatíveis com a arquitetura são autônomas.
### 4.2 / Q12 | Template obrigatório
Usar o modelo do anexo D em GitHub Issues. Cada tarefa identifica referências a requisitos/ADRs, dependências, módulos permitidos, limites explícitos, evidências, complexidade, risco e especialização. O agente consulta apenas o contexto relevante; não replicar documentos inteiros. Identificadores ilustrativos não significam Issues já abertas.
### 4.3 / Q13 | Rolling Wave Planning
Todos os milestones, épicos e features da versão inicial são planejados antes da implementação. Tarefas técnicas são refinadas antes de cada milestone com base no código real; subtarefas apenas quando necessárias. O anexo A detalha M00, e o anexo B identifica features dos demais milestones. O refinamento não pode suprimir requisitos aprovados.
## 05 | Dependências e prioridades
### 5.1 / Q14 | Prioridade
| Classe | Política |
|---|---|
| P0 | Bloqueante: segurança, integridade, impedimentos |
| P1 | Essencial: requisito obrigatório do milestone |
| P2 | Complementar: melhoria dentro do escopo |
| P3 | Evolutiva: backlog futuro |
Priorizar dependência, criticidade, risco e valor funcional. P2 não permite omitir requisito obrigatório; P3 não amplia a v1.0. Testes isolados podem usar mocks legítimos; integrações finais exigem componentes reais.
### 5.2 / Q15 | DAG
Dependências direcionadas e acíclicas, registradas nos planos e referenciadas em Issues. Validador no M00 deve rejeitar ciclos, IDs inexistentes e liberação indevida. Disponibilidade requer dependências concluídas e DoR; contratos compartilhados devem estar definidos antes do paralelismo. Conflito de escopo implica execução sequencial. Não criar orquestrador próprio complexo.

### 5.3 / Q16 | Complexidade e risco
| Nível | Complexidade | Risco |
|---|---|---|
| 1 | C1: localizada | R1: reversível e local |
| 2 | C2: múltiplos componentes | R2: regressão funcional |
| 3 | C3: integração/contratos | R3: impacto entre módulos |
| 4 | C4: estrutural, decompor | R4: segurança, integridade ou disponibilidade |
C4 exige decomposição; C3 ou R3 requer planejamento e validação reforçados; R4 requer análise especializada independentemente do tamanho. Não rebaixar risco para contornar gates.
## 06 | Orquestração dos agentes
### 6.1 / Q17 | Orquestrador central
Coordena DAG, DoR, especializações, distribuição de contexto, WIP, conflitos, revisão e consolidação de evidências. Utilizar recursos existentes do ECC e das ferramentas de agentes; sem plataforma própria inicialmente. Não altera requisitos, arquitetura, gates ou autoriza produção. Agentes implementadores não aprovam a própria entrega.
| Papel | Responsabilidade principal |
|---|---|
| Owner | Decisões, PRs, homologação e releases |
| Orchestrator / Planner | Coordenação, decomposição e dependências |
| Architect | Fronteiras, contratos e análise de impacto |
| Backend / Frontend / Database Engineer | Implementação especializada |
| UI/UX Engineer | Fidelidade artística e acessibilidade |
| DevOps Engineer | Infraestrutura, pipelines e operação |
| QA / Security / Code Reviewer | Revisão independente e testes efetivos |
| Documentation Engineer | Rastreabilidade, ADRs e documentação |
### 6.2 / Q18 | Contexto e handoff
Contexto permanente: `CONSTITUTION.md`, `AGENTS.md`, ADRs; contexto especializado: instruções de módulos e contratos; contexto de tarefa: spec, plano, aceitação; contexto operacional: Issue, PR, CI e handoff. Registrar estado, arquivos, decisões, testes realmente executados, erros e próximos passos. Aprendizados só se tornam regras após revisão e aprovação. Sem memória vetorial externa inicialmente.
### 6.3 / Q19 | Avaliação contínua
Medir aprovação na primeira revisão, retrabalho, tokens, tempo, intervenções humanas, regressões, violações e custo por entrega quando disponíveis. Usar dados reais de GitHub, CI e ferramentas; marcar indisponível quando não medido. Comparar tarefas de complexidade e risco semelhantes. Versionar mudanças de skills, hooks e instruções, avaliar antes/depois. Não criar plataforma de avaliação própria.

## 07 | Gestão de riscos
### 7.1 / Q20 | Registro de riscos
Registro em `docs/project/RISKS.md`, revisado ao final de cada milestone. Identificar causa, probabilidade, impacto, mitigação, responsável, gatilho e estado. A tabela é inicial; probabilidade não foi mensurada. Riscos críticos não podem ser aceitos unilateralmente por agentes.
| Risco | Impacto inicial | Mitigação / sinal |
|---|---|---|
| RSK-01 Implementação incorreta | Alto | Revisão e testes; regressão detectada |
| RSK-02 Testes artificiais | Alto | Mutações e revisão; assertions ineficazes |
| RSK-03 Perda de contexto | Alto | Handoff e docs; decisão contraditória |
| RSK-04 Desvio arquitetural | Alto | Import Linter, ESLint, ADR; violação |
| RSK-05 Perda de dados | Crítico | 3-2-1 e restore; falha de backup |
| RSK-06 Exposição privada | Crítico | Autorização, segredos, isolamento; vazamento |
| RSK-07 Provedor externo | Médio | Adapters, fallback; limite ou indisponibilidade |
| RSK-08 Obsolescência | Alto | Renovate e revisão; versão sem suporte |
| RSK-09 Custo de agentes | Médio | Contexto seletivo, WIP; custo/retrabalho |
| RSK-10 Escopo crescente | Alto | Controle de mudanças; feature não aprovada |
| RSK-11 Degradação artística | Alto | Regressão visual e aprovação; desvio visual |
| RSK-12 Dependência de IA | Médio | Instruções portáveis; bloqueio por fornecedor |
### 7.2 / Q21 | Dívida técnica
DT1: legibilidade, backlog; DT2: manutenibilidade, correção planejada; DT3: comprometimento arquitetural, correção prioritária; DT4: segurança ou integridade, bloqueio da entrega. Issue `technical-debt` deve registrar impacto, justificativa, módulos, proposta e milestone/prazo de correção. Não refatorar por perfeccionismo nem impor quota artificial. Adiamento não dispensa gates.
### 7.3 / Q22 | Impedimentos e escalonamento
Autocorreção → revisão especializada → replanejamento → intervenção humana. Limite inicial de três tentativas de correção da mesma falha, cada uma com hipótese distinta. Escalonar antes se não houver progresso; interromper imediatamente diante de risco de perda de dados. Preservar evidências e isolar alterações. Comunicar diagnóstico, tentativas, alternativas e decisão necessária.

## 08 | Critérios de entrega
### 8.1 / Q23 | Relatórios
Relatórios proporcionais ao tamanho da entrega. Tarefa: escopo, alterações, testes e evidências, limitações. Milestone: tarefas, requisitos atendidos, gates, demonstração, regressões, cobertura real, vulnerabilidades, pendências autorizadas. Changelog e matriz de rastreabilidade acompanham as entregas. Extrair métricas do CI sempre que possível; distinguir não executado, falhou e aprovado. Nunca inventar cobertura ou resultados.
### 8.2 / Q24 | Homologação humana
Três níveis: tarefa (aprovação do PR pelo proprietário após revisão e CI); milestone (demonstração pessoal e aprovação); release (autorização explícita de produção). Reprovação retorna ao backlog com motivo e evidências. Proprietário decide requisitos, arquitetura, arte, riscos relevantes e releases. A revisão humana é obrigatória; a implementação exata dos controles do GitHub deve respeitar as limitações do plano e de aprovação do próprio autor.
### 8.3 / Q25 | Controle de mudanças
| Alteração | Autoridade |
|---|---|
| Reorganizar subtarefas | Agente responsável, dentro do escopo |
| Redistribuir tarefas | Orquestrador |
| Ajustar dependências | Orquestrador, após validação do DAG |
| Critério de aceitação ou requisito | Proprietário |
| Arquitetura | Proprietário e ADR |
| Escopo ou milestone | Proprietário |
Mudança estrutural: identificar → analisar impacto (requisitos, riscos, dependências, retrabalho) → propor alternativas → obter aprovação → atualizar documentação e backlog → executar. Não modificar decisões silenciosamente.
## Controles transversais herdados do ACV-005
DoD obrigatória, revisão independente, código e logs em inglês, UI e documentação em português, tipagem rigorosa, cobertura mínima de 80% do núcleo de negócio, testes significativos e Mutation Testing seletivo. Lint, tipagem, arquitetura, testes, contratos, segurança e build devem passar. Não reduzir gates, modificar testes para esconder defeitos ou declarar validações não executadas. Manter acessibilidade WCAG 2.2 AA e independência de IA no runtime.

O ACV-007 detalhará a estratégia de qualidade e homologação; o ACV-008 detalhará implantação e operação. Este planejamento não representa execução ou homologação realizada.

## Anexo A | Backlog operacional do M00
**Proposta de decomposição:** 7 features e 27 tarefas. IDs locais `M00-T01` a `M00-T27`; dependências nas tabelas usam somente o sufixo numérico. Nenhuma tarefa está executada ou criada no GitHub. Todas exigem DoR, DoD, revisão independente e evidências. Os papéis indicados são responsáveis propostos, não atribuições efetuadas.
| Epic | Feature | Capacidade |
|---|---|---|
| EP-00.1 Governança | F00.1 | Repositório, documentação e gestão |
| EP-00.2 Ambiente | F00.2 | Runtime, infraestrutura e integração mínima |
| EP-00.3 Qualidade | F00.3 | Testes, padrões e segurança |
| EP-00.4 Automação | F00.4 | Makefile, CI, registry e CD |
| EP-00.5 Operação | F00.5 | Observabilidade, backup e manutenção |
| EP-00.6 Agentes | F00.6 | ECC, DAG e coordenação |
| EP-00.7 Homologação | F00.7 | Baseline validada |

### Convenções de execução
Os caminhos de implementação serão refinados no repositório. Cada tarefa deve preservar os módulos e contratos aprovados e restringir as alterações ao escopo indicado. Os testes de controle poderão usar fixtures técnicas descartáveis; não representam funcionalidades prontas. R4 exige revisão especializada; C3 exige planejamento reforçado. O orquestrador libera tarefas somente com dependências aprovadas e respeitando WIP e escopo concorrente.

### Ordem orientativa
Governança e runtimes precedem infraestrutura e scaffolds. Qualidade e operação podem avançar em paralelo quando independentes. CI depende dos comandos locais e controles integrados. CD depende de imagens e recuperação. A homologação final depende de todas as trilhas; a ordenação numérica dos IDs não é uma ordem rígida de execução (T20 depende de T22).

### Escopo diferido
Não criar regras de negócio de catálogo, autenticação final ou tabelas de todas as categorias no M00. Preparar ambiente e contratos técnicos mínimos. Não usar dados pessoais nem credenciais reais. Domínio, TLS real, destino externo definitivo e deploy de produção serão confirmados no M08; não simular sua aprovação.

### Anexo A | Tarefas M00-T01 a M00-T07
| ID / Feature | Tarefa e responsável | Dependências / classe | Aceitação e evidência mínima |
|---|---|---|---|
| T01 / F00.1 | Criar repositório privado, monorepo e templates básicos. DevOps. | —; P0 C2/R2 | Clone limpo; estrutura e ignore revisados. |
| T02 / F00.1 | Versionar ACV, constituição, AGENTS e ADRs iniciais. Docs/Architect. | 01; P0 C2/R2 | Referências válidas; conflito documental registrado. |
| T03 / F00.1 | Configurar Projects, Issues, milestones e proteções. DevOps. | 01,02; P1 C2/R3 | Quadro, templates e regra de integração demonstrados; plano verificado. |
| T04 / F00.2 | Fixar runtimes, uv/pnpm, lockfiles e pré-requisitos Linux. DevOps. | 01; P1 C2/R2 | Instalação repetível; lockfiles sem deriva. |
| T05 / F00.2 | Configurar Compose, redes, volumes, Nginx e segredos. DevOps. | 04; P0 C3/R4 | Serviços internos não expostos; segredos fictícios isolados. |
| T06 / F00.2 | Configurar PostgreSQL, SQLAlchemy, Psycopg e Alembic. Database. | 04,05; P0 C2/R4 | Banco real; migration de teste aplica/reverte; persistência comprovada. |
| T07 / F00.2 | Scaffold FastAPI, fronteiras, erros e health endpoints. Backend. | 06,02; P1 C2/R3 | Endpoint real, contrato OpenAPI e erro seguro; sem lógica fictícia. |

Todas as tarefas estão planejadas. Referências normativas: ACV-005, seções 01–12; ACV-006, Q01–Q25; ERS RNF-005–024 conforme escopo. O detalhamento local de testes, paths e comandos deverá compor cada Issue antes de Ready.

### Anexo A | Tarefas M00-T08 a M00-T14
| ID / Feature | Tarefa e responsável | Dependências / classe | Aceitação e evidência mínima |
|---|---|---|---|
| T08 / F00.2 | Scaffold Next.js, TS strict, estilos e tokens iniciais. Frontend/UI. | 04,02; P1 C2/R2 | Build; tokens claro/escuro; separação admin/público. |
| T09 / F00.2 | Configurar cliente OpenAPI e fluxo de integração mínimo. Backend/Frontend. | 07,08; P1 C3/R3 | Cliente gerado; frontend consulta API com PostgreSQL real. |
| T10 / F00.2 | Configurar worker e scheduler com harness de teste. Backend. | 06,07; P1 C2/R3 | Processos independentes iniciam; health e tarefa técnica verificáveis. |
| T11 / F00.3 | Configurar lint, formatação, tipagem e fronteiras backend. Backend. | 07; P1 C2/R2 | Ruff, mypy, Import Linter rejeitam violações controladas. |
| T12 / F00.3 | Configurar lint, formatação, tipagem e fronteiras frontend. Frontend. | 08; P1 C2/R2 | ESLint, Prettier e TS strict rejeitam violações controladas. |
| T13 / F00.3 | Configurar pytest, coverage e Testcontainers. QA. | 06,07; P1 C2/R3 | Testes reais de persistência, falha e transação; relatório gerado. |
| T14 / F00.3 | Configurar Vitest, Playwright, axe-core e regressão visual. QA/UI. | 08,09; P1 C3/R2 | Jornada real, detecção de falha e contraste; baseline revisada. |

Todas as tarefas estão planejadas. Referências normativas: ACV-005, seções 01–12; ACV-006, Q01–Q25; ERS RNF-005–024 conforme escopo. O detalhamento local de testes, paths e comandos deverá compor cada Issue antes de Ready.

### Anexo A | Tarefas M00-T15 a M00-T21
| ID / Feature | Tarefa e responsável | Dependências / classe | Aceitação e evidência mínima |
|---|---|---|---|
| T15 / F00.3 | Configurar Mutmut e Stryker seletivamente. QA. | 13,14; P1 C2/R2 | Mutação intencional relevante detectada; relatório real. |
| T16 / F00.3 | Configurar Gitleaks, pip-audit, auditoria JS e Trivy. Security. | 04,05; P0 C2/R4 | Segredo fictício e fixture de vulnerabilidade detectados; sem credencial real. |
| T17 / F00.4 | Configurar Makefile e isolamento por worktree. DevOps. | 05,09,10,11,12,13,14,15,16; P1 C3/R3 | Dois ambientes simultâneos sem conflito; comandos oficiais executados. |
| T18 / F00.4 | Configurar CI, checks obrigatórios e artefatos. DevOps. | 03,17; P0 C3/R4 | PR inválido reprovado; execução válida passa; evidências anexadas. |
| T19 / F00.4 | Configurar build, GHCR e release versionada. DevOps. | 18; P1 C2/R3 | Imagem não-root quando aplicável, digest e release de teste. |
| T20 / F00.4 | Preparar CD, SSH restrito, migrations e recuperação. DevOps. | 19,22; P0 C3/R4 | Deploy/recuperação isolados; autorização exigida; sem produção. |
| T21 / F00.5 | Configurar logs, métricas, health, rotação e alertas. DevOps. | 07,08,10; P1 C3/R3 | Falha simulada observável; nenhum segredo nos logs. |

Todas as tarefas estão planejadas. Referências normativas: ACV-005, seções 01–12; ACV-006, Q01–Q25; ERS RNF-005–024 conforme escopo. O detalhamento local de testes, paths e comandos deverá compor cada Issue antes de Ready.

### Anexo A | Tarefas M00-T22 a M00-T27
| ID / Feature | Tarefa e responsável | Dependências / classe | Aceitação e evidência mínima |
|---|---|---|---|
| T22 / F00.5 | Configurar pg_dump, Restic, retenção e restore. DevOps/Database. | 05,06; P0 C3/R4 | Banco e mídias de teste restaurados e comparados; falha detectada. |
| T23 / F00.5 | Configurar Renovate, alertas e runbooks. DevOps/Docs. | 18,21,22; P1 C2/R2 | Configuração validada; rotina e tratamento documentados. |
| T24 / F00.6 | Configurar ECC, perfis, skills, hooks e handoff. Architect. | 02,17; P1 C2/R3 | Sessão nova recupera contexto; agente respeita escopo; sem runtime IA. |
| T25 / F00.6 | Implementar validador DAG e templates de tarefa. Planner. | 02,03,17; P1 C2/R2 | Rejeita ciclo, ID inexistente e Ready indevido; teste de grafo válido. |
| T26 / F00.6 | Validar orquestração, revisão e avaliação por evidências. QA/Planner. | 18,24,25; P1 C2/R3 | Tarefa piloto e revisão independente; WIP e handoff registrados. |
| T27 / F00.7 | Homologar fundação, relatório e baseline. QA/Owner. | 20,23,26; P0 C3/R4 | Clone limpo, falhas controladas, restore, CI/CD e gates; aprovação e tag. |

Todas as tarefas estão planejadas. Referências normativas: ACV-005, seções 01–12; ACV-006, Q01–Q25; ERS RNF-005–024 conforme escopo. O detalhamento local de testes, paths e comandos deverá compor cada Issue antes de Ready.

## Anexo B | Épicos, features e rastreabilidade inicial
Cobertura de planejamento dos 44 RF da ERS v1.1. Referências indicam alocação principal; requisitos transversais podem ter implementação parcial em milestone anterior e conclusão posterior. A aceitação usa CA-RF com mesmo número; os critérios integrais da ERS prevalecem. Não representa cobertura de testes executados.
| Milestone / épico | Features previstas | RF principais |
|---|---|---|
| M01 / EP-01.1 Identidade | F01.1 Bootstrap, login, recuperação, sessão e autorização | 033 |
| M01 / EP-01.2 Administração | F01.2 Layout privado, dashboard inicial, auditoria | 010, 031, 032 |
| M02 / EP-02.1 Catálogo musical | F02.1 Obra base, álbum, faixas/favoritas; entidades mínimas | 001, 002, 005, 006 |
| M02 / EP-02.2 Experiência | F02.2 Nota, sentimentos, datas parciais, tipo, Markdown, autosave e prévia | 013, 016, 017, 018, 021, 022 |
| M02 / EP-02.3 Publicação e mídia | F02.3 Publicar/ocultar, ID/slug, página pública mínima, imagens locais | 012, 014, 015, 024 |
| M03 / EP-03.1 Jogos | F03.1 Jogos, expansões e conclusão declarada | 003 |
| M03 / EP-03.2 Animes | F03.2 Temporadas, franquias, episódios sem notas | 004 |
| M03 / EP-03.3 Classificações | F03.3 CRUD, vínculos e integridade; cadastro contextual completo | 005, 006 |
| M04 / EP-04.1 Portal | F04.1 Homepage, manifesto editável, navegação e arte | 025, 042 |
| M04 / EP-04.2 Consulta | F04.2 Lista/galeria, busca, filtros, paginação, ordenação, preferências | 025–030 |
| M05 / EP-05.1 Ciclo de vida | F05.1 Exclusão, restauração, purge, versões e comparação | 007–009, 011 |
| M05 / EP-05.2 Escrita e gestão | F05.2 Revisitas, gestão em massa, concentração | 023, 043, 044 |
| M06 / EP-06.1 Metadados | F06.1 Provedores, procedência, atualização e resiliência | 014, 037–041 |
| M06 / EP-06.2 Portabilidade | F06.2 Importação JSON, exportações JSON/CSV/MD/ZIP | 019, 020 |
| M06 / EP-06.3 Integrações | F06.3 CLI, OpenAPI, escopos e auditoria por agente | 010, 034–036 |
| M07 / EP-07.1 Homologação | F07.1 Regressão integral, segurança, UX, desempenho, recuperação | Todos |
| M08 / EP-08.1 Operação | F08.1 Infraestrutura real, TLS, backup externo, deploy e smoke tests | Todos aplicáveis |

A versão inicial da publicação (M02) deve respeitar visibilidade privada, snapshots e ID imutável desde o começo; interfaces de histórico e restauração avançada chegam em M05. Mídias locais começam em M02; modos que dependem de provedores completam em M06. Auditoria e dashboard evoluem com cada capacidade.

### Anexo B | Requisitos não funcionais e gates
| Referência ERS | Planejamento de validação |
|---|---|
| RNF-001–004 | M00 base portável; M07 carga, desempenho e recursos; M08 ambiente real |
| RNF-005–008 | M00 backup e restauração isolados; M07 recuperação integral; M08 cópia externa real |
| RNF-009–016 | M00 infraestrutura observável; M01 painel inicial; M07 incidentes e alertas; M08 operação |
| RNF-017–024 | M00 controles de qualidade e agentes; todos os milestones mantêm evidências |
| RNF-025–028 | M00 base de textos e privacidade; M02/M04 fluxos reais; M07 auditoria |
| RNF-029–032 | M00 ferramentas; M01–M06 acessibilidade, compatibilidade, SEO e visual; M07 auditoria manual/automática |
| RNF-033–035 | M00 tokens/separação; M04 arte; M07 evolução, estados, movimento e silêncio |

As 69 regras de negócio e os 44 casos de uso permanecem na ERS e deverão ser associados à feature durante o refinamento. A matriz detalhada por RN/UC/CA/TC será construída com as especificações executáveis e a homologação; não foi inventada neste documento.
## Anexo C | Dependências e decisões em aberto
| Tema | Tratamento |
|---|---|
| Versões de runtime, bibliotecas e ECC | Selecionar versões suportadas e fixar em M00; verificar compatibilidade e licenças. |
| GitHub privado | Validar plano, regras de branch, permissões, identidade do autor/revisor e gate humano; não assumir recursos indisponíveis. |
| Contratos e migrations | Derivar da ERS e ACV-005, detalhar no milestone correspondente. |
| Provedores de metadados | Confirmar termos, limites, custo e disponibilidade antes de M06; fallback manual. |
| Metas de desempenho | Fixar cenário de referência e critérios mensuráveis no ACV-007; validar em M07. |
| Infraestrutura final | Definir host, domínio, destino de backup independente, segredos e TLS; homologar em M08. |
| RPO/RTO | Meta de 24 h / 4 h; verificar restauração real e registrar tempo, consistência e dependências. |

A validação do DAG deste anexo verifica somente consistência estrutural (IDs, referências, ciclos). Não comprova a viabilidade da implementação, disponibilidade de ferramentas ou aprovação de tarefas.

## Anexo D | Templates operacionais
### Issue de tarefa (campos obrigatórios)
| Campo | Conteúdo esperado |
|---|---|
| ID / milestone / epic / feature | Identificadores e links oficiais |
| Objetivo / contexto | Comportamento esperado e referências RF/RN/UC/CA, spec, ADR |
| Dependências / escopo | IDs concluídos, arquivos/módulos permitidos, fora do escopo |
| Aceitação | Cenários verificáveis, incluindo falhas e limites relevantes |
| Testes / evidências | Comandos, resultados esperados e artefatos reais |
| Classe / responsável | P, C, R; especialização e revisor independente |
| DoR / DoD | Checklist e evidência; impedimentos explícitos |
### Handoff entre sessões
Identificador da tarefa, branch/worktree, commit base, estado, arquivos alterados, decisões e justificativas, testes executados e resultados, falhas, próximos passos, dependências e contexto necessário. Não registrar segredos nem dados pessoais desnecessários.
### Relatório de PR / tarefa
Objetivo e escopo entregue; links de requisitos, Issue e ADR; resumo das alterações; comandos realmente executados e status; evidências de CI, testes e revisão; cobertura/mutações quando disponíveis; riscos, limitações e pendências; instruções de demonstração. Marcar explicitamente não executado. Aprovação humana registrada no fluxo de integração.
### Relatório de milestone
Versão, tag e commit; lista de tarefas e status; requisitos e critérios atendidos com evidências; integração e regressão; resultados de segurança, acessibilidade e arquitetura; demonstração prática; riscos e dívidas autorizadas; pendências bloqueantes ou diferidas; decisão do proprietário e data. Sem aprovação, não marcar concluído.
### Solicitação de mudança
Decisão/requisito afetado; motivo; alternativas; impacto em arquitetura, escopo, riscos, dependências e retrabalho; recomendação; responsável e aprovação; documentos/Issues a atualizar; evidências de validação após execução.
### Registro de risco ou dívida
ID, título, causa, probabilidade (ou não avaliada), impacto, gatilho, mitigação, responsável, estado, prazo/milestone, evidências e aprovação de adiamento quando necessária.

**Encerramento documental:** ACV-006 v1.0 consolida 25 decisões em oito etapas. O próximo documento é ACV-007 (Qualidade e homologação). A execução do M00 ainda depende da conclusão do planejamento global e da autorização do proprietário.
