# M00 | Backlog consolidado da fundação

Fonte: ACV-006 Anexo A + ACV-007 Anexo B + ACV-008 Anexo A + RT. 27 tarefas, 63 dependências. A ordenação topológica verifica apenas consistência estrutural. Todas as tarefas exigem DoR, execução comprovada, revisão e aprovação; nenhum status Ready é atribuído automaticamente.

## M00-T01 | F00.1

Preparar repositório público, monorepo e templates básicos. DevOps.

**Estado:** Concluída. **Classe:** P0 C2/R2. **Dependências:** Nenhuma.

**Aceitação mínima:** Clone limpo; estrutura e ignore revisados.

[Especificação da T01](../../specs/m00-t01.md) ·
[PR #3 integrada](https://github.com/jhow-043/pour-soi/pull/3) ·
[Revisão independente](https://github.com/jhow-043/pour-soi/pull/3#pullrequestreview-6302648996).

## M00-T02 | F00.1

Versionar ACV, constituição, AGENTS e ADRs iniciais. Docs/Architect.

**Estado:** Concluída. **Classe:** P0 C2/R2. **Dependências:** M00-T01.

**Aceitação mínima:** Referências válidas; conflito documental registrado.

[Especificação da T02](../../specs/m00-t02.md) ·
[Parecer independente final](https://github.com/jhow-043/pour-soi/pull/4#issuecomment-7634101153) ·
[PR #4 integrada pelo proprietário](https://github.com/jhow-043/pour-soi/pull/4) ·
[Commit integrado](https://github.com/jhow-043/pour-soi/commit/cacd9a4dc9993026419a7357838e3110afcf895c).

- ACV-007 Anexo B: Templates de matriz, defeito, execução e homologação; validação de referências.
- ACV-008 Anexo A: Incluir ACV-008, governança operacional, templates e validação de referências.

## M00-T03 | F00.1

Configurar Projects, Issues, milestones e proteções. DevOps.

**Estado:** Em homologação. Ensaios de VM e laboratório registrados em 21/12/2026.
Provas complementares e revisão oficial pendentes. **Classe:** P1 C2/R3.
**Dependências:** M00-T01, M00-T02.

**Aceitação mínima:** Inventário, templates, VM Debian reproduzível e isolada do WSL administrativo,
proteção da main e integração do proprietário demonstrados conforme T03-CA-01–05.

[Especificação da T03](../../specs/m00-t03.md) ·
[Provas restantes](M00-T03-ENSAIOS.md#procedimento-unificado-das-provas-restantes) ·
[Configuração Git e GitHub](GITHUB-SETUP.md) ·
[Parecer da revisão da T03](https://github.com/jhow-043/pour-soi/pull/80#pullrequestreview-6336686969) ·
[Acompanhamento da T03](https://github.com/jhow-043/pour-soi/issues/55).

## M00-T04 | F00.2

Fixar runtimes, uv/pnpm, lockfiles e pré-requisitos Linux. DevOps.

**Estado:** Concluída. **Classe:** P1 C2/R2. **Dependências:** M00-T01.

**Aceitação mínima:** Instalação repetível; lockfiles sem deriva.

[Registro de homologação](../../specs/m00-t04.md#registro-de-homologação) ·
[Issue #56](https://github.com/jhow-043/pour-soi/issues/56).

- ACV-008 Anexo A: Fixar Ansible e pré-requisitos; roles base, hardening, Docker, firewall, caminhos persistentes; teste em VM descartável, segunda execução idempotente.

## M00-T05 | F00.2

Configurar Compose, redes, volumes, Nginx e segredos. DevOps.

**Estado:** Planejada. **Classe:** P0 C3/R4. **Dependências:** M00-T04.

**Aceitação mínima:** Serviços internos não expostos; segredos fictícios isolados.

- ACV-008 Anexo A: Fixar Ansible e pré-requisitos; roles base, hardening, Docker, firewall, caminhos persistentes; teste em VM descartável, segunda execução idempotente.

## M00-T06 | F00.2

Configurar PostgreSQL, SQLAlchemy, Psycopg e Alembic. Database.

**Estado:** Planejada. **Classe:** P0 C2/R4. **Dependências:** M00-T04, M00-T05.

**Aceitação mínima:** Banco real; migration de teste aplica/reverte; persistência comprovada.

## M00-T07 | F00.2

Scaffold FastAPI, fronteiras, erros e health endpoints. Backend.

**Estado:** Planejada. **Classe:** P1 C2/R3. **Dependências:** M00-T02, M00-T06.

**Aceitação mínima:** Endpoint real, contrato OpenAPI e erro seguro; sem lógica fictícia.

## M00-T08 | F00.2

Scaffold Next.js, TS strict, estilos e tokens iniciais. Frontend/UI.

**Estado:** Planejada. **Classe:** P1 C2/R2. **Dependências:** M00-T02, M00-T04.

**Aceitação mínima:** Build; tokens claro/escuro; separação admin/público.

## M00-T09 | F00.2

Configurar cliente OpenAPI e fluxo de integração mínimo. Backend/Frontend.

**Estado:** Planejada. **Classe:** P1 C3/R3. **Dependências:** M00-T07, M00-T08.

**Aceitação mínima:** Cliente gerado; frontend consulta API com PostgreSQL real.

## M00-T10 | F00.2

Configurar worker e scheduler com harness de teste. Backend.

**Estado:** Planejada. **Classe:** P1 C2/R3. **Dependências:** M00-T06, M00-T07.

**Aceitação mínima:** Processos independentes iniciam; health e tarefa técnica verificáveis.

## M00-T11 | F00.3

Configurar lint, formatação, tipagem e fronteiras backend. Backend.

**Estado:** Planejada. **Classe:** P1 C2/R2. **Dependências:** M00-T07.

**Aceitação mínima:** Ruff, mypy, Import Linter rejeitam violações controladas.

## M00-T12 | F00.3

Configurar lint, formatação, tipagem e fronteiras frontend. Frontend.

**Estado:** Planejada. **Classe:** P1 C2/R2. **Dependências:** M00-T08.

**Aceitação mínima:** ESLint, Prettier e TS strict rejeitam violações controladas.

## M00-T13 | F00.3

Configurar pytest, coverage e Testcontainers. QA.

**Estado:** Planejada. **Classe:** P1 C2/R3. **Dependências:** M00-T06, M00-T07.

**Aceitação mínima:** Testes reais de persistência, falha e transação; relatório gerado.

- ACV-007 Anexo B: Hypothesis e Factory Boy; propriedade violada detectada e seed reproduzível.

## M00-T14 | F00.3

Configurar Vitest, Playwright, axe-core e regressão visual. QA/UI.

**Estado:** Planejada. **Classe:** P1 C3/R2. **Dependências:** M00-T08, M00-T09.

**Aceitação mínima:** Jornada real, detecção de falha e contraste; baseline revisada.

- ACV-007 Anexo B: fast-check, axe, Playwright visual, matriz de browsers/viewport; controle de contraste e regressão.

## M00-T15 | F00.3

Configurar Mutmut e Stryker seletivamente. QA.

**Estado:** Planejada. **Classe:** P1 C2/R2. **Dependências:** M00-T13, M00-T14.

**Aceitação mínima:** Mutação intencional relevante detectada; relatório real.

- ACV-007 Anexo B: Validar Mutmut/Stryker com mutação relevante; sem métricas artificiais.

## M00-T16 | F00.3

Configurar Gitleaks, pip-audit, auditoria JS e Trivy. Security.

**Estado:** Planejada. **Classe:** P0 C2/R4. **Dependências:** M00-T04, M00-T05, M00-T09.

**Aceitação mínima:** Segredo fictício e fixture de vulnerabilidade detectados; sem credencial real.

- ACV-007 Anexo B: Bandit, Semgrep, OWASP ZAP e matriz ASVS; controles positivos/negativos em ambiente isolado.
- ACV-008 Anexo A: Validar exposição de portas e segredos, inclusive IPv4/IPv6 e regras Docker.

## M00-T17 | F00.4

Configurar Makefile e isolamento por worktree. DevOps.

**Estado:** Planejada. **Classe:** P1 C3/R3. **Dependências:** M00-T05, M00-T09, M00-T10, M00-T11, M00-T12, M00-T13, M00-T14, M00-T15, M00-T16, M00-T21.

**Aceitação mínima:** Dois ambientes simultâneos sem conflito; comandos oficiais executados.

- ACV-007 Anexo B: Comandos e jobs de segurança, carga, mutação, acessibilidade e evidências; pipelines separados para testes caros.
- ACV-008 Anexo A: Comandos operacionais e validação CI de playbooks, configurações e scripts, sem credenciais de produção.

## M00-T18 | F00.4

Configurar CI, checks obrigatórios e artefatos. DevOps.

**Estado:** Planejada. **Classe:** P0 C3/R4. **Dependências:** M00-T03, M00-T17.

**Aceitação mínima:** PR inválido reprovado; execução válida passa; evidências anexadas.

- ACV-007 Anexo B: Comandos e jobs de segurança, carga, mutação, acessibilidade e evidências; pipelines separados para testes caros.
- ACV-008 Anexo A: Comandos operacionais e validação CI de playbooks, configurações e scripts, sem credenciais de produção.

## M00-T19 | F00.4

Configurar build, GHCR e release versionada. DevOps.

**Estado:** Planejada. **Classe:** P1 C2/R3. **Dependências:** M00-T18.

**Aceitação mínima:** Imagem não-root quando aplicável, digest e release de teste.

## M00-T20 | F00.4

Preparar CD, SSH restrito, migrations e recuperação. DevOps.

**Estado:** Planejada. **Classe:** P0 C3/R4. **Dependências:** M00-T19, M00-T21, M00-T22.

**Aceitação mínima:** Deploy/recuperação isolados; autorização exigida; sem produção.

- ACV-007 Anexo B: Restore consistente de banco e mídias; ensaio de recuperação/deploy isolado.
- ACV-008 Anexo A: Provisionamento e deploy em VM limpa, modo manutenção, TLS de teste, backup preventivo e rollback por digest.

## M00-T21 | F00.5

Configurar logs, métricas, health, rotação e alertas. DevOps.

**Estado:** Planejada. **Classe:** P1 C3/R3. **Dependências:** M00-T07, M00-T08, M00-T09, M00-T10, M00-T14.

**Aceitação mínima:** Falha simulada observável; nenhum segredo nos logs.

- ACV-007 Anexo B: k6, Lighthouse CI, EXPLAIN ANALYZE, Docker Stats e Toxiproxy; provar detecção de falhas e coleta de métricas.
- ACV-008 Anexo A: Métricas, limites, alertas, deduplicação, recuperação, coleta de host sem Docker Socket na aplicação.

## M00-T22 | F00.5

Configurar pg_dump, Restic, retenção e restore. DevOps/Database.

**Estado:** Planejada. **Classe:** P0 C3/R4. **Dependências:** M00-T05, M00-T06.

**Aceitação mínima:** Banco e mídias de teste restaurados e comparados; falha detectada.

- ACV-007 Anexo B: Restore consistente de banco e mídias; ensaio de recuperação/deploy isolado.
- ACV-008 Anexo A: Restic/S3 em alvo de teste autorizado, timer, retenção, verificação, restore coerente de banco/mídias e chaves separadas.

## M00-T23 | F00.5

Configurar Renovate, alertas e runbooks. DevOps/Docs.

**Estado:** Planejada. **Classe:** P1 C2/R2. **Dependências:** M00-T18, M00-T21, M00-T22.

**Aceitação mínima:** Configuração validada; rotina e tratamento documentados.

- ACV-008 Anexo A: Timers de manutenção, runbooks RB-001–012, registro de custos e incidentes; rotinas testadas conforme escopo disponível.

## M00-T24 | F00.6

Configurar ECC, perfis, skills, hooks e handoff. Architect.

**Estado:** Planejada. **Classe:** P1 C2/R3. **Dependências:** M00-T02, M00-T17.

**Aceitação mínima:** Sessão nova recupera contexto; agente respeita escopo; sem runtime IA.

## M00-T25 | F00.6

Implementar validador DAG e templates de tarefa. Planner.

**Estado:** Planejada. **Classe:** P1 C2/R2. **Dependências:** M00-T02, M00-T03, M00-T17.

**Aceitação mínima:** Rejeita ciclo, ID inexistente e Ready indevido; teste de grafo válido.

- ACV-007 Anexo B: Templates de matriz, defeito, execução e homologação; validação de referências.
- ACV-008 Anexo A: Incluir ACV-008, governança operacional, templates e validação de referências.

## M00-T26 | F00.6

Validar orquestração, revisão e avaliação por evidências. QA/Planner.

**Estado:** Planejada. **Classe:** P1 C2/R3. **Dependências:** M00-T18, M00-T24, M00-T25.

**Aceitação mínima:** Tarefa piloto e revisão independente; WIP e handoff registrados.

## M00-T27 | F00.7

Homologar fundação, relatório e baseline. QA/Owner.

**Estado:** Planejada. **Classe:** P0 C3/R4. **Dependências:** M00-T20, M00-T23, M00-T26.

**Aceitação mínima:** Clone limpo, falhas controladas, restore, CI/CD e gates; aprovação e tag.

- ACV-007 Anexo B: Homologar ferramentas, falhas controladas, recuperação e baseline; nenhum resultado fictício.
- ACV-008 Anexo A: Homologar fundação completa, VM, falhas, idempotência, deploy, restore e evidências; tag foundation-v1.0.0 após aprovação.

## Ordem topológica possível

M00-T01, M00-T02, M00-T04, M00-T03, M00-T05, M00-T08, M00-T06, M00-T12, M00-T07, M00-T22, M00-T09, M00-T10, M00-T11, M00-T13, M00-T14, M00-T16, M00-T15, M00-T21, M00-T17, M00-T18, M00-T24, M00-T25, M00-T19, M00-T23, M00-T26, M00-T20, M00-T27

Respeitar WIP e conflitos de escopo. Tarefas amplas podem ser subdivididas sem perder os IDs. Consultar BASELINE.md para RT e critérios de passagem.
