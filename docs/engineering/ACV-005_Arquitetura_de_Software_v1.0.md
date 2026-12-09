> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

# ACV-005 | Arquitetura de Software

Pour-soi • Engenharia de software • v1.0 • 07/12/2026

**Proprietário e aprovação das decisões:** Proprietário. **Estado:** 63 decisões aprovadas em entrevista; implementação e verificação ainda pendentes. **Escopo:** versão inicial do produto. **Local lógico:** 04_Arquitetura/.

**Base documental:** ACV-001 v0.2 (visão), ACV-002 v1.0 (produto), ACV-003 v1.1 (ERS/SRS) e ACV-004 v1.0 (identidade visual e UX/UI). Este documento consolida as decisões de arquitetura; não substitui os requisitos de negócio. Em caso de divergência, registrar a contradição e obter aprovação antes de implementar. A numeração Q01–Q63 identifica as decisões da entrevista; os ADRs individuais serão derivados no repositório.

## 01 | Princípios arquiteturais

### 1.1 / Q01 | Monólito modular
Uma aplicação de negócio modular, com implantação coordenada e fronteiras explícitas; frontend e processos auxiliares são componentes, não microserviços independentes. Favorecer manutenção por agentes e um único proprietário. Nenhuma dependência de IA em tempo de execução; os agentes são ferramentas de engenharia e integração futura, não autores do conteúdo cultural.

### 1.2 / Q02 | Clean Architecture pragmática
Domínio independente de frameworks e infraestrutura; aplicação orquestra casos de uso e define portas; adaptadores implementam persistência, HTTP e provedores. Usar arquitetura hexagonal onde agregar valor. Evitar interfaces, camadas e abstrações sem necessidade concreta. Dependências apontam para dentro; composição ocorre na borda.

### 1.3 / Q03 | Monorepo
Estrutura inicial: `apps/backend/`, `apps/frontend/`, `packages/`, `infra/`, `docs/`, `specs/`, `tests/`, `scripts/`, `.github/`. `AGENTS.md` na raiz e nos módulos quando necessário. Alterações relacionadas compartilham o mesmo PR. CI seletiva por impacto, com testes transversais quando houver dependências compartilhadas. A árvore final será detalhada no ACV-006.

**Contexto:** visitante anônimo consulta acervo; proprietário administra, escreve e publica; integração autenticada opera somente escopos permitidos. Fontes externas fornecem metadados sob demanda. A infraestrutura local preserva banco, mídias e backups. Não existe conta pública ou serviço de IA obrigatório.

## 02 | Stack tecnológica

### 2.1 / Q04 | Python
Python como linguagem do backend, tipagem explícita e verificação rigorosa. Fixar versões suportadas de runtime e dependências no início da implementação; não adotar versões experimentais sem justificativa.

### 2.2 / Q05 | FastAPI
FastAPI na camada HTTP, Pydantic para contratos de entrada e saída e OpenAPI como contrato verificável. Endpoints não concentram regras de negócio: validam, autorizam e delegam aos casos de uso. Composição de dependências na borda.

### 2.3 / Q06 | Next.js, React e TypeScript
Frontend único, TypeScript em modo strict, renderização no servidor quando adequada, auto-hospedagem independente da Vercel. Regras de negócio e autorização permanecem no backend. Evitar duplicação de regras em JavaScript.

### 2.4 / Q07 | PostgreSQL
PostgreSQL como fonte persistente relacional, incluindo busca e fila inicial. Integridade por constraints, índices e transações; não usar serviços adicionais sem necessidade demonstrada.

### 2.5 / Q08 | Persistência
SQLAlchemy 2.x, Alembic e Psycopg 3. Modelos de persistência separados do domínio quando útil, repositórios como adaptadores, migrations revisadas e versionadas. Testes em PostgreSQL real. Não alterar esquema manualmente nem executar alterações estruturais implicitamente na inicialização.

### 2.6 / Q09 | REST e contratos
JSON via REST sob `/api/v1/`. OpenAPI gera cliente TypeScript; CI verifica deriva do contrato e incompatibilidades não previstas. Não adotar GraphQL, gRPC ou WebSocket na versão inicial sem nova decisão.

### 2.7 / Q10 | Estilização
CSS custom properties como tokens semânticos; Tailwind para composição funcional, CSS Modules para expressão artística. shadcn/ui restrito à administração. Sem biblioteca visual impondo a estética pública.

### 2.8 / Q11 | Estado e formulários
TanStack Query para estado remoto; Zustand apenas se houver estado global justificado. React Hook Form e Zod para formulários, sem substituir a validação do servidor. Filtros, ordenação e página na URL; preferências não sensíveis locais, com prioridade da URL.

### 2.9 / Q12 | Processamento assíncrono
Fila durável no PostgreSQL, worker e scheduler separados, compartilhando código do backend. Retries limitados, recuperação de tarefas abandonadas, idempotência e registro de falhas. Cache HTTP/Next.js e busca nativa do PostgreSQL. Redis, Celery e brokers externos ficam fora da V1.

### 2.10 / Q13 | Ferramentas de desenvolvimento
Backend: uv, Ruff, mypy, pytest, pytest-cov, pip-audit. Frontend: pnpm, ESLint, Prettier, TypeScript strict, Vitest, Playwright e axe-core. Lockfiles obrigatórios. Makefile com `setup`, `dev`, `lint`, `format`, `typecheck`, `test`, `test-e2e`, `migrate`, `build`, `check`; controles locais e CI devem ser equivalentes.

## 03 | Arquitetura do backend

### 3.1 / Q14 | Módulos e responsabilidades
Onze módulos de negócio e suporte. Cada um possui responsabilidade e fronteira pública, evitando acesso direto a tabelas de outro módulo. A lista abaixo é normativa quanto à responsabilidade; nomes de contratos específicos são desenho preliminar, não assinaturas congeladas.

| Módulo | Responsabilidade / interação pública esperada |
|---|---|
| Catalog | Obras, categorias, autores, gêneros, países, plataformas; consulta e manutenção do catálogo. |
| Experiences | Experiências concluídas, nota, emoções, datas, análise e reflexões; regras autorais. |
| Publishing | Rascunhos, versões públicas, publicação, ocultação, exclusão/restauração, IDs e slugs; coordena visibilidade. |
| Metadata | Consulta a provedores, procedência, sugestões e discrepâncias; usa contratos do catálogo. |
| Media | Validação, armazenamento, derivados, referências e acesso a arquivos. |
| Content | Textos do portal e manifesto; versões/visibilidade quando aplicável. |
| Identity | Proprietário, sessões, autorização e tokens de integração. |
| Audit | Eventos de auditoria de ações relevantes; trilha protegida. |
| Data Exchange | Importação, exportação e validação de pacotes; usa casos de uso dos módulos. |
| Jobs | Fila, agendamento, tentativas, estado e recuperação de tarefas. |
| Operations | Saúde, eventos operacionais, backup, restauração e alertas. |

### 3.2 / Q15 | Estrutura interna
Cada módulo organiza `domain/`, `application/`, `infrastructure/`, `presentation/`, `tests/`, `public.py` e, quando útil, `AGENTS.md`. Estrutura proporcional à complexidade. Import Linter valida as fronteiras; módulos pequenos não precisam de arquivos vazios apenas para reproduzir o modelo.

### 3.3 / Q16 | Comunicação interna
Contratos tipados síncronos para consultas/comandos necessários; eventos internos tipados para efeitos desacoplados. Não usar HTTP entre módulos do monólito, imports circulares nem acesso direto a persistência alheia. Quando a entrega confiável for necessária, persistir evento em transactional outbox junto à transação e consumir com idempotência. Eventos não substituem invariantes síncronas.

### 3.4 / Q17 | Erros e respostas
RFC 9457 Problem Details para erros HTTP, código estável, `trace_id` e tratamento centralizado. Mensagens técnicas em inglês; interface em português. Nunca expor stack traces, credenciais ou detalhes internos. Status HTTP coerente; validação, autorização, conflito e indisponibilidade distinguíveis.

### 3.5 / Q18 | Transações e consistência
Casos de uso controlam a unidade de trabalho, atomicidade, commits e rollback. Concorrência otimista onde houver edição concorrente; constraints e idempotência protegem invariantes. Publicação, identificação pública e versão precisam ser coerentes. Sequências podem ter lacunas e não reutilizam IDs. Não manter transações abertas durante chamadas externas prolongadas.

### 3.6 / Q19 | Núcleo técnico compartilhado
Configuração, conexão de banco, erros, eventos, logging, segurança técnica, clock e tipos básicos podem ser compartilhados. Nenhuma regra cultural ou dependência de módulo de negócio nesse núcleo. Evitar diretório genérico que acumule código sem proprietário.

**Contratos transversais preliminares:** Publishing consulta Experiences/Catalog e aciona Media para disponibilidade pública; Metadata entrega sugestões ao Catalog sem sobrescrever correções humanas; Data Exchange orquestra operações públicas de cada módulo; Identity fornece contexto autorizado; Audit recebe fatos de ações relevantes; Jobs entrega tarefas a manipuladores registrados. Uma falha de auditoria crítica e a semântica de entrega dos eventos devem ser especificadas antes da implementação. Nomes de métodos, schemas e grafo acíclico serão formalizados nos ADRs e testes de arquitetura.

## 04 | Arquitetura do frontend

### 4.1 / Q20 | Aplicação única e duas experiências
Next.js com grupos `(public)` e `/admin`, layouts, tokens e componentes separados; utilitários técnicos compartilhados. Administração funcional e neutra; portal expressivo e autoral. Backend é autoridade de sessão, permissão e regras, não apenas a proteção de rotas no frontend.

### 4.2 / Q21 | Renderização e cache
Home, manifesto e páginas de obras com renderização estática/revalidação quando possível; acervo com filtros e pesquisa renderizado no servidor; administração dinâmica e sem cache público. React Server Components por padrão, componentes cliente quando interatividade exigir. Invalidar cache após publicação, edição publicada, ocultação ou exclusão; impedir entrega de rascunhos e dados privados. Revogação de conteúdo público requer teste específico de caches.

### 4.3 / Q22 | Organização por funcionalidade
`app/` contém rotas e composição; `features/` reúne funcionalidades; `components/public`, `components/admin`, `components/shared`, `styles/`, `lib/` e `types/` dão suporte. ESLint controla fronteiras. Evitar componentes globais dependentes de regras locais.

### 4.4 / Q23 | Design system em três camadas
Foundation (espaçamento, tipografia, acessibilidade), tokens semânticos (superfície, texto, contraste e estados) e direção artística (brutalismo editorial inicial). Tema claro principal e escuro coerente. Sem motor de temas na V1. Corrigir na implementação o contraste de rótulos escuros, como ÁLBUM, observado no protótipo v0.2; testes automatizados e revisão visual em ambos os temas, conforme WCAG 2.2 AA. Preservar as decisões do ACV-004.

### 4.5 / Q24 | Markdown
Markdown é formato permanente do texto autoral. CodeMirror 6 no editor, Remark/Rehype e sanitização, GFM e extensões próprias documentadas/versionadas (spoilers, legendas, notas e elementos editoriais). Prévia e publicação usam o mesmo pipeline sem HTML bruto não confiável. Testar XSS, preservação do texto e renderização consistente.

### 4.6 / Q25 | Idiomas
Interface e documentação de produto em PT-BR; código, comentários, contratos, commits e logs técnicos em inglês. Centralizar textos da interface. Preservar títulos e metadados originais sem tradução automática. Internacionalização completa futura.

## 05 | Modelagem de dados

### 5.1 / Q26 | Obras e especializações
Tabela base de obras e especializações relacionais para álbuns, jogos e animes. JSONB apenas para metadados complementares, não regras fundamentais. Obra cultural e experiência pessoal são entidades distintas. Expansões e remakes seguem o ACV-003; versões/remasters não geram nova entrada por padrão.

### 5.2 / Q27 | Experiência e avaliação
Cada obra possui zero ou uma entrada de experiência; emoções N:N, reflexões 1:N e versões 1:N. Nota de 0 a 10, uma casa decimal, `NUMERIC(3,1)` com constraint de faixa. A nota expressa a primeira experiência concluída; revisitas são textuais e não geram nova nota. Rascunho pode ser incompleto; publicação valida o conjunto obrigatório.

### 5.3 / Q28 | Identidade e URLs
UUIDv4 interno; BIGINT sequencial global público atribuído na primeira publicação, imutável e nunca reutilizado. Slug canônico associado ao ID; slugs anteriores redirecionam somente quando o conteúdo estiver público. Zeros à esquerda são representação visual. Lacunas na sequência são aceitas.

### 5.4 / Q29 | Histórico e edição privada
`entries`, `entry_drafts`, `entry_versions`, `entry_slug_history` representam o desenho lógico inicial. Snapshots completos e imutáveis nos eventos de versão; autosave altera rascunho privado sem criar snapshot a cada digitação. Restaurar versão cria novo rascunho, preserva histórico e exige nova publicação. Público consulta apenas versão publicada; editar não altera publicação existente.

### 5.5 / Q30 | Entidades reutilizáveis
Categorias, gêneros, colaboradores, países, plataformas e emoções normalizados, relações N:N quando necessárias. Administração permite normalização e mesclagem com auditoria. Emoções são etiquetas livres reutilizáveis, não vocabulário obrigatório fechado.

### 5.6 / Q31 | Datas parciais
Data cultural representada por ano, mês, dia e precisão DAY/MONTH/YEAR/UNKNOWN, com campos ausentes nulos e validação de calendário e hierarquia. Não inventar dia/mês ausente. Datas culturais não têm fuso; timestamps técnicos em UTC. Exibição localizada em PT-BR.

### 5.7 / Q32 | Exclusão
Soft delete com lixeira por tempo indeterminado e restauração. Exclusão definitiva individual e confirmada pelo proprietário; preservar reserva de ID em `retired_public_ids` e auditoria mínima necessária. Remover mídia sem referências após verificação; cópias históricas expiram conforme política de backup. Não prometer remoção de cópias já baixadas por terceiros.

### 5.8 / Q33 | Procedência de metadados
Procedência por campo: provedor, identificador externo, momento de consulta e resposta original quando permitido. Correção humana tem precedência; divergências exigem revisão. Não inventar metadados ou usar LLM para preenchimento. Preservar restrições de licença, retenção e atribuição.

### 5.9 / Q34 | Pesquisa
PostgreSQL full-text search, pg_trgm, unaccent e índices GIN/B-tree adequados. Busca por títulos, aliases e autores com tolerância a acentos e similaridade. Relevância: título exato, parcial, alternativo, autor e similaridade; sem busca, ordenação padrão A–Z. Filtros/paginação conforme ERS; sem embeddings ou IA. Validar a estratégia de indexação por plano de execução e testes.

### 5.10 / Q35 | Modelo formal
Modelos conceitual, lógico e físico, DBML versionado e dicionário de dados. Alembic é fonte operacional do esquema implementado; CI verifica deriva e migrations. Nomes de tabelas e cardinalidades apresentados são base lógica, não DDL executável. O detalhamento de campos, índices e constraints integra as especificações de implementação.

## 06 | API e integrações

### 6.1 / Q36 | Superfícies HTTP
`/api/v1/public/`: leitura anônima e somente registros publicados. `/api/v1/admin/`: sessão do proprietário, administração. `/api/v1/integrations/`: credenciais com escopos explícitos. Casos de uso compartilhados e autorização no backend em cada operação. Documentação interativa restrita a ambiente de desenvolvimento ou administração. Publicação exclusivamente pelo proprietário.

### 6.2 / Q37 | Provedores de metadados
Portas e adaptadores independentes para fontes externas. Candidatos não definitivos: MusicBrainz/Discogs (álbuns), IGDB/RAWG (jogos), AniList/Jikan (animes). Seleção depende de termos, licença de mídia, limites, custos e disponibilidade. Consulta sob demanda, timeout, retries com limites e rate limit; fallback manual. Não fazer chamadas externas diretamente da interface pública.

### 6.3 / Q38 | CLI
Python Typer como cliente da API, sem acesso direto ao banco. Modo humano e não interativo, saída JSON e códigos de retorno consistentes, autenticação e escopos. Publicação via CLI somente mediante autorização explícita do proprietário e mecanismo seguro que preserve a distinção entre proprietário e integração; contrato será detalhado na especificação. Exportações JSON, CSV, Markdown e ZIP conforme ERS; importação JSON validada.

### 6.4 / Q39 | Integrações programáticas
Credenciais individuais revogáveis, com escopo, expiração e auditoria. Integrações podem consultar, obter metadados autênticos e preparar rascunhos/classificações conforme permissão; não podem escrever a análise pessoal, inventar informações/capas, publicar ou excluir definitivamente. MCP, Telegram e agentes pessoais são extensões futuras, não dependências da V1.

## 07 | Segurança e autenticação

### 7.1 / Q40 | Identidade do proprietário
Autenticação própria de um único usuário, sem cadastro público. Senha Argon2id, sessão opaca persistida em PostgreSQL, cookies HttpOnly/Secure/SameSite, proteção CSRF e verificação de origem, rate limit e revogação imediata. Bootstrap seguro sem senha padrão; tokens externos separados. MFA, VPN e alternativas de isolamento administrativo ficam para evolução; sem OAuth/SSO na V1.

### 7.2 / Q41 | Autorização mínima
Três perfis: Owner (proprietário da aplicação, não root do sistema operacional), Integration (escopos explícitos) e Public (anônimo). Sem RBAC complexo. Somente Owner escreve conteúdo pessoal, publica, exclui definitivamente e administra backups, auditoria e credenciais. Autorizar no servidor, negar por padrão e testar acessos cruzados.

### 7.3 / Q42 | Defesa em profundidade proporcional
Somente proxy exposto, HTTPS, rate limit, proteção CSRF/XSS/injeção SQL, headers de segurança, expiração por inatividade e trilha de auditoria. Cookies e conteúdo privado não passam por cache público. MFA, acesso privado via VPN/Tailscale e alertas avançados podem ser adotados no futuro. Não instalar WAF/SIEM/Keycloak sem necessidade demonstrada. Definir parâmetros de sessão, limites e política de headers em especificação e testes.

### 7.4 / Q43 | Segredos e isolamento
Segredos de produção em arquivos protegidos montados como Compose secrets, sem supor criptografia em repouso automática. `.env` local ignorado pelo Git, `.env.example` sem valores secretos. Tokens persistidos como hash apropriado, Gitleaks no CI, credenciais limitadas e rotacionáveis. Agentes utilizam dados e credenciais fictícios em ambientes isolados, sem acesso à produção.

## 08 | Armazenamento e mídias

### 8.1 / Q44 | Armazenamento local persistente
Volumes persistentes por meio de porta de armazenamento; metadados/referências no PostgreSQL, binários fora dele. SHA-256 para deduplicação, separação de arquivos privados e públicos, backup consistente e possibilidade futura de adaptador S3/CDN. Sem MinIO na V1.

### 8.2 / Q45 | Processamento e autenticidade
Pillow para validar conteúdo real, tamanho, formato e dimensões. Preservar original quando permitido, gerar derivados proporcionais e WebP/compressão adequada, sem recortar, recolorir, criar capas artificiais ou substituir imagem por obra inventada. Ausência de imagem implica apresentação textual, conforme ACV-004. Validar limites contra arquivos maliciosos e licenças antes de armazenar.

### 8.3 / Q46 | Entrega e revogação
Nginx entrega mídias efetivamente públicas; arquivos privados passam por autorização FastAPI. HTTP cache, identificador de conteúdo, lazy loading, dimensões responsivas e alt text. Mitigar hotlinking sem depender dele para autorização. Ocultar/excluir entrada revoga acesso à mídia quando não houver outra publicação que a referencie; invalidar caches aplicáveis. Cópias previamente baixadas não podem ser revogadas. O mecanismo concreto de exposição/revogação e cache deve ser validado antes de produção.

## 09 | Infraestrutura e containerização

### 9.1 / Q47 | Docker Compose
Seis serviços: proxy Nginx (80/443 externos), frontend (3000 interno), backend (8000 interno), worker, scheduler e PostgreSQL (5432 interno). Backend, worker e scheduler usam a mesma imagem com comandos distintos. Builds multi-stage, usuários não-root quando tecnicamente aplicável, health checks, restart policy, recursos, redes privadas e volumes persistentes. Sem Kubernetes ou Swarm.

### 9.2 / Q48 | Nginx e TLS
Nginx oficial escolhido pelo proprietário; HTTPS com Let's Encrypt/Certbot, renovação automatizada e reload validado. Roteamento sob um domínio, compressão, headers e rate limit. Certbot é ferramenta auxiliar de emissão/renovação, não um sétimo serviço obrigatório permanente. Agendamento e desafio ACME serão definidos em runbook.

### 9.3 / Q49 | Ambientes
Desenvolvimento, teste e produção com configurações, credenciais, bancos e volumes segregados. Sem staging permanente na V1; ambiente temporário quando necessário. Agentes não acessam dados ou segredos de produção. Testes e migrations devem usar ambiente isolado.

### 9.4 / Q50 | Linux e portabilidade
Linux é plataforma oficial de desenvolvimento e produção. Docker Compose e configuração declarativa tornam hospedagem substituível; distribuição e provedor ficam para decisão posterior. Dimensionamento preliminar mínimo 2 vCPU, 4 GB RAM e 40 GB SSD; referência recomendada 4 vCPU, 8 GB RAM e 80 GB SSD, a confirmar por testes de carga, crescimento de mídia e retenção. Não são requisitos de desempenho medidos.

## 10 | CI/CD e versionamento

### 10.1 / Q51 | Git e branches
GitHub privado inicialmente; Trunk-Based Development, `main` protegida, branches curtas `feat/`, `fix/`, `refactor/`, `docs/`, `chore/`. PR com verificações e revisão humana, Conventional Commits em inglês, squash merge, SemVer e Git worktrees para isolamento de agentes. Sem branch `develop` ou GitFlow. A implementação da proteção depende do plano e das permissões disponíveis; em projeto solo, não confundir autorização do proprietário com aprovação formal do próprio PR. Proibir bypass por agentes e documentar controle efetivo.

### 10.2 / Q52 | Integração contínua
GitHub Actions com runners hospedados inicialmente, cache e execução seletiva por impacto sem omitir validação transversal. Workflows `ci.yaml`, `backend.yaml`, `frontend.yaml`, `security.yaml`, `release.yaml`, `deploy.yaml` e template de PR. Gates: zero erros de lint, tipagem e arquitetura; testes obrigatórios aprovados; cobertura mínima 80% do núcleo de negócio; zero vulnerabilidades críticas conhecidas e segredos expostos; contratos compatíveis ou mudança autorizada; build aprovado. Incluir migrations, PostgreSQL real, E2E, acessibilidade e análise de dependências. Agentes não reduzem gates para obter aprovação. PR não recebe segredos de produção.

### 10.3 / Q53 | Entrega e implantação
GitHub Actions prepara release versionada e changelog, imagens imutáveis verificadas com Trivy e publicadas no GHCR. Não usar `latest` nem compilar em produção. Fixar versão e, preferencialmente, digest no manifesto de release; manter versões anteriores. Deploy autorizado pelo Owner, via SSH com credencial restrita, Bash e Docker Compose; bloquear concorrência, backup preventivo, pull, migrations revisadas, atualização, health checks e smoke tests. Registrar execução e resultado. Falha exige plano de recuperação; rollback de imagem não desfaz migration incompatível, e restauração de banco pode perder gravações posteriores. Definir janela e decisão explícita de recuperação antes da mudança.

## 11 | Observabilidade e recuperação

### 11.1 / Q54 | Observabilidade nativa
Structlog no backend, Pino no frontend, logs estruturados JSON com severidade e identificadores de rastreamento. Docker logging com rotação; OpenTelemetry quando necessário. Health endpoints, métricas de disponibilidade, latência, falhas e recursos, histórico de eventos operacionais no PostgreSQL e alertas internos. Dashboard mostra Nginx, frontend, backend, PostgreSQL, worker, scheduler, armazenamento e backup. Nunca registrar tokens, senhas ou conteúdo privado. Prometheus, Grafana, Loki, Telegram e monitoramento externo ficam para evolução; alertas internos não detectam necessariamente indisponibilidade total do próprio servidor.

### 11.2 / Q55 | Backup e recuperação
Objetivo 3-2-1: três cópias incluindo dados originais, dois meios independentes, uma cópia fora da infraestrutura principal. `pg_dump`/`pg_restore` para banco, Restic criptografado e deduplicado para banco exportado, mídias e configurações necessárias, scheduler e verificação de integridade SHA-256. Retenção: 7 diários, 4 semanais, 12 mensais; backup pré-deploy conforme política de releases. Cópia local não substitui cópia externa. RPO 24 h condicionado a backups bem-sucedidos; RTO 4 h como meta inicial sujeita a teste. Restauração mensal isolada com banco e mídias consistentes; guardar credenciais/chaves de recuperação fora do servidor. Destino externo e mecanismo de consistência entre dump e mídias a definir e testar.

### 11.3 / Q56 | Manutenção contínua
Renovate para atualizações, Dependabot Alerts para avisos e Trivy para imagens. Priorizar versões estáveis suportadas; major requer avaliação individual. Atualizações passam por PR, testes, revisão e implantação autorizada. Periodicidade: vulnerabilidades diária, dependências semanal, restauração mensal, dívida técnica trimestral, arquitetura anual; correção crítica com prioridade imediata. Runbooks e ADRs versionados. Não atualizar apenas por novidade; registrar justificativa e impacto.

## 12 | Padrões de engenharia

### 12.1 / Q57 | Hierarquia de governança
Constituição (`CONSTITUTION.md`), ADRs (`docs/adr/`), especificações (`specs/`), instruções globais e locais (`AGENTS.md`), planejamento (`plan.md`, `tasks.md`), código/testes. Níveis inferiores complementam, não revogam os superiores; conflito é sinalizado ao proprietário, sem alteração unilateral. SDD e ECC adaptados ao projeto; alterações arquiteturais e de requisitos exigem aprovação. Nenhum agente implementa funcionalidade sem especificação correspondente.

### 12.2 / Q58 | Qualidade do código
SOLID, KISS, DRY, YAGNI, composição sobre herança, fail fast e explicitude. Inglês no código e comentários; explicar o porquê. Linhas até 100 caracteres, funções preferencialmente até 50 linhas, arquivos até 300 e complexidade ciclomática preferencialmente até 10. Tais limites orientam qualidade, sem fragmentação artificial; exceções justificadas. Tipagem rigorosa, evitar duplicação e código morto; dependências justificadas e aprovadas. Cobertura mínima 80% no núcleo, sem substituir critérios de aceitação.

### 12.3 / Q59 | Testes com integridade
SDD + TDD (RED: falhar pelo motivo correto, GREEN: implementar, REFACTOR: melhorar) e BDD para cenários críticos. Unitários (pytest/Vitest), integração com PostgreSQL real (Testcontainers), E2E (Playwright), axe-core, OpenAPI, Import Linter/ESLint e screenshots de regressão visual. Cobrir sucesso, falha, limites, segurança, concorrência e regras de negócio críticas. Mocks apenas quando úteis, sem substituir integrações reais. Proibido inventar testes para aumentar cobertura, assertions irrelevantes, ignorar falhas, excluir código sem justificativa ou modificar testes para mascarar defeitos. Experimentos artísticos admitem validação visual em vez de TDD artificial. Mutation testing seletivo com Mutmut e Stryker foi proposto como reforço, sem limiar obrigatório aprovado; validar viabilidade antes de tornar gate. Cobertura de linhas não comprova qualidade nem correção.

### 12.4 / Q60 | Fluxo dos agentes
Specification → Planning → Testing → Implementation → Independent Review → Validation → Human Approval. Agente revisor distinto do implementador sempre que possível; nenhum agente aprova a própria implementação. Revisar código, qualidade dos testes e conformidade com requisitos. Se revisão independente não estiver disponível, registrar impedimento e obter decisão humana; não declarar conclusão sem satisfazer DoD. `make check` e evidências reais antes de PR.

### 12.5 / Q61 | Especializações
Papéis reutilizáveis, não onze processos simultâneos obrigatórios: Architect (fronteiras/impactos), Planner (tarefas/dependências), Backend Engineer (Python/API), Frontend Engineer (Next/TS), UI/UX Engineer (arte/acessibilidade), Database Engineer (modelo/migrations), QA Engineer (testes/regressões), Security Reviewer (ameaças), Code Reviewer (qualidade), DevOps Engineer (infra/CI) e Documentation Engineer (ADRs/rastreabilidade). Implementar, testar, corrigir bugs e refatorar localmente dentro do escopo; contratos públicos, dependências, arquitetura e produção exigem aprovação. Sem agentes redundantes para simular equipe.

### 12.6 / Q62 | Definition of Done
Uma tarefa concluída satisfaz especificação e critérios de aceitação; implementação completa sem placeholders, TODOs substituindo requisitos ou funções simuladas; testes relevantes executados; lint, tipagem e arquitetura aprovados; segurança e regressão verificadas; documentação atualizada; revisão independente; evidências reais e aprovação humana. Teste não executado, erro conhecido, dependência indisponível ou entrega parcial deve ser explicitado. Adiamento ou exceção requer aprovação e registro. Não fabricar cobertura, logs ou resultados.

### 12.7 / Q63 | Rastreabilidade
Requisito → especificação → ADR quando aplicável → tarefa → código → testes → PR → release. `README.md`, `CONSTITUTION.md`, `AGENTS.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, `SECURITY.md`, `docs/adr/`, `docs/runbooks/`, `docs/architecture/`, `specs/`, OpenAPI e DBML mantidos junto ao código no mesmo PR quando aplicável. O repositório é fonte oficial de conhecimento, não conversas externas. Evitar redundância e documentação desatualizada.

## 13 | Rastreabilidade com a ERS v1.1

Matriz de agrupamento inicial, não substitui a matriz requisito a requisito do ACV-003. Cada especificação de implementação deverá referenciar IDs RF/RN/RNF, critérios CA e as decisões Q aplicáveis. Evidências ainda não executadas.

| Requisitos ERS | Decisões principais | Evidência esperada |
|---|---|---|
| RF-001 a 006, 021 a 023 | Q14, Q26–31, Q33 | Modelo, constraints, casos de uso e testes de experiência |
| RF-007 a 013, 024; RN-069 | Q18, Q21, Q28–29, Q32, Q46 | Publicação atômica, privacidade, histórico e revogação |
| RF-014 a 018 | Q24, Q44–46 | Testes de arquivos, Markdown, sanitização e mídia |
| RF-019 a 020 | Q14, Q36–39 | Importação e exportação validadas |
| RF-025 a 030 | Q09, Q11, Q21, Q34 | Busca, filtros, paginação e preferências |
| RF-031 a 036, 042 a 044 | Q20–25, Q36, Q38–43, Q54 | Jornadas administrativas e testes de autorização |
| RF-037 a 041 | Q12, Q33, Q37, Q39 | Adaptadores, procedência e falhas externas |
| RNF-001 a 004 | Q01–13, Q34, Q47–50 | Build portátil, carga e dimensionamento |
| RNF-005 a 016 | Q47–56 | Restauração, retenção, health e incidentes |
| RNF-017 a 025 | Q01–03, Q25, Q51–63 | CI, governança, código e testes |
| RNF-026 a 035; RN-067 a 069 | Q20–25, Q40–46, Q59 | Privacidade, acessibilidade, SEO, visual e movimento |

## 14 | Pendências e critérios de passagem

| Item | Tratamento necessário antes da implementação ou produção |
|---|---|
| P01 / Stack | Fixar versões compatíveis, lockfiles e baseline ECC; validar suporte e licenças. |
| P02 / Contratos | Elaborar ADRs, grafo de dependências, OpenAPI, DBML, migrations e matriz de autorização. |
| P03 / Metadados | Selecionar fontes após validação de termos, quotas, licença, custos e atribuição. |
| P04 / Segurança | Definir bootstrap, parâmetros Argon2id/sessão, limites de requisições, credenciais SSH e segredos. |
| P05 / Cache e mídia | Definir exposição pública, revogação, consistência entre versões e referências; provar ausência de acesso a privados. |
| P06 / Infraestrutura | Escolher distribuição, provedor, domínio, dimensionamento e renovar TLS em teste. |
| P07 / Backup | Escolher destino independente, retenção pré-deploy, estratégia de consistência e testar RPO/RTO. |
| P08 / CI/CD | Confirmar recursos do plano GitHub, proteção da main e autorização efetiva do Owner em projeto solo; configurar sem bypass de agentes. |
| P09 / Qualidade | Delimitar medição do núcleo, selecionar testes críticos e avaliar mutation testing seletivo. Corrigir contraste no tema escuro. |
| P10 / Operação | Definir thresholds, retenção de logs, runbooks e smoke tests; avaliar monitoramento externo após V1. |

**Critério de encerramento documental:** as 63 decisões estão aprovadas pelo proprietário. Os diagramas e contratos conceituais são representações derivadas, não implementação validada. Nenhum código, teste de carga, pipeline, migration, deploy ou restauração foi executado como parte desta consolidação. O ACV-006 deverá decompor a arquitetura em épicos, especificações, tarefas, dependências e critérios de aceitação, preservando rastreabilidade e registrando pendências no momento apropriado.

## 15 | Diagramas conceituais

Os diagramas são representações conceituais derivadas das decisões aprovadas, não contratos executáveis. O modelo de dados não inclui todas as entidades nem todos os vínculos; o DBML será formalizado no desenvolvimento.

### Contexto e fronteiras

```mermaid
flowchart TD
  V[Visitante anônimo] --> N[Nginx / HTTPS]
  O[Proprietário] --> N
  I[Integração autorizada / CLI] --> N
  N --> F[Next.js: portal e admin]
  N --> B[FastAPI: API v1]
  F --> B
  B --> P[(PostgreSQL)]
  B --> M[(Mídias locais)]
  B -. sob demanda .-> E[Provedores de metadados]
```

### Camadas e direção de dependências

```mermaid
flowchart LR
  P[Presentation] --> A[Application]
  A --> D[Domain]
  I[Infrastructure] --> A
  I --> D
  C[Composition root] --> P
  C --> I
```

### Modelo conceitual de dados (recorte)

```mermaid
erDiagram
  WORK ||--o| ENTRY : experience
  WORK ||--o| ALBUM : subtype
  WORK ||--o| GAME : subtype
  WORK ||--o| ANIME : subtype
  ENTRY ||--o| ENTRY_DRAFT : edits
  ENTRY ||--o{ ENTRY_VERSION : history
  ENTRY ||--o{ REVISIT : reflection
  ENTRY }o--o{ EMOTION : tagged
  ENTRY ||--o{ SLUG_HISTORY : redirects
```

### Implantação inicial em Linux / Docker Compose

```mermaid
flowchart TD
  Internet --> N[Nginx 80/443]
  subgraph Host[Linux / Compose]
    N --> F[Frontend 3000]
    N --> B[Backend 8000]
    F --> B
    B --> P[(PostgreSQL 5432)]
    W[Worker] --> P
    S[Scheduler] --> P
    B --> M[(Volumes de mídia)]
    W --> M
    N --> M
  end
  P -. backup .-> R[Restic / destino externo]
  M -. backup .-> R
```

### Integração, entrega e autorização

```mermaid
flowchart TD
  T[Spec / implementação / testes] --> PR[Pull Request]
  PR --> CI[CI e revisão independente]
  CI -->|Falha| T
  CI -->|Sucesso + aprovação humana| MAIN[main]
  MAIN --> R[Release / GHCR]
  R --> A[Autorização do Owner]
  A --> D[Backup / migration / Compose]
  D --> H[Health + smoke tests]
  H -->|Falha| REC[Recuperação planejada]
  H -->|Sucesso| OK[Operacional]
```
