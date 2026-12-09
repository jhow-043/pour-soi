> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

# ACV-008 | Implantação e Operação

POUR-SOI · ENGENHARIA DE SOFTWARE

**Versão:** 1.0 | 08/12/2026

**Proprietário:** Proprietário

**Estado:** 16 decisões aprovadas; implantação e validações operacionais pendentes.

**Diretório lógico:** `07_Operacao/`

## Finalidade e controle documental
Estabelecer a operação sustentável, segura e reproduzível do Pour-soi, desde a execução local até a eventual publicação em uma VPS. A aplicação permanecerá independente do fornecedor de hospedagem, com soberania dos dados culturais e autorização humana para decisões estruturais, contratações e implantação pública.

| Referência | Aplicação |
|---|---|
| ACV-003 v1.1 | Requisitos e critérios de aceitação. |
| ACV-004 v1.0 | Identidade artística e experiência de manutenção. |
| ACV-005 v1.0 | Arquitetura, segurança, CI/CD, observabilidade e backup. |
| ACV-006 v1.0 | M00–M08, governança e backlog de 27 tarefas do M00. |
| ACV-007 v1.0 | Qualidade, recuperação e Release Quality Gate. |

### Organização
| Seção | Decisões |
|---|---|
| 01–02 | Hospedagem, dimensionamento, sistema operacional, rede e segurança (Q01–Q05). |
| 03–04 | Armazenamento, backup, provisionamento e deploy (Q06–Q09). |
| 05–06 | Monitoramento, alertas, manutenção e incidentes (Q10–Q13). |
| 07–08 | Custos, lançamento e independência tecnológica (Q14–Q16). |
| Anexos A–B | Complementos ao M00 e registros operacionais. |

As 16 decisões foram aprovadas na entrevista. Os anexos são propostas de operacionalização e não constituem alterações silenciosas dos documentos anteriores. Não houve contratação, implantação, configuração de servidor ou execução de testes nesta etapa.

## 01 | Hospedagem e infraestrutura
### 1.1 / Q01 | Estratégia de hospedagem
A aplicação começará no computador do proprietário, para desenvolvimento, testes e uso pessoal. A publicação poderá ser adiada por tempo indeterminado. A opção preferencial futura é uma VPS Linux autogerenciada, com Nginx, Next.js, FastAPI, worker, scheduler e PostgreSQL em Docker Compose, além de armazenamento persistente e cópias externas.

| Fase | Entrega |
|---|---|
| Local | Desenvolvimento e uso pessoal; sem contratação de hospedagem. |
| Homologação | Medir CPU, RAM, disco e capacidade; ensaiar migração. |
| Pública | VPS preferencial, domínio, TLS e backups externos após autorização. |

Não adotar banco gerenciado, Kubernetes ou arquitetura distribuída inicialmente. O servidor único representa ponto único de falha; backups e recuperação mitigam a perda de dados, mas não eliminam a indisponibilidade.
### 1.2 / Q02 | Dimensionamento
| Recurso | Mínimo estimado | Recomendado inicial |
|---|---|---|
| CPU | 2 vCPU | 4 vCPU |
| RAM | 4 GB | 8 GB |
| SSD | 40 GB | 80 GB |
| Arquitetura | x86-64 | x86-64 |

Valores de referência, não requisitos de compra. Dimensionar após medir a aplicação sob os cenários do ACV-007, incluindo banco, mídia, backups temporários e margem de crescimento. Agentes, builds e ferramentas pesadas de engenharia permanecem fora da VPS de produção.
### 1.3 / Q03 | Sistema operacional
Debian Stable é a distribuição preferencial de produção; Ubuntu Server LTS e outras distribuições Linux compatíveis são alternativas. Fedora permanece opção de desenvolvimento local. Escolher a versão suportada no momento da implantação.

Instalação mínima sem GUI, Docker Engine e Compose, SSH por chave, firewall restritivo, atualização de segurança e sincronização NTP. Dependências da aplicação permanecem nos containers. Provisionamento reproduzível com Ansible (Q08); não depender de configurações manuais da máquina original.

## 02 | Rede e domínio
### 2.1 / Q04 | Domínio, DNS e HTTPS
| Componente | Política |
|---|---|
| Domínio | Próprio, adquirido somente quando houver decisão de publicar. |
| DNS | Cloudflare, plano gratuito preferencial, modo DNS Only inicialmente. |
| TLS | Let's Encrypt, renovação automatizada com Certbot e reload do Nginx. |
| DNSSEC | Habilitar quando suportado pelo registrador e DNS. |
| CDN | Opcional, sem dependência obrigatória. |
| Local | localhost; acesso restrito à máquina salvo autorização. |

Fluxo público: DNS resolve o domínio para o endereço da VPS; o navegador conecta ao Nginx via HTTPS. O DNS não atua como proxy HTTP no modo DNS Only. O Nginx encaminha requisições às aplicações pela rede interna Docker. Validar renovação, redirecionamento HTTP e configuração TLS antes da exposição pública.
### 2.2 / Q05 | Segurança e hardening
| Porta / controle | Política |
|---|---|
| 80 e 443/TCP | Únicas portas públicas de aplicação; HTTP redirecionado a HTTPS, exceto validação ACME quando necessária. |
| 22/TCP | SSH administrativo restrito a origens autorizadas; chave, sem senha e sem login remoto root. |
| 5432, 8000, 3000/TCP | PostgreSQL, FastAPI e Next.js sem publicação direta na internet. |
| Firewall | nftables e firewall do provedor, quando disponível; validar regras Docker e IPv4/IPv6. |
| Fail2ban | Proteção complementar; não substitui autenticação por chave. |
| Containers | Menor privilégio, não-root quando suportado; sem Docker Socket para aplicação/agentes. |
| Host | Atualizações de segurança automatizadas e monitoradas; serviços desnecessários desabilitados. |

Aplicar scripts/playbooks versionados e verificar portas externamente após provisionamento e mudanças. Restringir credenciais de implantação a operações autorizadas; agentes não recebem acesso à produção. Antes de restringir SSH, verificar acesso alternativo de recuperação para não bloquear o proprietário. Em desenvolvimento, separar redes, portas, volumes e credenciais por worktree.

## 03 | Armazenamento e backup
### 3.1 / Q06 | Organização persistente
Estrutura de referência para produção (caminhos parametrizáveis em desenvolvimento):

```text
/opt/pour-soi/
  deploy/ (compose.yaml, nginx/)
  config/
  secrets/
  scripts/
/srv/pour-soi/
  postgres/
  media/ (originals/, derivatives/, private/)
  backups/
```

Containers substituíveis; volumes persistentes separados. PostgreSQL em armazenamento local dedicado logicamente; originais preservados, derivados regeneráveis quando possível, mídias privadas protegidas. Segredos com permissões restritivas e fora do Git. Logs rotacionados. Backups em diretório dedicado não equivalem a cópia fisicamente independente.

| Ocupação de disco | Tratamento |
|---|---|
| 70% | Atenção preventiva. |
| 85% | Alerta e análise de expansão. |
| 95% | Crítico; proteger operações de escrita e intervir. |

Nunca excluir automaticamente dados culturais ou originais para liberar espaço. Limpar somente temporários elegíveis e logs conforme política.
### 3.2 / Q07 | Destinos e automação dos backups
Restic com criptografia antes do envio e destino externo preferencialmente compatível com S3. Localmente: dados originais no PC, cópia em disco independente e cópia externa. Na VPS: dados originais no servidor, cópia independente no PC e armazenamento externo. B2, R2, Amazon S3 ou SFTP são candidatos; nenhum fornecedor contratado.

Política ACV-005: pg_dump/pg_restore, 7 diários, 4 semanais, 12 mensais e backup pré-deploy. ACV-007: RPO 24 h, RTO inicial 4 h, verificação pós-backup, restauração mensal, recuperação externa trimestral e servidor limpo semestralmente. Validar coerência entre banco e mídia; segredos de recuperação fora do servidor, credenciais exclusivas, proteção contra exclusão indevida e testes de restore. Não declarar 3-2-1 atendida sem meios independentes e cópia externa efetiva.

## 04 | Implantação
### 4.1 / Q08 | Provisionamento automatizado
Ansible oficial, playbooks idempotentes e versionados, validados no M00 em VM Linux descartável. Terraform fica para evolução justificada. Ansible Vault poderá proteger variáveis sensíveis; não versionar chaves de descriptografia ou credenciais abertas.

| Caminho de referência | Responsabilidade |
|---|---|
| `infra/ansible/inventories/` | Inventários de teste e produção parametrizados. |
| `infra/ansible/playbooks/` | Provisionamento, validação e configuração. |
| `infra/ansible/roles/` | common, hardening, docker, firewall, backup, monitoring. |
| `infra/compose/`, `infra/nginx/` | Serviços, rede, proxy e volumes. |
| `infra/scripts/` | Operações específicas e verificações. |

Validar instalação em VM limpa, segunda execução idempotente, acesso SSH, portas e persistência. Não aplicar hardening automaticamente ao computador pessoal; ensaiar em VM isolada.
### 4.2 / Q09 | Deploy e rollback
Atualização controlada dos containers (não pressupõe rolling update sem indisponibilidade). Aceitar breve janela planejada, com página de manutenção coerente com a identidade visual. Sem Blue-Green/Canary inicialmente.

| Passo | Controle |
|---|---|
| 1. Autorizar e pré-validar | Release homologada por digest, espaço, configurações, bloqueio de deploy concorrente. |
| 2. Preservar | Backup preventivo verificável e versão anterior disponível. |
| 3. Suspender quando necessário | Modo manutenção e quiescência de operações incompatíveis. |
| 4. Atualizar | Migrations avaliadas e imagens versionadas, sem build no servidor. |
| 5. Validar | Health checks, smoke tests e integridade antes de liberar acesso. |
| 6. Concluir ou recuperar | Registrar sucesso ou rollback seguro; preservar evidências. |

Priorizar migrations compatíveis com versão anterior. Rollback automatizado somente quando esquema e dados permanecem compatíveis. Se não forem, manter contenção e solicitar autorização para restauração do banco, avaliando perda de alterações posteriores ao backup. Nunca restaurar dados de produção automaticamente sem aprovação humana.

## 05 | Monitoramento operacional
### 5.1 / Q10 | Indicadores e limites iniciais
| Indicador | Alerta | Crítico |
|---|---|---|
| CPU sustentada por 10 min | 80% | 95% |
| Memória RAM | 80% | 95% |
| Armazenamento | 85% | 95% |
| Conexões PostgreSQL | 70% | 90% |
| Validade TLS restante | 15 dias | 7 dias |
| Idade do último backup válido | 24 h | 48 h |
| Serviço indisponível | 1 min | 5 min |

Atenção de disco a 70% permanece conforme Q06. Um backup com idade acima de 24 h já viola a meta de RPO; não aguardar 48 h para investigar. Os limiares são configuráveis e serão calibrados durante homologação. A coleta deve indicar ausência de dados em vez de representar métricas indisponíveis como zero ou saudável.

Painel administrativo com estado do Nginx, frontend, backend, PostgreSQL, worker, scheduler e armazenamento; CPU, RAM, conexões, último backup válido e validade de TLS. Histórico operacional limitado, logs estruturados com correlação, sem dados sensíveis. Não instalar inicialmente uma stack dedicada de monitoramento.
### 5.2 / Q11 | Alertas e notificações
| Severidade | Ação |
|---|---|
| Informativo | Histórico operacional. |
| Alerta | Notificação administrativa e investigação conforme impacto. |
| Crítico | Notificação imediata por canal externo configurado. |

Painel e logs desde a v1.0/M00, respectivamente; preparar interface de notificação sem implementar todos os canais. Telegram futuro, e-mail opcional. Monitoramento externo de disponibilidade obrigatório na publicação (UptimeRobot é candidato, não contratação). Configurar e validar pelo menos um canal externo capaz de avisar o proprietário antes da publicação; se indisponível localmente, registrar limitação. O monitor externo deve detectar queda total, pois a aplicação não consegue avisar durante sua própria indisponibilidade.

Deduplicar por incidente, controlar recorrência e notificar recuperação. Validar falha de envio, não expor dados privados em mensagens e evitar alertas repetitivos de picos transitórios.

## 06 | Manutenção
### 6.1 / Q12 | Rotinas e responsabilidades
| Rotina | Frequência |
|---|---|
| Health checks / coleta de recursos | Contínua / a cada minuto. |
| Backup / verificação | Diário / após cada execução. |
| Logs e certificados | Rotação automática; verificação TLS diária e renovação automática. |
| Vulnerabilidades / dependências | Diária / semanal. |
| Restauração de banco e mídias | Mensal. |
| Recuperação por backup externo | Trimestral (ACV-007). |
| Revisão de capacidade | Trimestral. |
| Recuperação integral / revisão de infraestrutura | Semestral / anual. |

Scheduler para atividades internas; systemd timers para rotinas do host independentes da disponibilidade da aplicação, inclusive backup. Definir um único responsável por cada rotina para evitar duplicidade. Registrar execução, saída, duração, falhas, concorrência e alertas. Preparar M00 com credenciais fictícias. Automatizar verificações, backups, rotação, renovação e temporários; manter autorização humana para releases, mudanças estruturais/de segurança, restauração de produção, exclusão definitiva e expansão.
### 6.2 / Q13 | Incidentes e runbooks
Fluxo: detectar → diagnosticar → conter → recuperar → validar → registrar causa raiz e ações preventivas. Preservar evidências; agentes auxiliam diagnóstico, sem operações destrutivas não autorizadas.

| ID | Procedimento em `docs/runbooks/` |
|---|---|
| RB-001 / 002 | Inicialização e parada / diagnóstico de indisponibilidade. |
| RB-003 / 004 | Recuperação do PostgreSQL / recuperação de mídias. |
| RB-005 / 006 | Restore completo / implantação de nova versão. |
| RB-007 / 008 | Rollback / renovação de certificados. |
| RB-009 / 010 | Armazenamento insuficiente / comprometimento de credenciais. |
| RB-011 / 012 | Migração de servidor / recuperação de tarefas assíncronas. |

Runbooks versionados, com pré-condições, comandos testados, limites de autoridade, evidência, critérios de sucesso e caminho de recuperação. Incidentes relevantes exigem post-mortem sem ocultar falhas. Não considerar procedimentos validados até execução prática em ambiente autorizado.

## 07 | Custos e sustentabilidade
### 7.1 / Q14 | Política financeira e crescimento
O Pour-soi é pessoal, cultural e não comercial. Priorizar software livre, recursos gratuitos e custos recorrentes previsíveis. Não contratar serviço, habilitar recurso pago ou aumentar limite de consumo sem autorização do proprietário.

| Componente | Estratégia de custo |
|---|---|
| Hospedagem inicial | PC pessoal, sem contratação; energia e recursos locais não são custo zero. |
| Hospedagem pública | VPS escolhida após medições e comparação de preços reais. |
| Domínio | Custo de registro e renovação a confirmar. |
| DNS / TLS | Cloudflare gratuito preferencial / Let's Encrypt. |
| Backups | Custo por volume, operações e transferências conforme fornecedor. |
| Banco / runtime | PostgreSQL e componentes autogerenciados. |
| Monitoramento / metadados | Priorizar opções gratuitas e uso controlado. |
| Ferramentas de engenharia | Considerar planos GitHub, CI, agentes e registry separadamente. |

### Registro e governança
Manter `docs/operations/COSTS.md` com fornecedor, serviço, moeda, periodicidade, valor estimado, valor real, renovação, limites e autorização. Não inventar valores: orçamento e teto serão definidos com o proprietário quando houver escolha de fornecedor.

Crescimento por necessidade comprovada: primeiro uso local, depois VPS, domínio e backup externo; expansão vertical baseada em CPU, RAM, disco e testes; novos serviços somente com justificativa. Custos de tráfego, impostos, câmbio, restauração e saída de dados devem ser considerados antes de contratação.

A revisão trimestral de capacidade deverá cruzar o crescimento do acervo com as metas do ACV-007. Mudanças de infraestrutura passam pelos controles de arquitetura, segurança, homologação e aprovação já definidos. Não reduzir a segurança ou descartar dados para atender a um orçamento sem avaliação e autorização.

## 08 | Entrada em produção
### 8.1 / Q15 | Checklist de lançamento público
Todos os itens abaixo começam como não executados. O M08 deverá apresentar evidência de cada item, sem substituir o Release Quality Gate do ACV-007. O proprietário pode manter a aplicação local pelo tempo desejado.

| Área | Critérios de aprovação |
|---|---|
| Infraestrutura | Ansible, hardening, firewall, Docker Compose e dimensionamento validados. |
| Rede e segurança | Domínio/DNS, HTTPS, renovação TLS, portas e credenciais protegidas. |
| Aplicação | Release Quality Gate, digests homologados, migrations, health checks e smoke tests. |
| Continuidade | Backup local e externo, restauração comprovada, monitoramento externo, canal de alerta e runbooks testados. |
| Experiência cultural | Identidade artística, manifesto e conteúdo inicial aprovados pelo proprietário. |

Lançamento discreto, sem data artificial ou quantidade mínima obrigatória de obras. Importar ou restaurar o acervo local preservando IDs, versões, mídias e privacidade; validar antes de liberar acesso. Autorizar exposição pública somente após homologação técnica e artística.
### 8.2 / Q16 | Portabilidade e independência
| Componente | Garantia planejada |
|---|---|
| Banco e dados culturais | PostgreSQL, exportações JSON e CSV. |
| Análises | Markdown, preservando autoria e conteúdo. |
| Mídias | Formatos convencionais e arquivos exportáveis. |
| Infraestrutura | Docker Compose, Ansible, independência de provedor. |
| Backups | Restic e ferramentas abertas; recuperação testável. |
| Código e documentação | Repositório sob controle do proprietário e Markdown versionado. |
| Agentes | Substituíveis, sem dependência de IA em runtime. |

Mesmo que o desenvolvimento seja interrompido, o acervo deverá permanecer consultável e migrável sem a aplicação original. Validar exportações completas, manifesto de integridade e leitura independente, respeitando privacidade e regras da ERS. Não conceder a fornecedores controle exclusivo dos dados.

## Anexo A | Complementos propostos ao M00
Preservar os 27 IDs do ACV-006 e os complementos do Anexo B do ACV-007. A tabela abaixo propõe ampliação das tarefas, não execução ou criação de Issues. Revisar granularidade, dependências e DoR antes de iniciar; subdividir tarefas complexas sem perder rastreabilidade.

| Tarefa existente | Complemento / evidência esperada |
|---|---|
| M00-T02 / T25 | Incluir ACV-008, governança operacional, templates e validação de referências. |
| M00-T04 / T05 | Fixar Ansible e pré-requisitos; roles base, hardening, Docker, firewall, caminhos persistentes; teste em VM descartável, segunda execução idempotente. |
| M00-T16 | Validar exposição de portas e segredos, inclusive IPv4/IPv6 e regras Docker. |
| M00-T17 / T18 | Comandos operacionais e validação CI de playbooks, configurações e scripts, sem credenciais de produção. |
| M00-T20 | Provisionamento e deploy em VM limpa, modo manutenção, TLS de teste, backup preventivo e rollback por digest. |
| M00-T21 | Métricas, limites, alertas, deduplicação, recuperação, coleta de host sem Docker Socket na aplicação. |
| M00-T22 | Restic/S3 em alvo de teste autorizado, timer, retenção, verificação, restore coerente de banco/mídias e chaves separadas. |
| M00-T23 | Timers de manutenção, runbooks RB-001–012, registro de custos e incidentes; rotinas testadas conforme escopo disponível. |
| M00-T27 | Homologar fundação completa, VM, falhas, idempotência, deploy, restore e evidências; tag foundation-v1.0.0 após aprovação. |

### Dependências propostas e limites
Aresta adicional: T20 depende de T21, para validar a infraestrutura com observabilidade configurada. T20 já depende de T19/T22; T23 depende de T18/T21/T22; T27 depende de T20/T23/T26. Manter as arestas do ACV-006 e ACV-007. A ordem de execução não é a ordem numérica dos IDs.

M00 prepara e testa a fundação em ambientes isolados. M07 homologa a versão candidata; M08 valida domínio, TLS real, VPS se escolhida, backup externo real, custos e disponibilidade externa. Nada disso autoriza acesso ou contratação automática. A revisão transversal dos oito ACVs ainda deverá reconciliar os complementos antes da criação do backlog definitivo.

## Anexo B | Templates de registros operacionais
Modelos propostos para materializar no repositório. Nenhum campo representa resultado efetivo de operação.

### B.1 | Registro de implantação / rollback
| Campo | Informação mínima |
|---|---|
| Identificação | Release, commit, digests, ambiente, data e responsável. |
| Autorização | Proprietário, referência à aprovação e janela. |
| Pré-validação | Backup válido, espaço, compatibilidade de migrations, imagem anterior. |
| Execução | Comandos, códigos de saída, logs, duração e resultados. |
| Encerramento | Smoke tests, integridade, status final, rollback/restore e limitações. |

### B.2 | Registro de backup e recuperação
| Campo | Informação mínima |
|---|---|
| Backup | ID/snapshot, data, destino, escopo, integridade, idade, retenção. |
| Restore | Ambiente isolado, versão, banco/mídias, comparação, evidências. |
| Metas | RPO e RTO observados; critérios atendidos ou não atendidos. |
| Tratamento | Falhas, incidentes vinculados, autorização quando necessária. |

### B.3 | Registro de incidente e custos
| Registro | Campos mínimos |
|---|---|
| Incidente | ID, início, detecção, impacto, severidade, diagnóstico, contenção, recuperação, validação, causa raiz, ações preventivas. |
| Custo | Serviço, fornecedor, moeda, periodicidade, previsão, valor real, renovação, teto aprovado e referência de autorização. |
| Runbook | ID, objetivo, pré-condições, comandos, riscos, evidência, critério de sucesso, recuperação e data de último teste. |

### Pendências para a revisão transversal
Consolidar os complementos de qualidade e operação no backlog do M00; conferir consistência com a ERS e arquitetura; definir versões de ferramentas, ambiente de VM e permissões reais de GitHub. Domínio, provedor, custos, destino de backup e canal externo serão escolhidos quando necessários. A aprovação documental não equivale a aplicação implementada ou homologada.
