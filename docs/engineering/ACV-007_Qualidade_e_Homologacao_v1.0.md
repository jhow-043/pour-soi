> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

# ACV-007 | Qualidade e Homologação

POUR-SOI · ENGENHARIA DE SOFTWARE

**Versão:** 1.0 | 08/12/2026

**Proprietário:** Proprietário

**Estado:** 18 decisões aprovadas; execução e homologação pendentes.

**Diretório lógico:** `06_Qualidade/`

## Finalidade e controle documental
Estabelecer a estratégia verificável de qualidade do Pour-soi, da especificação à liberação de cada versão. O documento complementa a ERS, a identidade visual, a arquitetura e o plano de desenvolvimento; não representa certificação, implementação ou resultado de testes. A autoridade final de homologação é do proprietário.

| Referência | Aplicação |
|---|---|
| ACV-003 v1.1 | 44 RF, 69 RN, 35 RNF e 79 critérios de aceitação de RF/RNF. |
| ACV-004 v1.0 | Identidade artística, UX/UI e protótipo aprovado. |
| ACV-005 v1.0 | Arquitetura, controles de engenharia e recuperação. |
| ACV-006 v1.0 | Roadmap M00–M08, DoR, DoD, agentes e backlog. |

### Organização
| Seção | Conteúdo |
|---|---|
| 01–02 | Estratégia de qualidade e engenharia de testes (Q01–Q06). |
| 03–04 | Homologação funcional e segurança (Q07–Q10). |
| 05–06 | Desempenho, estabilidade, acessibilidade e visual (Q11–Q14). |
| 07–08 | Resiliência, recuperação e homologação final (Q15–Q18). |
| Anexos A–C | Rastreabilidade inicial, atualização do M00 e templates. |

As decisões Q01–Q18 foram aprovadas na entrevista. Os detalhes operacionais dos anexos são uma proposta de aplicação dessas decisões e deverão ser refinados no repositório. Versões de ferramentas, parâmetros de execução e evidências dependem da implementação real. Não se admite reduzir requisitos ou gates para acomodar resultados insuficientes.

## 01 | Estratégia de qualidade
### 1.1 / Q01 | Shift-Left e independência
QA participa desde a especificação, identifica ambiguidades e prepara cenários positivos, negativos e de fronteira a partir da ERS, não da interpretação do implementador. O desenvolvedor aplica SDD/TDD/BDD e apresenta evidências; QA independente procura defeitos e lacunas; Security Reviewer e Code Reviewer avaliam seus respectivos riscos. CI executa verificações objetivas; o proprietário aprova tarefas, milestones e releases. Nenhum agente aprova a própria implementação.
### 1.2 / Q02 | Severidade dos defeitos
| Severidade | Impacto e tratamento |
|---|---|
| S1 crítica | Perda/corrupção de dados, acesso administrativo indevido ou vazamento privado. Bloqueia a entrega. |
| S2 alta | Jornada essencial indisponível ou descaracterização artística grave. Correção obrigatória antes da homologação. |
| S3 média | Falha funcional de impacto limitado. Adiamento somente justificado e aprovado, sem violar requisito obrigatório. |
| S4 baixa | Problema localizado. Correção planejada ou adiamento autorizado. |
| S5 cosmética | Inconsistência sem impacto funcional; avaliar importância artística. |

O defeito inclui evidência, ambiente, commit, passos de reprodução, esperado, observado, severidade e vínculo ao requisito. Severidade depende do impacto e não do esforço. Não rebaixar defeitos para aprovar gates; alterações na classificação exigem justificativa e revisão.
### 1.3 / Q03 | Rastreabilidade e cobertura
| Indicador | Meta de liberação |
|---|---|
| RF, RN e critérios obrigatórios | 100% validados; incluir RNF aplicáveis e evidências manuais quando necessárias. |
| Cenários críticos de segurança | 100% dos cenários obrigatórios validados. |
| Testes obrigatórios | 100% aprovados, nenhum pendente. |
| Cobertura do núcleo de negócio | Mínimo de 80%, sem testes artificiais. |

A matriz liga requisito → critério → cenário → teste → execução → evidência → decisão. Medir separadamente cobertura de código e cobertura de requisitos; cobertura não demonstra qualidade por si só. Mudanças em requisitos exigem análise dos testes afetados. Exemplo: nota 0 e 10 válidas; -0,1, 10,1, 9,75 e entrada não numérica inválidas conforme a regra de uma casa decimal.

## 02 | Engenharia de testes
### 2.1 / Q04 | Técnicas e ferramentas
Aplicar particionamento de equivalência, valores-limite, tabelas de decisão, transições de estados, Property-Based Testing, Mutation Testing, testes exploratórios e regressão conforme o risco. Usar Hypothesis (Python) e fast-check (TypeScript); Mutmut e Stryker verificam seletivamente regras críticas. Não impor metas artificiais de mutação; investigar mutantes sobreviventes e justificar equivalências. Testar o comportamento especificado, não a implementação interna por conveniência.

| Camada | Ferramentas e finalidade |
|---|---|
| Unidade e propriedades | pytest, Vitest, Hypothesis, fast-check. |
| Integração e contratos | Testcontainers, PostgreSQL real, OpenAPI e pytest. |
| Jornadas e interface | Playwright, axe-core, capturas de regressão. |
| Efetividade e arquitetura | Mutmut, Stryker, Import Linter, ESLint e tipagem. |

### 2.2 / Q05 | Dados e isolamento
PostgreSQL real em ambiente isolado, sem substituição por SQLite na integração. Factory Boy, factories e fixtures versionadas geram dados fictícios; credenciais e volumes são exclusivos. Relógio controlável e seeds registradas permitem reproduzir falhas. Testes independem de ordem e não acessam produção. Mocks são legítimos em unidades e contratos externos, mas integração final exige componentes reais; APIs externas são validadas separadamente em ambiente autorizado. Investigar intermitência, não ocultá-la com retries.
### 2.3 / Q06 | Política de execução
| Momento | Validação |
|---|---|
| Implementação / pré-commit | Testes relacionados; lint, formato e checks rápidos. |
| Antes do PR / PR | `make check`; gates, integração, cenários críticos afetados e evidências. |
| Merge na main | Regressão integrada. |
| Noturna | Mutação ampliada e testes complementares. |
| Milestone / release | Homologação do escopo / integral da candidata. |
| Pós-deploy | Smoke tests e health checks. |

Estados: aprovado, reprovado, bloqueado, não executado, intermitente. Somente execução com resultado esperado conta como aprovação. Registrar commit, ambiente, comando e evidência. Otimização seletiva não dispensa validações obrigatórias. Testes caros podem usar jobs específicos; os críticos afetados devem passar antes do merge. Testes ignorados ou instáveis não podem mascarar defeitos.

## 03 | Homologação funcional
### 3.1 / Q07 | Jornadas críticas
Testar com frontend, backend, PostgreSQL e armazenamento integrados. Usar Playwright para jornadas de interface e testes de integração/contrato para interfaces programáticas. Cobrir sucesso, falhas, interrupções e concorrência. Criticidade inicial:
| Jornada | Criticidade |
|---|---|
| Autenticação e logout; permissões de integração | Crítica |
| Cadastro de obras; notas e sentimentos | Alta |
| Escrita, autosave e privacidade de rascunhos | Crítica |
| Publicação; edição privada sem alterar versão pública | Crítica |
| Navegação, listagem, pesquisa e filtros públicos | Alta |
| Revisitas e reflexões | Alta |
| Restauração de versões; lixeira e recuperação | Crítica |
| Importação, exportação e metadados externos | Alta |

Jornada de referência: autenticar → cadastrar álbum → registrar experiência → salvar rascunho → publicar → consultar publicamente → editar privadamente → restaurar versão como rascunho. Validar a publicação explícita da nova versão e estabilidade da versão anterior enquanto houver rascunho. Repetir as variações de categoria e os fluxos administrativos mobile. Nenhum teste substitui aprovação artística humana.
### 3.2 / Q08 | Integridade e consistência
| Falha ou operação | Invariante esperada |
|---|---|
| Publicação interrompida | Sem alteração parcial; versão anterior e rascunho preservados. |
| Edição concorrente / autosave | Conflito detectado; última alteração confirmada preservada. |
| Restauração / exclusão | Histórico e relações consistentes conforme a ERS. |
| ID público retirado | Nunca reutilizado, inclusive após exclusão definitiva. |
| Importação duplicada | Detecção e tratamento conforme regras, sem duplicação silenciosa. |
| Migration falha | Recuperação segura; nenhuma inconsistência silenciosa. |
| Mídia compartilhada | Referências existentes preservadas. |
| Worker interrompido | Recuperação de tarefa sem duplicar efeitos. |

Testar constraints, rollback, bloqueios/conflitos, idempotência, referências, outbox quando aplicável e compensação entre arquivos e banco. Injetar falhas antes e depois de commits e verificar o estado real persistido, não somente respostas HTTP. Perda/corrupção de dados é S1.

## 04 | Segurança
### 4.1 / Q09 | Estratégia de validação
OWASP ASVS nível 2 é referência para controles aplicáveis, não certificação. Registrar versão da referência utilizada, ID do controle, aplicabilidade, justificativa de eventual não aplicabilidade e evidência. Verificar autenticação, força bruta, sessões e revogação, autorização, injeção SQL/comandos, XSS/Markdown, CSRF, upload malicioso, Path Traversal, tokens, privacidade, exposição de portas e configurações.
| Camada | Ferramentas |
|---|---|
| SAST | Bandit e Semgrep. |
| SCA | pip-audit, pnpm audit. |
| Segredos | Gitleaks. |
| Imagens | Trivy. |
| DAST | OWASP ZAP em ambiente isolado e autorizado. |
| Revisão | Security Reviewer independente. |

Configurar no M00. Demonstrar que os controles detectam falhas intencionais de teste, sem credenciais reais. Zero vulnerabilidades críticas conhecidas e zero S1/S2 antes da release; achados restantes são triados por impacto, sem dispensar requisitos. Relatórios sensíveis ficam restritos.
### 4.2 / Q10 | Privacidade e isolamento
| Informação | Acesso permitido |
|---|---|
| Conteúdo publicado | Público, somente projeção autorizada. |
| Rascunhos | Proprietário e integrações com escopo explícito. |
| Versões, ocultos, lixeira, auditoria e backups | Proprietário. |
| Credenciais e tokens | Não reexibir integralmente após emissão. |

Validar acesso direto por ID/URL, API, pesquisa, cache, SEO/indexação, mídias privadas, escopos e revogação de tokens e sessões, mensagens de erro e logs. A autorização deve ser exercida no backend, não depender de botões ocultos. Testar ocultação/exclusão e invalidação de caches sob controle da aplicação, incluindo mídia compartilhada. Não prometer remoção de cópias previamente retidas por terceiros. Proibir dados privados nos payloads públicos, artefatos ou telemetria. Qualquer exposição indevida é S1.

## 05 | Desempenho e estabilidade
### 5.1 / Q11 | Metas mensuráveis
| Operação ou indicador | Meta inicial |
|---|---|
| API interna simples (p95) | ≤ 200 ms |
| Pesquisa e filtros (p95) | ≤ 500 ms |
| Salvamento de rascunho (p95) | ≤ 300 ms |
| Publicação (p95) | ≤ 1 s |
| Erros inesperados sob carga de referência | < 0,1% |
| LCP / INP / CLS | ≤ 2,5 s / ≤ 200 ms / ≤ 0,1 |

Massas: 1.000, 10.000 e 50.000 obras; carga normal de 10 visitantes, elevada de 50, estresse de 100. Referência ERS RNF-003: 10.000 obras e 50 visitantes; metas mais específicas do ACV-007 complementam a ERS. Medir latência externa separadamente. Registrar hardware, versão, dataset, perfil de tráfego, aquecimento, duração, cache, rede e método de cálculo. Aplicar metas à carga de referência; estresse avalia limite e recuperação, não promete SLA de carga ilimitada.

Ferramentas: k6, Lighthouse CI, EXPLAIN ANALYZE, Docker Stats e Playwright. Core Web Vitals: medir em laboratório inicialmente; INP real depende de interações observáveis e métricas de campo quando disponíveis. Métricas de laboratório são aproximações; não alegar conformidade de campo sem dados reais nem introduzir rastreamento de visitantes.
### 5.2 / Q12 | Estabilidade e longa duração
| Modalidade | Duração inicial e objetivo |
|---|---|
| Load | 30 min; carga de referência. |
| Stress | 30 min; aumento progressivo até limite. |
| Spike | 10 min; picos súbitos. |
| Soak | 24 h; degradação progressiva. |
| Recovery | Até normalização; medir tempo e consistência. |

Monitorar memória, CPU, conexões do PostgreSQL, disco, filas do worker, execução do scheduler, reinicializações e integridade. Sem vazamentos, saturação persistente sob carga normal, acúmulo indefinido ou perda indevida. Executar longa duração em homologações relevantes e na RC, não em cada PR. Parâmetros são iniciais, revisáveis com evidências; mudanças de critérios exigem aprovação. Infraestrutura e resultados definitivos pendentes.

## 06 | Acessibilidade e qualidade visual
### 6.1 / Q13 | WCAG 2.2 AA
A conformidade exige validação automatizada e manual. Verificar contraste, navegação por teclado, ordem e visibilidade do foco, semântica, leitores de tela, textos alternativos, formulários e erros, ampliação a 200%, reflow e movimento reduzido. Testar interface pública e administrativa, inclusive cadastro, escrita, prévia e publicação em mobile.
| Dimensão | Matriz inicial |
|---|---|
| Desktop | 1920 × 1080; temas claro e escuro. |
| Tablet | 768 × 1024; ambos os temas. |
| Mobile | 360 × 800; ambos os temas, telas menores e intermediárias. |
| Navegadores | Chrome, Firefox, Edge e Safari modernos conforme RNF-030; Playwright WebKit auxilia, não substitui validação Safari quando necessária. |
| Tecnologias assistivas | Orca no Linux, teclado e avaliação manual. |

Ferramentas: axe-core, Playwright, Lighthouse CI, Orca, Firefox e Chromium. Pontuação Lighthouse 100 não comprova conformidade WCAG. Registrar cada critério aplicável, cenário e evidência; não declarar conformidade se auditorias manuais obrigatórias não ocorrerem. Se Safari/dispositivo real não estiver disponível, registrar bloqueio e providenciar validação antes da release.
### 6.2 / Q14 | Regressão visual e fidelidade artística
Versionar capturas Playwright aprovadas. Cobrir homepage, acervo em lista/galeria, página de experiência, manifesto, administração, Markdown, temas, estados de carregamento/erro/vazio, responsividade e movimento. Verificar explicitamente o contraste das etiquetas de categoria em tema escuro, problema identificado no protótipo.

Fluxo: baseline aprovada → alteração → captura reproduzível → comparação → análise de diferenças → correção ou atualização autorizada. Fixar fontes, navegador, viewport, dados e estado de animação. Tolerâncias devem ser justificadas; não ocultar regiões relevantes nem atualizar snapshots para fazer CI passar. Mudança artística exige aprovação do proprietário. Defeito visual pode ser S1/S2 conforme impacto efetivo, não é automaticamente cosmético.

## 07 | Resiliência e recuperação
### 7.1 / Q15 | Falhas controladas
Aplicar Chaos Engineering proporcional ao projeto, somente em ambientes isolados e autorizados. Docker Compose, Toxiproxy, pytest, Bash e k6 permitem provocar, observar e recuperar falhas. Registrar estado inicial, hipótese, injeção, métricas, logs, recuperação e integridade final; interromper diante de risco fora do escopo.
| Experimento | Resultado esperado |
|---|---|
| PostgreSQL indisponível | Erro controlado; reconexão após recuperação. |
| Worker / scheduler interrompidos | Recuperar tarefas; tratar rotinas perdidas sem duplicação. |
| Provedor externo indisponível | Cadastro manual permanece disponível. |
| Disco cheio / container encerrado | Gravações seguras; recuperação sem inconsistência. |
| Rede interrompida durante autosave | Dados confirmados preservados. |
| Publicação / deploy interrompido | Integridade e procedimento de recuperação. |
| Backup corrompido | Detectar falha; selecionar cópia íntegra. |

### 7.2 / Q16 | Backup e recuperação de desastres
Simular perda completa do servidor: ambiente Linux limpo → reconstruir infraestrutura por imagens/configurações versionadas → recuperar cópia externa com Restic e pg_restore → conferir dados e mídias → executar smoke tests e jornadas essenciais. As chaves de criptografia e credenciais de recuperação devem estar seguras e independentes do servidor perdido.
| Validação | Frequência |
|---|---|
| Integridade de backup | Após cada backup. |
| Restore de PostgreSQL e mídias | Mensal. |
| Restore de cópia externa | Trimestral. |
| Reconstrução em novo servidor | Semestral. |
| Recuperação de migration | Em alterações relevantes. |
| Recuperação integral | Antes da primeira release. |

RPO ≤ 24 h; RTO ≤ 4 h; integridade de 100% em relação ao backup restaurado e zero defeitos críticos. Medir idade do ponto efetivamente recuperado e duração da indisponibilidade simulada até validação operacional. Conferir hashes, registros, históricos, relações e leitura de mídias. Manter retenção 7 diários, 4 semanais, 12 mensais e objetivo 3-2-1. Validar também consistência temporal entre banco e arquivos. Destino externo e procedimento real pendentes do ACV-008/M08.

## 08 | Homologação final
### 8.1 / Q17 | Release Quality Gate
| Controle | Condição obrigatória |
|---|---|
| Funcional e integridade | 100% dos requisitos, RN, RNF e critérios obrigatórios validados. |
| Testes | 100% obrigatórios aprovados; núcleo ≥ 80%; efetividade revisada. |
| Defeitos | Zero S1 e S2; demais somente conforme política aprovada. |
| Segurança e arquitetura | Zero vulnerabilidades críticas conhecidas; controles ASVS aplicáveis validados; zero violações arquiteturais. |
| Desempenho e estabilidade | Metas atendidas na infraestrutura de referência; soak de 24 h concluído. |
| Acessibilidade e visual | WCAG 2.2 AA aplicável; aprovação artística. |
| Recuperação | Restore efetivo e metas RPO/RTO comprovadas. |
| Documentação e evidências | Atualizadas; zero validações obrigatórias pendentes. |

Fluxo: RC → homologação integral → correções e regressão, se necessárias → aprovação humana → release oficial. Promover os mesmos digests Docker homologados; não reconstruir imagens após a aprovação. Registrar commit, digests, versões, configurações e ambiente. Alteração posterior exige nova validação aplicável e aprovação; nenhum calendário substitui os critérios. Após implantação, smoke tests e health checks; falha aciona runbook de recuperação. M07 homologa a RC; M08 completa as verificações dependentes da infraestrutura definitiva antes da liberação pública.
### 8.2 / Q18 | Preservação de evidências
| Local | Conteúdo |
|---|---|
| Repositório | Matriz, relatórios consolidados, referências visuais, aprovação e pendências. |
| Artefatos do CI | Testes, cobertura, mutação e desempenho. |
| Armazenamento restrito | Relatórios de segurança e evidências sensíveis autorizadas. |
| Arquivo permanente | Evidências essenciais por release, independentes da expiração do CI. |

Manter em `docs/quality/`: `TEST_STRATEGY.md`, `TRACEABILITY.md`, `SECURITY_VALIDATION.md`, `PERFORMANCE_BASELINE.md`, `ACCESSIBILITY.md`. Em `docs/quality/releases/v1.0.0/`: `validation-report.md`, `recovery-report.md`, `known-issues.md`, `approval.md`. Não versionar segredos, dados privados ou grandes artefatos temporários. Preservar manifestos de evidências com hash, origem, versão, localização e acesso. O proprietário aprova após examinar evidências reais.

## Anexo A | Plano inicial de rastreabilidade
Este mapa agrupa os 44 RF e 35 RNF da ERS v1.1 por eixo de validação; não substitui a matriz individual de 79 critérios nem a ligação das 69 RN aos critérios correspondentes. Todos estão planejados, não executados. O QA deverá desdobrar cada ID e cada regra em cenários verificáveis antes da implementação e consolidar os resultados na RC.
| Referência ERS | Eixo de validação e evidência prevista |
|---|---|
| RF-001–006 | Modelo cultural, categorias, auxiliares e cadastro; domínio, integração e E2E. |
| RF-007–013 | Exclusão, recuperação, auditoria, versões, publicação e rascunho; estados, concorrência e privacidade. |
| RF-014–018 | Mídia, processamento, Markdown, prévia/autosave, spoilers; integração, E2E e segurança. |
| RF-019–024 | Importação/exportação, temporalidade, tipo, reflexões e URL; roundtrip, invariantes, E2E. |
| RF-025–030 | Listagem, pesquisa, filtros, ordenação, paginação e preferências; E2E e carga. |
| RF-031–036 | Painel, dashboard, autenticação, CLI, API e autorização; E2E, contrato e segurança. |
| RF-037–041 | Fontes externas, procedência, atualização, resiliência e monitoramento; contratos e falhas. |
| RF-042–044 | Conteúdo autoral, ações em massa, foco; E2E, visual e privacidade. |
| RN-001–069 | Mapear cada regra ao RF/CA correspondente na ERS; limites, estados, propriedades e mutação quando aplicável. |
| RNF-001–004 | Eficiência, portabilidade, desempenho e escalabilidade; clone, carga e recursos. |
| RNF-005–008 | Backup, retenção, integridade e destino externo; restore e evidências. |
| RNF-009–016 | Observabilidade, alertas e incidentes; falhas controladas e logs. |
| RNF-017–024 | Código, independência de IA, SDD, agentes, ECC e idiomas; revisão, CI e auditoria. |
| RNF-025–028 | Internacionalização, privacidade, recursos locais e telemetria; inspeção e testes. |
| RNF-029–035 | Acessibilidade, compatibilidade, SEO, consistência e evolução visual, estados e movimento; auditoria e snapshots. |

**Controle da matriz:** denominador = IDs obrigatórios aplicáveis do escopo, sem duplicar contagens. Resultado aprovado exige evidência verificável para cada critério e cenário obrigatório. Exceções de aplicabilidade devem ter justificativa e aprovação; não podem remover exigências aprovadas. Reportar separadamente RF, RN, RNF, CA e cobertura de código.

## Anexo B | Complemento proposto do M00
A ACV-006 v1.0 prevê 27 tarefas (M00-T01 a T27). Preservar IDs; ampliar o escopo das tarefas abaixo e revisar dependências antes da abertura das Issues. Não houve alteração do arquivo ACV-006 nem criação de Issues neste documento. As ferramentas adicionais aprovadas no ACV-007 passam a integrar a fundação.
| Tarefa existente | Complemento de escopo / evidência |
|---|---|
| T02 / T25 | Templates de matriz, defeito, execução e homologação; validação de referências. |
| T13 | Hypothesis e Factory Boy; propriedade violada detectada e seed reproduzível. |
| T14 | fast-check, axe, Playwright visual, matriz de browsers/viewport; controle de contraste e regressão. |
| T15 | Validar Mutmut/Stryker com mutação relevante; sem métricas artificiais. |
| T16 | Bandit, Semgrep, OWASP ZAP e matriz ASVS; controles positivos/negativos em ambiente isolado. |
| T17 / T18 | Comandos e jobs de segurança, carga, mutação, acessibilidade e evidências; pipelines separados para testes caros. |
| T21 | k6, Lighthouse CI, EXPLAIN ANALYZE, Docker Stats e Toxiproxy; provar detecção de falhas e coleta de métricas. |
| T22 / T20 | Restore consistente de banco e mídias; ensaio de recuperação/deploy isolado. |
| T27 | Homologar ferramentas, falhas controladas, recuperação e baseline; nenhum resultado fictício. |

**Dependências propostas:** adicionar T09 a T16 para o alvo DAST; T09 e T14 a T21 para medição web; T21 a T17 para disponibilizar comandos de desempenho/falhas. Manter T18 dependente de T17 e T27 dependente das trilhas já aprovadas. Essas arestas complementam o grafo original sem alterar os IDs. Confirmar o DAG no planejamento operacional e subdividir tarefas C4, se necessário.

**Separação de escopo:** M00 valida ferramentas e fixtures técnicas descartáveis, não a funcionalidade inexistente. M01–M06 validam as entregas conforme ERS; M07 realiza homologação integral e M08 valida infraestrutura definitiva e publicação. Não usar dados pessoais nem executar ataques/falhas destrutivas em produção. Safari, domínio, destino externo e infraestrutura real permanecem pendentes conforme disponibilidade.

## Anexo C | Templates de evidências
Os modelos abaixo são campos mínimos a preencher durante a execução. Nenhum valor de teste foi inventado; todos os registros começam como não executados até prova em contrário.
### C.1 | Matriz de rastreabilidade
| Campo | Preenchimento obrigatório |
|---|---|
| Requisito / RN / CA | ID oficial da ERS e referência da especificação. |
| Cenário e teste | Identificador, nível, condições e comportamento esperado. |
| Execução | Commit/digest, ambiente, comando, data e resultado observado. |
| Evidência / estado | Link ou referência verificável; aprovado, reprovado, bloqueado, não executado ou intermitente. |
| Defeito e revisão | Issue vinculada, revisor, aprovação ou impedimento. |

### C.2 | Registro de defeito e execução
| Campo | Preenchimento obrigatório |
|---|---|
| Defeito | ID, título, severidade S1–S5, requisito afetado. |
| Reprodução | Ambiente, versão, dados fictícios, pré-condições e passos. |
| Resultado | Esperado, observado e evidências; impacto. |
| Tratamento | Correção, teste de regressão, decisão e responsável. |

### C.3 | Relatório de homologação e aprovação
| Campo | Preenchimento obrigatório |
|---|---|
| Identidade da versão | Release/RC, commit, digests e ambiente. |
| Escopo | Requisitos, regras, critérios e matriz vinculada. |
| Resultados | Totais reais por estado, cobertura, mutação, defeitos e segurança. |
| Validações especiais | Carga, soak, WCAG, arte, falhas e recuperação; evidências por controle. |
| Pendências | Limitações, testes não executados, riscos e adiamentos autorizados. |
| Decisão | Aprovado/reprovado, justificativa, proprietário, data. |
| Arquivamento | Manifesto com hash, localização e restrição de acesso. |

Para relatório de recuperação, incluir ponto restaurado, início/fim da indisponibilidade, RPO/RTO medidos, manifesto de backup, comparação de registros/mídias e smoke tests. Para desempenho, incluir perfil, massa, latências, taxa de erro, recursos e método de medição. Para segurança e acessibilidade, incluir referência/versionamento dos controles e evidência manual ou automatizada. Aprovação humana não substitui gate obrigatório.
