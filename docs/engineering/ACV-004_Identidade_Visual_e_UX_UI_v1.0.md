> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

ENGENHARIA DE SOFTWARE  /  DOCUMENTO 04

# Pour-soi

## Identidade Visual e UX/UI

Acervo cultural pessoal • Direção artística, experiência e prototipação.

| Controle documental | Informação |
| --- | --- |
| Identificador | ACV-004 |
| Versão | 1.0 \| definição conceitual aprovada |
| Data | 07/12/2026 |
| Responsável / aprovação | Proprietário (proprietário) |
| Origem | ACV-001 v0.2; ACV-002 v1.0; ACV-003 v1.0; entrevista de design (31 perguntas) |
| Destino sugerido | 03_Design/ |
| Estado | Conceito aprovado; protótipo e aceitação visual pendentes |

### Finalidade

Consolidar as decisões de direção artística, marca, interfaces e experiência do Pour-soi, preservando a natureza autoral do projeto e fornecendo uma referência verificável para prototipação, revisão de requisitos e arquitetura.

### Princípio orientador

O Pour-soi é uma manifestação artística em transformação. A identidade inicial é brutalista editorial imersiva, mas nenhuma estética é permanente. A consistência funcional é obrigatória; a uniformidade artística não é.

### Organização

01–02 Direção e marca • 03–05 Paleta, tipografia e linguagem gráfica • 06 Wireframes • 07 Design System • 08 Interface pública • 09 Administração • 10 Prototipação • 11 Rastreabilidade e revisão de requisitos.

### Controle de versão

v1.0: consolidação das 31 perguntas. As especificações de interface representam decisões conceituais; exemplos, textos, ativos, critérios operacionais e detalhes técnicos ainda requerem validação prática. Não há evidência de protótipo implementado ou testes executados.

## 01–02  Direção artística e marca

### 01.1  Identidade em transformação

A primeira versão adota brutalismo editorial imersivo, inspirado em revistas culturais independentes, zines, fotocópia e colagem. O projeto deve permitir futuras alterações profundas de identidade, separando apresentação, componentes funcionais e regras de negócio. O gerenciamento, preservação e eventual navegação pública entre eras não fazem parte da V1.0.

### 02.1  Marca evolutiva

O nome Pour-soi, propósito e filosofia sustentam a continuidade identitária. Logotipo, símbolos, tipografias e linguagem gráfica poderão mudar integralmente a cada fase. Na V1.0, a marca será tipográfica, pesada e condensada, com tratamento editorial. O desenho definitivo, proporções e versões da assinatura serão validados no protótipo.

*[Referência visual mantida no documento original privado; publicação do ativo depende de revisão de direitos.]*

Figura 1. Referência conceitual escolhida pelo proprietário durante a exploração visual. Imagem gerada para estudo de direção artística, não uma capa de obra cultural nem um ativo final. As categorias ilustradas não definem o escopo de lançamento.

## 03–05  Fundamentos visuais

### 03.1  Paleta cromática

Tema claro como expressão principal, com papel envelhecido, preto e vermelho; versão escura coerente com a mesma identidade. Centralizar os valores em tokens. Cores abaixo são referência inicial, sujeitas à validação de contraste; não são uma licença para usar combinações ilegíveis.

| Cor / token conceitual | Hex | Uso inicial |
| --- | --- | --- |
| Vermelho manifesto | #C51F1A | Destaques, links e expressão |
| Preto tinta | #151515 | Texto, contornos e superfícies |
| Papel envelhecido | #E6E1D8 | Fundo principal |
| Cinza concreto | #77736E | Elementos secundários |
| Branco editorial | #F7F4EF | Superfícies de leitura |
| Vermelho em fundo escuro | #EF4035 | Variante ilustrativa a validar |

### 04.1  Sistema tipográfico

Barlow Condensed para logotipo, manchetes e títulos expressivos; Source Serif 4 para leitura, análises e manifesto; IBM Plex Mono para identificadores, metadados e notas. Hospedar fontes localmente, respeitar licenças, manter tokens tipográficos e validar pesos, tamanhos e alternativas no protótipo.

### 05.1  Iconografia e materialidade

Colagens de olhar/TV de tubo, referências à existência humana, recortes, granulação, papel e marcas de registro compõem o vocabulário artístico. Ícones funcionais serão claros e consistentes. O brutalismo será imersivo em todas as páginas, sem comprometer legibilidade ou desempenho. Ativos definitivos e direitos de uso ainda serão verificados.

### 05.2  Coerência estética e movimento

Efeitos de impressão, deslocamento tipográfico, recortes, sobreposição e rasuras são referências possíveis, não obrigatórias. Evitar neon, hologramas, cromados, glassmorphism e efeitos sci-fi que destoem da fase editorial. Movimento reduzido, fluidez e acesso imediato ao conteúdo são obrigatórios.

## 06  Wireframes e arquitetura da informação

### 06.1–06.2  Página inicial

Cabeçalho de navegação minimalista; abertura como capa de revista; seções modulares de categorias e registros recentemente publicados; acesso ao manifesto e rodapé. Sem rankings, estatísticas ou carrosséis na V1.0. A primeira impressão é artística, seguida de acesso funcional ao conteúdo.

### 06.3  Acervo

Índice editorial com busca, categorias, filtros expansíveis, ordenação, alternância lista/galeria e paginação. Lista é o padrão, ordem inicial A–Z, 25 itens (opções 50/100). Preservar preferências locais e parâmetros de URL conforme ACV-003. Lista inclui identificação, capa quando existente, autoria, ano, nota, favorito e sentimentos; galeria omite ID e sentimentos. Sem análise integral na listagem.

### 06.4  Página da obra

Sequência: identificação e ficha técnica; avaliação e sentimentos; análise autoral com título opcional; contexto; revisitas. Apresentar data e tipo de experiência original/retrospectiva conforme requisitos. Ficha técnica se adapta à categoria; capas autênticas preservadas. Campos opcionais ausentes não devem produzir informações fictícias.

### 06.5–06.6  Manifesto e autoria

Página Sobre como declaração artística, filosófica e pessoal: propósito, origem do nome être-pour-soi, metodologia de avaliação e transformação contínua. Apenas menção nominal do autor, sem biografia, foto ou seção pessoal. Redação definitiva e grafia da assinatura serão validadas pelo proprietário.

### 06.7–06.9  Área administrativa

Identidade neutra independente da interface pública. Menu lateral, área de trabalho, atalhos, atividades e saúde do sistema. Cadastro/edição em formulário único por seções, metadados híbridos, experiência pessoal, Markdown, contexto, rascunho automático, prévia pública e publicação explícita. Ver seção 09.

### Mapa funcional de navegação

| Ambiente | Percursos principais |
| --- | --- |
| Público | Início → Acervo (lista/galeria) → Obra → Revisitas; Início → Categorias → Acervo filtrado; Início → Sobre. |
| Privado | Login → Visão geral → Acervo → Cadastro/edição → Prévia → Publicação; histórico, lixeira, taxonomias, mídias e operação. |

## 07  Design System e experiência

### 07.1  Componentes funcionais e expressivos

Botões, campos, filtros, menus, paginação e controles compartilham comportamento e acessibilidade. Colagens, títulos, ilustrações e arranjos tipográficos podem variar livremente dentro da direção vigente. O painel tem estilos independentes. Tokens devem separar valores visuais de semântica e comportamento.

| Grupo | Diretriz |
| --- | --- |
| Fundamentos | Cores, tipografia, espaçamento, grid, bordas, contraste, movimento e tratamento de imagens. |
| Controles | Bordas retas, hierarquia clara; estados normal, hover, foco, ativo, desabilitado, erro e carregamento. |
| Conteúdo | Etiquetas de sentimentos, notas numéricas, divisores, identificadores, metadados, lista e galeria. |
| Expressão | Colagens, manchetes, textura, recortes, marcas de registro; sem interferir em conteúdo ou controles. |

### 07.2  Responsividade

Desktop e mobile têm igual importância, inclusive no painel. Adaptar arranjos editoriais, não apenas reduzir a versão desktop; evitar rolagem horizontal indevida. O proprietário deverá conseguir cadastrar, editar e publicar pelo celular.

### 07.3  Tratamento integral

Erros 404/500, manutenção, vazio, carregamento, notificações e transições recebem tratamento artístico no site público, com mensagens claras e ações de recuperação. No painel, mensagens objetivas e úteis à solução de problemas.

### 07.4  Som (evolução futura)

V1.0 silenciosa. Ambientação sonora e efeitos poderão ser explorados futuramente, sempre opcionais, desativados por padrão e alinhados à identidade vigente.

### 07.5  Abertura

Breve animação editorial integrada à homepage, inspirada em impressão, papel e revelação tipográfica. Sem tela obrigatória, bloqueio de navegação ou atraso de conteúdo; respeitar preferência de movimento reduzido.

### Acessibilidade e desempenho

Adotar WCAG 2.2 AA como alvo: contraste, foco visível, navegação por teclado, semântica, alternativas textuais e leitura responsiva. Não transmitir informação exclusivamente por cor. Otimizar ativos locais, evitar dependências externas na visita e validar animações em dispositivos móveis. Conformidade ainda não demonstrada.

## 08  Interface pública

### 08.1  Categorias como cadernos culturais

Álbuns, jogos e animes podem possuir composições específicas: referências musicais e encartes, elementos de jogos, recortes e linguagem gráfica relacionada a animes. Compartilham navegação, fundamentos e comportamento; novas categorias devem integrar o sistema sem comprometer a identidade geral.

### 08.2  Avaliação autoral

Nota de 0 a 10 com uma casa decimal, em destaque editorial, sem estrelas, cores por qualidade, barras de progresso ou rótulos de julgamento. Notas altas e baixas têm a mesma dignidade visual. A nota original preserva o primeiro contato concluído; revisitas não atribuem nova nota.

### 08.3  Composição das análises

Título editorial opcional, leitura com Source Serif 4, recursos de capitulares, subtítulos, citações, imagens com legendas, notas de rodapé, divisores, links e spoilers via Markdown. Suportar reflexões curtas e ensaios longos. Preservar texto-fonte e sanitizar renderização; não exigir HTML. Sintaxe de extensões e comportamento de prévia devem ser especificados.

### 08.4  Autenticidade das imagens

Somente imagens autênticas e diretamente relacionadas à obra, com procedência e condições de uso quando disponíveis. Não gerar capas, ilustrações ou representações substitutas, nem por IA generativa nem por composição automatizada. Sem imagem autêntica, mostrar o registro apenas com texto; não simular capa. Preservar cores e conteúdo das imagens originais. A expressão gráfica do site não deve ser confundida com representação das obras.

### 08.5  Revisitas

Sequência cronológica de reflexões, com referência temporal, texto e título editorial opcional. Sem notas ou sentimentos próprios, sem novo ID público. Não substituir automaticamente avaliação ou análise original. Não inventar datas ausentes; respeitar precisão temporal permitida.

### Estados de conteúdo e segurança pública

Somente registros publicados são acessíveis a visitantes. Ocultos, rascunhos e lixeira permanecem privados, inclusive por URL. O design não altera o ID definitivo, redirecionamentos, pesquisa, filtros, regras de avaliação ou restrições de publicação do ACV-003. Nenhuma consulta pública depende de provedores de metadados.

## 09  Interface administrativa

### 09.1  Ambiente de escrita

Editor convencional integrado ao formulário e modo de concentração em tela cheia, ambos na V1.0. Compartilhar conteúdo e recursos Markdown, salvamento automático e pré-visualização. Alternar modos sem perder dados; permitir escrita em mobile.

### 09.2  Gerenciamento e operações em massa

Tabela com pesquisa, ordenação, filtros, estados e seleção múltipla. Permitir ocultar, alterar classificações, exportar e mover para lixeira em massa. Publicação e exclusão permanente exigem confirmação individual. Todas as operações auditáveis; lixeira não expira automaticamente.

### 09.3  Histórico de versões

Consulta, comparação e restauração de versões privadas. Restaurar cria nova versão, sem apagar histórico ou publicar automaticamente. Salvamentos automáticos não criam versões individuais; versionar salvamentos explícitos e publicações. Preservar versão pública enquanto houver edição privada.

### 09.4  Gerenciamento da identidade

Transformações visuais são realizadas no código-fonte, com Git, testes e implantação. Painel edita conteúdo textual da homepage e manifesto, não a composição visual. Sem construtor de páginas, alternador de eras ou editor de temas na V1.0.

### Fluxo de trabalho administrativo

| Momento | Comportamento esperado |
| --- | --- |
| Cadastro | Selecionar categoria; pesquisar metadados sob demanda ou preencher manualmente; revisar dados e origem. |
| Experiência | Data com precisão parcial ou desconhecida; tipo original/retrospectivo; nota, sentimentos, título opcional, análise e contexto. |
| Edição | Rascunho automático, modo de concentração, prévia fiel; indicar estado de salvamento e falhas. |
| Publicação | Validar campos obrigatórios e conclusão; ação explícita; atribuir ID definitivo apenas na primeira publicação. |
| Manutenção | Editar em privado, comparar versões, restaurar, ocultar, recuperar ou excluir conforme autorização e auditoria. |

As mensagens de status, tratamento de erros e permissões devem ser coerentes entre painel, CLI e API. O painel não substitui as regras de negócio da aplicação.

## 10  Prototipação e validação

### 10.1  Estratégia

Construir protótipo navegável em HTML, CSS e JavaScript, com dados demonstrativos, responsividade, estados e animações reais. Sem backend ou banco de dados. A escolha não vincula a stack definitiva; reutilização será avaliada posteriormente. Capas demonstrativas, se usadas, devem ser autênticas e autorizadas; não gerar representações de obras.

| Interfaces públicas (desktop e mobile) | Interfaces privadas (desktop e mobile) |
| --- | --- |
| Homepage; acervo em lista e galeria | Dashboard; gerenciamento do acervo |
| Obra; páginas de categorias; manifesto | Cadastro/edição; ambiente de escrita |
| Estados especiais e erros | Histórico de versões |

### 10.2  Critérios de aceitação conceitual

A aprovação das decisões não equivale à aprovação da execução. Validar protótipos interativos com o proprietário, registrar evidências e ajustes. Critérios abaixo são roteiro de verificação proposto; nenhum teste foi executado nesta etapa.

| Critério | Evidência esperada |
| --- | --- |
| Identidade artística | Inspeção de todas as páginas, temas e estados; coerência editorial. |
| Autenticidade | Capas reais preservadas; ausência sem substituta. |
| Usabilidade | Navegação, filtros, paginação, leitura e recuperação de erros. |
| Acessibilidade | Verificação WCAG 2.2 AA, manual e automatizada; teclado e movimento reduzido. |
| Responsividade | Desktop e mobile; cadastro/publicação simulados no celular. |
| Desempenho | Medições e fluidez; sem bloqueios; metas do ACV-003. |
| Produtividade | Cadastro, escrita, prévia, seleção múltipla e histórico simulados. |
| Liberdade artística | Inspeção da separação entre estilos, componentes e lógica. |
| Validação autoral | Registro formal de aprovação ou lista de ajustes. |

O protótipo demonstra a experiência; não comprova segurança, persistência, desempenho de produção ou conformidade integral da aplicação definitiva.

## 11  Rastreabilidade e gestão de mudanças

ACV-004 complementa a linha de base de requisitos. Os vínculos a seguir são uma análise de impacto para futura revisão do ACV-003; o documento anterior permanece inalterado.

| Decisão de design | Impacto no ACV-003 v1.0 |
| --- | --- |
| 06.3 / 08.4: ausência de capa | Alterar RN-019, RF-015 e CA-RF-015: remover representação substituta. Ajustar dicionário, projeções públicas e testes. Manter RF-014, RN-018/020 e RN-058. |
| 06.4 / 08.3 / 08.5: título e recursos editoriais | Revisar RF-001, RF-016/018, RF-023, RN-021/022/033. Incluir título opcional de análise e revisita, extensões Markdown e testes. |
| 06.9 / 09.1: formulário e escrita | Detalhar RF-013/016/017/031: formulário único, concentração, prévia, autosave e edição privada sem publicação automática. |
| 09.2: ações em massa | Complementar RF-007/009/010/012/020/031 e RN-054: seleção, ações permitidas, confirmação individual e auditoria. |
| 09.3: versões | Detalhar RF-011/013/017 e RN-013: comparação, eventos de versionamento e restauração privada. |
| 06.1–06.6 / 09.4: conteúdo e marca | Detalhar RF-025/031: edição textual da homepage e manifesto; sem editor visual. Rever documentação de produto. |
| 03–08: qualidade visual | Detalhar RF-030 e RNF-003/019/027/029/030/032: tokens, temas, acessibilidade, responsividade, movimento e consistência. |

### Limites de escopo

V1.0: identidade brutalista editorial, tema claro e escuro, interfaces e funcionalidades aprovadas neste documento. Futuro: novas direções artísticas, preservação de eras, eventual alternância entre eras e som opcional. Demais exclusões do ACV-003 permanecem válidas.

### Pendências e próximos passos

Revisar ACV-003 e respectivos critérios de aceitação; elaborar protótipo navegável; validar composição, ativos e licenças, fontes, contraste, animações, navegação e conteúdo definitivo do manifesto; incorporar correções; obter aprovação autoral. Somente após validação visual avançar à ACV-005 (Arquitetura de Software).

## Anexo A  Registro das 31 decisões

Índice de rastreabilidade da entrevista. A numeração Q01–Q31 segue a ordem de discussão; o detalhe normativo encontra-se nas seções indicadas.

| Q | Decisão consolidada | Seção |
| --- | --- | --- |
| 01 | Identidade evolutiva; eras futuras | 01.1 |
| 02 | Logotipo acompanha cada fase | 02.1 |
| 03 | Preto, vermelho e papel; tema claro principal | 03.1 |
| 04 | Três famílias tipográficas | 04.1 |
| 05 | Brutalismo editorial imersivo | 05.1 |
| 06 | Movimento coerente com a estética | 05.2 |
| 07 | Homepage híbrida, capa e revista aberta | 06.1 |
| 08 | Estrutura da homepage | 06.2 |
| 09 | Acervo editorial; capas originais | 06.3 |
| 10 | Página de obra; título de análise opcional | 06.4 |
| 11 | Manifesto como declaração autoral | 06.5 |
| 12 | Menção nominal sem apresentação pessoal | 06.6 |
| 13 | Painel funcional e independente | 06.7 |
| 14 | Estrutura administrativa operacional | 06.8 |
| 15 | Cadastro único, rascunho e prévia | 06.9 |
| 16 | Componentes funcionais e expressivos | 07.1 |
| 17 | Desktop e mobile com igual importância | 07.2 |
| 18 | Tratamento integral de estados especiais | 07.3 |
| 19 | Som como evolução futura | 07.4 |
| 20 | Abertura editorial não bloqueante | 07.5 |
| 21 | Composições específicas por categoria | 08.1 |
| 22 | Notas sem hierarquia cromática | 08.2 |
| 23 | Liberdade editorial via Markdown | 08.3 |
| 24 | Somente imagens autênticas; sem substitutas | 08.4 |
| 25 | Revisitas cronológicas, sem nova nota | 08.5 |
| 26 | Modo de concentração na V1.0 | 09.1 |
| 27 | Operações administrativas em massa | 09.2 |
| 28 | Histórico, comparação e restauração | 09.3 |
| 29 | Transformações estéticas pelo código | 09.4 |
| 30 | Protótipo navegável em código | 10.1 |
| 31 | Critérios de validação e aprovação autoral | 10.2 |
