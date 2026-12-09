> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

ENGENHARIA DE SOFTWARE  /  DOCUMENTO 01

# Pour-soi

Documento de visão e termo de abertura do projeto

Acervo cultural pessoal. Um registro da existência através da experiência artística.

Histórico: v0.1 — iniciação; v0.2 — alinhamento ao ACV-002.

| Controle documental | Identificação |
| --- | --- |
| Código | ACV-001 |
| Versão | 0.2 — revisão pós-descoberta |
| Data | 06 de dezembro de 2026 |
| Responsável | Proprietário |
| Situação | Revisado; aguardando validação do proprietário |
| Nome do produto | Pour-soi |
| Referência | ACV-002 — Descoberta e definição do produto, v1.0 |

### Finalidade deste documento

Estabelecer a visão, as fronteiras do produto e o processo de engenharia. Esta revisão incorpora as decisões da descoberta (ACV-002, v1.0) e substitui a proposta inicial como referência candidata para requisitos, design, arquitetura e implementação. Não substitui as especificações detalhadas das próximas etapas.

### Princípio central

Construir um produto funcional que atenda ao proprietário, com autoria inequívoca, navegação simples e base técnica sustentável. Preservar a versão 0.1 como registro histórico da iniciação.

## 01  Visão e propósito

### Contexto e justificativa

O Pour-soi nasce da vontade de preservar a carga cultural consumida ao longo da vida e incentivar novas experiências. O acervo não se limita ao que o autor aprecia: registra obras concluídas, independentemente da nota, como parte de sua identidade e de sua compreensão da arte.

### Visão do produto

Disponibilizar um site público de consulta cultural, pessoal e não comercial, com identidade própria e direção exclusivamente autoral. A experiência subjetiva predomina sobre critérios técnicos ou tendências de audiência. O nome Pour-soi remete ao ser-para-si de Jean-Paul Sartre, em referência à construção de si através das experiências.

### Manifesto preliminar

Este acervo nasce da vontade de preservar minha relação com a cultura. Cada obra registrada representa uma experiência, um sentimento ou uma ideia que atravessou minha existência. Não pretendo estabelecer verdades sobre a arte, mas preservar minha primeira experiência com cada obra. Este é um arquivo em permanente construção, assim como aquele que o escreve.

### Público e responsabilidades

O proprietário é autor, responsável pelo produto e mantenedor técnico, com autonomia integral sobre os dados. Os visitantes são leitores anônimos, com acesso exclusivamente consultivo. Não há finalidade comercial, contas públicas ou participação de terceiros na edição.

### Objetivos e critérios de sucesso

O sucesso consiste em um produto funcional que atenda às necessidades do proprietário. A primeira versão deverá permitir catalogar e consultar álbuns, jogos e animes, preservar a experiência pessoal, operar em desktop e celular e oferecer administração privada, exportação e recuperação do acervo.

## 02  Escopo e modelo conceitual

### Escopo inicial

| Domínio | Unidade de catalogação inicial |
| --- | --- |
| Música | Cada álbum musical individualmente. |
| Jogos | Cada jogo eletrônico ou expansão, em registro independente. |
| Animes | Cada temporada, com avaliação própria. |

### Informações compartilhadas

Dimensão artística: título, capa, autoria, lançamento, gênero e país de origem. Dimensão histórica: contexto cultural, premiações e reconhecimentos. Metadados indisponíveis devem ser distinguíveis de valores inexistentes; prêmios e indicações não são equivalentes.

### Registro pessoal

Dimensão pessoal: data de conclusão, nota de 0 a 10, múltiplos sentimentos, reflexão livre e contexto pessoal. A avaliação representa a primeira experiência concluída, com predominância do impacto subjetivo. Preservá-la é um princípio autoral, não uma restrição técnica: o proprietário pode editar ou excluir qualquer informação.

### Limites do produto

Estão fora do escopo: comercialização, login de visitantes, perfis, comentários, seguidores, avaliações de terceiros e hospedagem de conteúdo protegido integral. A administração é privada, por painel e CLI. Somente experiências concluídas entram no acervo; o acompanhamento de outras obras fica para evolução futura.

### Evolução prevista

Livros, filmes e outras categorias, estatísticas, retrospectivas, coleções temáticas, vínculos entre obras e acompanhamento de consumo serão considerados após a primeira versão. A expansão deverá preservar a simplicidade da navegação e a integridade dos registros.

## 03  Requisitos preliminares

Identificadores estáveis para rastreabilidade. Prioridade M = necessária para a primeira versão; E = evolução proposta. Os requisitos abaixo constituem uma linha de base candidata, não uma especificação aprovada.

| ID | Prior. | Requisito funcional preliminar |
| --- | --- | --- |
| RF-01 | M | Publicar álbuns, jogos e expansões, e temporadas de animes concluídos. |
| RF-02 | M | Exibir início autoral, manifesto, catálogo em lista (padrão) e galeria, e páginas individuais. |
| RF-03 | M | Registrar metadados, nota de 0 a 10, sentimentos, contexto e reflexão; análise após a nota. |
| RF-04 | M | Buscar por título e autoria; combinar filtros de categoria, gênero, lançamento, conclusão, autoria, sentimentos, nota e país; ordenar. |
| RF-05 | M | Criar, editar e excluir qualquer registro via painel privado e CLI. |
| RF-06 | M | Exportar, realizar backup e restaurar o acervo. |
| RF-07 | E | Organizar coleções e acompanhamento de consumo separado do acervo. |
| RF-08 | E | Relacionar obras e avaliar eventual histórico complementar. |
| RF-09 | E | Gerar estatísticas e retrospectivas culturais. |
| RF-10 | M | Obter metadados externos, com validação, correção e alternativa manual. |
| RF-11 | M | Atribuir na publicação um ID numérico único, sequencial, permanente e público. |

### Regras de negócio preliminares

RN-01. Somente o proprietário administra os registros. RN-02. Acesso público somente consultivo. RN-03. A nota expressa a primeira experiência concluída, não uma verdade objetiva; o proprietário pode editá-la. RN-04. Não inventar metadados ausentes. RN-05. Distinguir lançamento e conclusão; excluir obras incompletas do acervo. RN-06. Respeitar direitos e condições de uso. RN-07. Não reutilizar ou renumerar IDs publicados.

### Critério inicial de aceitação

Publicar uma obra concluída de cada categoria, localizar por pesquisa e filtros, alternar lista e galeria e consultar sua URL própria em desktop e celular. Validar edição e exclusão privadas, obtenção de metadados com alternativa manual e recuperação de uma cópia em ambiente separado.

## 04  Qualidade e decisões técnicas

| ID | Requisito não funcional / meta inicial proposta |
| --- | --- |
| RNF-01 | Acessibilidade: adotar WCAG 2.2 AA como meta; verificar teclado, contraste, semântica e alternativas textuais. |
| RNF-02 | Responsividade: validar navegação e leitura em telas móveis e desktop. |
| RNF-03 | Desempenho: buscar LCP ≤ 2,5 s, INP ≤ 200 ms e CLS ≤ 0,1; avaliar em condições representativas. |
| RNF-04 | Segurança: HTTPS em produção, segredos fora do repositório e nenhuma escrita pública não autenticada. |
| RNF-05 | Portabilidade: exportação em formato aberto documentado e procedimento de recuperação testado. |
| RNF-06 | Manutenibilidade: código versionado, testes, documentação, revisão e implantação reproduzível. |
| RNF-07 | Integridade editorial: preservar autoria, fontes e metadados; evitar publicação involuntária de conteúdo privado. |

### Arquitetura: decisão a ser tomada

Comparar geração estática, aplicação com banco de dados e abordagem híbrida, considerando painel privado, CLI, integrações, segurança, portabilidade e manutenção. Escolher a arquitetura por ADR (Architecture Decision Record). A administração não poderá expor escrita pública.

### Direção visual: hipótese inicial

Explorar linguagem editorial e arquivística autoral, com hierarquia rigorosa e capas valorizadas. O nome Pour-soi está definido; logotipo, subtítulo, manifesto definitivo, paleta, fontes e composição permanecem em aberto. Validar protótipos com registros reais antes do design system.

### Operação e continuidade

Definir backups, retenção, restauração, custos, domínio, hospedagem e dependências na fase de arquitetura. A consulta de registros já publicados não deverá depender de APIs externas. Proteger a administração e avaliar condições de uso dos metadados e imagens.

## 05  Processo de engenharia

Adotar ciclo iterativo com entregáveis versionados e critérios de passagem. O proprietário aprova decisões; mudanças relevantes são registradas. Iniciação e entrevista de descoberta foram concluídas, com validação documental pendente. A próxima fase é engenharia de requisitos.

| Etapa | Entregáveis e critério de passagem |
| --- | --- |
| 01 · Iniciação | ACV-001, visão e escopo revisados; decisões pendentes identificadas. |
| 02 · Descoberta | ACV-002, decisões de produto consolidadas; validação do proprietário. Detalhes pendentes seguem às próximas fases. |
| 03 · Requisitos | Especificação funcional e não funcional, regras, casos de uso, critérios de aceitação e backlog priorizado. |
| 04 · UX/UI | Arquitetura da informação, wireframes, protótipos responsivos, identidade visual e design system validados. |
| 05 · Arquitetura | Modelo de domínio e dados, ADRs, diagramas, estratégia de segurança, publicação e recuperação. |
| 06 · Implementação | Repositório, convenções, pipelines, incrementos funcionais, testes e documentação atualizada. |
| 07 · Verificação | Testes unitários e de integração pertinentes, fluxos ponta a ponta, acessibilidade, desempenho e segurança. |
| 08 · Implantação | Ambiente público, HTTPS, release versionada, procedimento de rollback e restauração comprovada. |
| 09 · Operação | Monitoramento proporcional, manutenção, revisão de conteúdo, backups e evolução priorizada. |

### Governança mínima

Manter histórico de mudanças, rastreabilidade de requisitos até testes, backlog com prioridades e ADRs para escolhas estruturais. Uma entrega está concluída quando atende aos critérios de aceitação, tem revisão e testes pertinentes, não introduz falhas críticas conhecidas e possui documentação suficiente para manutenção.

## 06  Organização e próximos passos

### Estrutura inicial de documentação no Drive

00_Gestao/                 visão, escopo, riscos e decisões

01_Descoberta/             referências, jornadas e glossário

02_Requisitos/             especificação e backlog

03_Design/                 identidade, UX/UI e design system

04_Arquitetura/            diagramas, modelo de dados e ADRs

05_Desenvolvimento/        padrões, links do repositório e releases

06_Qualidade/              planos e evidências de testes

07_Operacao/               deploy, manutenção e recuperação

### Registro inicial de riscos

| Risco | Tratamento proposto |
| --- | --- |
| Escopo crescente | Priorizar versão inicial; avaliar expansões após validação. |
| Perda de dados | Exportação aberta, backups e testes de restauração. |
| Abandono por atrito no cadastro | Validar fluxo de publicação com obras reais e minimizar campos obrigatórios. |
| Dependência de terceiros | Persistir metadados permitidos e documentar alternativas. |
| Direitos autorais | Verificar licenças, atribuição e limites de uso de capas e trechos. |

### Decisões em aberto

Manifesto definitivo, marca e UX/UI; campos obrigatórios, precisão da nota, critérios de conclusão por categoria, formato dos IDs e ordenações; rascunhos, histórico opcional e privacidade do contexto pessoal; stack, fontes de metadados, segurança, direitos de imagens, hospedagem, backup, cronograma e orçamento, quando aplicáveis.

### Próxima ação

Validar o ACV-001 v0.2 e o ACV-002 v1.0, mantendo a versão 0.1 no histórico. Salvar a revisão em 00_Gestao e iniciar engenharia de requisitos, com rastreabilidade das decisões e exemplos reais de álbuns, jogos e animes.
