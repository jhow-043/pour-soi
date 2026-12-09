> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

ENGENHARIA DE SOFTWARE  /  DOCUMENTO 02

# Pour-soi

### Descoberta e definição do produto

Acervo cultural pessoal. Registro da experiência artística como parte de uma existência.

| Controle documental | Identificação |
| --- | --- |
| Código | ACV-002 |
| Versão | 1.0 — consolidação da descoberta |
| Data | 06 de dezembro de 2026 |
| Responsável pelo produto | Proprietário |
| Situação | Entrevista concluída; documento para validação final |
| Documento predecessor | ACV-001 — Visão e iniciação, v0.1 |

### Finalidade

Consolidar as decisões tomadas durante as 25 perguntas da descoberta, estabelecendo uma referência de produto para a engenharia de requisitos, o design e a arquitetura. Este documento não é uma especificação técnica nem representa a aprovação formal de detalhes ainda em aberto.

### Princípio orientador

O produto existe para atender ao proprietário. A funcionalidade, a autenticidade e a preservação da trajetória cultural prevalecem sobre popularidade e complexidade técnica.

### Organização do documento

01–02 Propósito e posicionamento • 03–04 Organização e avaliação • 05 Arquitetura da informação • 06 Jornada e administração • 07–08 Escopo, sucesso e pendências.

## 01  Propósito e identidade

### 01.1  Motivação

Preservar a carga cultural consumida ao longo da vida, permitindo revisitar as obras e compreender a própria relação com a arte. O acervo não se limita a obras apreciadas: inclui experiências concluídas independentemente da nota atribuída. É uma extensão da identidade do autor.

### 01.2  Filosofia de avaliação

A avaliação considera o conjunto da obra: arte, execução, ideia e sentimentos. O impacto da experiência sobre o autor é o elemento predominante. A nota não pretende estabelecer uma verdade universal sobre a qualidade artística.

### 01.3  Experiência original

A avaliação representa a primeira experiência concluída com a obra, preservando a reação inicial e seu significado. A manutenção desse retrato é um compromisso autoral, não uma restrição técnica à edição pelo proprietário.

### 01.4  Inclusão

Somente experiências concluídas integram o acervo principal. Obras incompletas, interrompidas ou abandonadas podem ser acompanhadas em área independente, prevista para evolução futura.

### 01.5  Autonomia autoral

O projeto existe para incentivar o consumo cultural do proprietário, seguindo seus gostos e suas necessidades. Identidade visual, conteúdo e evolução são definidos pelo próprio autor.

### 01.6  Identidade nominal

Pour-soi foi escolhido como nome do projeto, em referência ao ser-para-si de Jean-Paul Sartre. A relação entre consciência, experiência e construção de si orienta a interpretação conceitual do acervo. Logotipo, subtítulo e manifesto definitivo permanecem em aberto.

## 02  Público e posicionamento

O site será público, pessoal e não comercial. Visitantes consultam livremente os registros, sem autenticação ou participação na edição. O proprietário é o único autor e responsável pela direção do produto. O crescimento da audiência não é uma meta nem condiciona decisões editoriais.

## 03  Organização cultural

### 03.1  Abrangência

A versão inicial contempla álbuns, jogos eletrônicos e animes. O acervo será extensível para incluir livros, filmes e outras manifestações culturais conforme os interesses do autor. Essa definição atualiza o escopo inicial do ACV-001.

### 03.2  Unidade de catalogação

| Categoria inicial | Unidade de catalogação |
| --- | --- |
| Álbuns | Cada álbum individualmente. |
| Jogos | Cada jogo ou expansão, em registros independentes. |
| Animes | Cada temporada, com avaliação própria. |

### 03.3  Composição dos registros

Cada registro integra três dimensões complementares. A dimensão pessoal é central; as demais contextualizam a experiência.

| Dimensão | Conteúdo |
| --- | --- |
| Artística | Título, capa, autoria, lançamento, gênero e país de origem. |
| Histórica | Contexto cultural, premiações e reconhecimentos. |
| Pessoal | Nota, sentimentos, reflexão, data de conclusão e contexto pessoal da experiência. |

## 04  Metodologia de avaliação

### 04.1  Escala

Nota de 0 a 10. A avaliação é intuitiva e integral, sem pesos obrigatórios. Uma casa decimal foi proposta durante a entrevista; sua granularidade será confirmada nos requisitos.

### 04.2  Impacto emocional

O caráter agradável ou desagradável das emoções não determina a qualidade da obra. Tristeza, angústia ou desconforto podem acompanhar uma avaliação elevada. Não se estabelece uma equivalência rígida entre emoções e notas.

### 04.3  Sentimentos

Múltiplos sentimentos por obra, expressos por palavras-chave reutilizáveis e extensíveis. Não se prevê medição de intensidade no escopo inicial.

### 04.4  Reflexão

Texto livre, nas palavras do autor, sem estrutura editorial obrigatória. Poderá conter crítica, interpretação, pensamentos ou relato emocional; a autenticidade prevalece sobre a formalidade.

## 05  Arquitetura da informação

### 05.1  Página inicial

Portal autoral com apresentação da identidade do Pour-soi, acesso às categorias e registros recentes. A composição visual será definida em UX/UI.

### 05.2  Navegação

Estrutura minimalista, com poucas entradas principais. Acervo e apresentação do projeto são funções essenciais. A área de acompanhamento não integra a versão inicial. Rótulos e rotas serão definidos posteriormente.

### 05.3  Visualizações

Lista como padrão, com galeria como alternativa. Os dois modos apresentarão os mesmos registros e respeitarão os filtros e a ordenação selecionados.

### 05.4  Consulta

Pesquisa por título e autoria. Filtros combináveis por categoria, gênero, ano ou década de lançamento, período de conclusão, autoria, sentimentos, nota e país. Ordenação inicial por conclusão, da mais recente à mais antiga; alternativas de ordenação serão especificadas na etapa de requisitos.

### 05.5  Página da obra

A identificação e os dados da obra antecedem a avaliação pessoal. A análise pessoal será apresentada sempre depois da nota; sentimentos e contexto pessoal complementam o registro. A disposição final dos elementos deverá respeitar essa hierarquia.

### 05.6  Identificação

Cada registro publicado possui identificação numérica única, sequencial, permanente e visível ao público, independente da categoria. Identificadores não devem ser reutilizados após exclusão nem renumerados em reorganizações. A proposta de exibição com seis dígitos permanece pendente de validação.

ESTRUTURA FUNCIONAL PRELIMINAR

| Página | Função |
| --- | --- |
| Início | Apresentação e entradas para o acervo. |
| Acervo | Consulta, filtros, lista e galeria. |
| Obra | Identificação, dados, nota e análise pessoal. |
| Sobre | Propósito, manifesto e filosofia de avaliação. |

## 06  Jornada de utilização

### 06.1  Catalogação híbrida

Recuperar metadados artísticos e históricos de fontes externas, com validação e correção manual pelo autor. O cadastro manual deverá continuar possível quando a integração estiver indisponível. Nota, sentimentos e reflexão são de autoria do proprietário.

### 06.2  Fluxo de publicação

O registro começa somente depois de a experiência ser concluída. Não haverá obrigação de cadastrar obras planejadas ou em andamento. A publicação incorpora o registro ao acervo e atribui seu identificador permanente.

| Passo | Atividade |
| --- | --- |
| 01 | Concluir a experiência cultural. |
| 02 | Pesquisar, recuperar ou inserir metadados. |
| 03 | Validar e corrigir as informações da obra. |
| 04 | Atribuir nota e registrar sentimentos. |
| 05 | Escrever reflexão e contexto pessoal. |
| 06 | Publicar o registro e atribuir sua identificação. |

### 06.3  Autonomia administrativa

O proprietário pode incluir, editar e excluir qualquer informação, inclusive avaliações, sentimentos e textos publicados. A preservação da experiência original é um princípio de conduta do autor. O acesso público permanece exclusivamente consultivo.

### 06.4  Gestão do acervo

Administração híbrida, por painel privado e ferramentas CLI. O painel atenderá às tarefas cotidianas de cadastro, edição e publicação; a CLI atenderá também à automação e manutenção. O ambiente de administração deverá ser protegido e separado da navegação pública, sem exigir contas de visitantes.

A implementação do controle de acesso, o modelo de rascunhos, os mecanismos de recuperação e as fontes de metadados serão definidos nas próximas fases.

## 07  Escopo e priorização

| Versão 1.0 — aprovado em nível de produto | Evoluções futuras |
| --- | --- |
| Identidade própria, início autoral e manifesto. | Novas categorias culturais, inclusive livros e filmes. |
| Álbuns, jogos e animes; lista e galeria; busca, filtros e ordenação. | Estatísticas e retrospectivas. |
| Página individual, numeração, nota, sentimentos e reflexão. | Coleções temáticas e relações entre obras. |
| Painel privado, CLI, obtenção de metadados e alternativa manual. | Acompanhamento de obras não concluídas. |
| Exportação, backup e interface responsiva. | Outras extensões, após avaliação de necessidade. |

## 08  Critérios de sucesso

O critério principal definido pelo proprietário é que o produto seja funcional e atenda às suas necessidades. A validação será feita pelo próprio autor, com base na utilidade do sistema em sua rotina cultural. Identidade, usabilidade, longevidade e qualidade técnica sustentam esse objetivo; não são substitutos para ele.

Os critérios de aceitação mensuráveis, testes e indicadores de qualidade serão estabelecidos na engenharia de requisitos.

PENDÊNCIAS E ENCAMINHAMENTO

| Decisão a detalhar | Etapa sugerida |
| --- | --- |
| Manifesto definitivo, marca, linguagem e subtítulo | Identidade / UX/UI |
| Campos obrigatórios, precisão da nota, conclusão por categoria, formato dos IDs e ordenações | Engenharia de requisitos |
| Correções, histórico opcional, rascunhos e privacidade do contexto pessoal | Engenharia de requisitos |
| Stack, fontes de metadados, direitos de imagens, segurança, hospedagem e backup | Arquitetura / operação |

A entrevista de descoberta está concluída. O próximo passo é validar esta consolidação e iniciar a engenharia de requisitos, com rastreabilidade das decisões aqui registradas. Atualizar o ACV-001 em revisão própria, sem sobrescrever a versão histórica.
