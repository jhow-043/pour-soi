> Cópia técnica para revisão pública. Texto e tabelas derivados da versão indicada no nome; identificação pessoal removida. O original permanece no arquivo privado. Aplicar as decisões supervenientes de [BASELINE.md](BASELINE.md), especialmente onde houver divergência histórica. Esta cópia não representa homologação.

ENGENHARIA DE SOFTWARE  /  DOCUMENTO 03

# Pour-soi

### Especificação de Requisitos de Software (ERS/SRS)

Acervo cultural pessoal • Base de especificação para SDD e desenvolvimento assistido por ECC.

| Controle documental | Informação |
| --- | --- |
| Identificador | ACV-003 |
| Versão | 1.1 \| revisão de requisitos após ACV-004 |
| Data | 07/12/2026 |
| Responsável / aprovação | Proprietário (proprietário) |
| Origem | ACV-001 v0.2; ACV-002 v1.0; ACV-003 v1.0; ACV-004 v1.0 (31 decisões de design) |
| Escopo | Versão 1.0 do produto; extensões futuras discriminadas |

### Finalidade

Estabelecer uma referência verificável para o comportamento, qualidade e manutenção do software. O produto deverá atender ao proprietário, preservar experiências culturais concluídas e permitir administração independente de LLMs.

### Estrutura

01 Escopo • 02 Dados • 03 Requisitos funcionais • 04 Regras de negócio • 05 Requisitos não funcionais • 06 Casos de uso • 07 Validação e SDD • 08 Complementos e rastreabilidade v1.1.

### Controle de versão

v1.0: consolidação da entrevista de requisitos. v1.1: incorpora decisões do ACV-004, corrige imagens e detalha edição privada, design e administração. IDs anteriores preservados. Critérios e fluxos são especificações para revisão, não testes executados.

## 01  Escopo e decisões

O Pour-soi é público, pessoal e não comercial, com um único proprietário e sem cadastro de visitantes. A avaliação expressa o impacto do primeiro contato concluído, sem pretensão de julgamento universal. Revisitas são exclusivamente escritas. O proprietário pode editar todos os dados; o histórico registra a alteração.

### 1.1  Escopo da versão 1.0

Álbuns, jogos (incluindo expansões) e animes (por temporada ou unidade independente); portal autoral, manifesto, acervo, lista e galeria, pesquisa e filtros; cadastro híbrido, painel privado, CLI, API versionada, auditoria, rascunhos, imagens, Markdown, importação/exportação, backups, monitoramento, alertas internos e interface responsiva. Inclui identidade editorial, temas claro/escuro, escrita em concentração, ações em massa e edição textual do portal.

### 1.2  Fora do lançamento

Livros, filmes não classificados como anime, singles e outras categorias; coleções, estatísticas culturais, acompanhamento de obras não concluídas, relacionamentos temáticos; bot Telegram e agentes externos efetivos; MFA, VPN/restrição de rede, monitoramento externo, canais reais de notificação e traduções adicionais. Contratos para integração e expansão fazem parte do lançamento. Também fora: áudio, histórico/alternância de eras, construtor de páginas e editor visual de temas.

### 1.3  Atores

| ID | Ator | Responsabilidade |
| --- | --- | --- |
| ACT-001 | Visitante | Consulta pública sem autenticação. |
| ACT-002 | Proprietário (Root) | Administração integral da aplicação, não root do sistema operacional. |
| ACT-003 | Agente | Operações programáticas restritas; integração futura. |

### 1.4  Alterações em relação ao ACV-002

A ordem inicial passa a ser alfabética crescente; a data de conclusão pode ser desconhecida. A inclusão de reflexão posterior é permitida sem nova nota. O escopo incorpora auditoria, lixeira, rascunhos, API e requisitos de operação. Atualizar ACV-001/002 na próxima revisão documental, sem apagar versões anteriores. A v1.1 incorpora ACV-004; a política de capa ausente substitui a definição anterior. Ver seção 08.

### 1.5  Estados de publicação

| Estado | Visibilidade / transição |
| --- | --- |
| Rascunho | Privado; incompleto permitido; publicar após validação. |
| Publicado | Público; ID definitivo na primeira publicação. Edições pendentes permanecem privadas até confirmação. |
| Oculto | Privado; preserva ID; pode ser republicado. |
| Excluído | Privado; lixeira sem expiração; restaurar ou excluir definitivamente. |

## 02  Dicionário de dados

Modelo conceitual, independente de banco ou tecnologia. O = obrigatório na publicação; P = opcional; A = automático; C = condicional. Rascunhos admitem campos incompletos. A conclusão da experiência é condição de ingresso, mesmo quando a data é desconhecida.

### 2.1  Atributos universais (RF-001)

| Atributos | Regra |
| --- | --- |
| Identificador sequencial público; data de publicação; última alteração | A; ID na primeira publicação; data da última alteração automática. |
| Título original; categoria; autoria; ano de lançamento | O |
| Título alternativo/traduzido; capa autêntica; país; idioma; gêneros; descrição/sinopse; premiações; fontes; favorito; título editorial da análise | P |
| Conclusão da experiência; nota; sentimentos; análise pessoal; tipo de avaliação | O; nota 0 a 10, uma casa decimal; múltiplos sentimentos; Markdown; original/retrospectiva. |
| Data de conclusão | O como informação de precisão, admite desconhecida; não inventar data. |
| Data de início; contexto da experiência | P; datas parciais permitidas. |

### 2.2  Álbuns (RF-002)

| Obrigatórios | Opcionais |
| --- | --- |
| Artista principal; tipo de álbum (estúdio, ao vivo, coletânea etc.) | Participantes, lançamento completo, gravadora, produtores, duração, quantidade/lista de faixas, faixas favoritas, edição/versão. |

### 2.3  Jogos (RF-003)

| Obrigatórios / condicionais | Opcionais |
| --- | --- |
| Desenvolvedora, plataforma utilizada, tipo (jogo/expansão); referência ao jogo base se expansão | Publicadora, plataformas disponíveis, lançamento completo, tempo de jogo, franquia, edição/versão, modo de jogo, progresso percentual. |

### 2.4  Animes (RF-004)

| Obrigatórios / condicionais | Opcionais |
| --- | --- |
| Título original em japonês, estúdio, quantidade de episódios, formato (TV, filme, OVA, ONA); temporada se aplicável | Título romanizado, diretor, roteirista, compositor, material e autor de origem, franquia, duração média, datas de exibição, plataforma utilizada. |

## 02  Dicionário de dados • continuação

### 2.5  Entidades auxiliares (RF-005 e RF-006)

Autores/artistas, organizações, gêneros, sentimentos, países, idiomas, plataformas, premiações, franquias e categorias. Entidades são reutilizáveis, gerenciáveis individualmente e cadastráveis no contexto da obra, com identificação única, detecção de possíveis duplicidades e integridade referencial. Autoria e atributos específicos devem ser associados sem duplicação de informação.

### 2.6  Informações complementares

| Elemento | Conteúdo conceitual |
| --- | --- |
| Experiência principal | Nota, sentimentos, Markdown, título editorial opcional, tipo original/retrospectiva, contexto e datas com precisão. |
| Reflexão complementar | Obra vinculada, referência temporal, Markdown e título opcional; sem nota ou sentimentos próprios. |
| Mídia | Imagem autêntica autorizada, derivados, origem, condições de uso e vínculo; ausência permitida. |
| Auditoria e versões | Operação, data/hora, identidade/origem, campos, antes/depois e versões recuperáveis. |
| Integração | Fornecedor, configuração, credencial protegida, escopo de permissão, procedência e eventos. |
| Preferências locais | Tema claro (padrão) ou escuro, lista/galeria, 25/50/100 e ordenação; URL prevalece. |

### 2.7  Projeções públicas

| Atributo | Lista | Galeria |
| --- | --- | --- |
| Capa autêntica, se disponível | Sim | Sim |
| Título | Sim | Sim |
| Categoria | Sim | Sim |
| Autoria | Sim | Sim |
| Ano de lançamento | Sim | Sim |
| Nota | Sim | Sim |
| Favorito | Sim | Sim |
| Identificador | Sim | Não |
| Sentimentos | Sim | Não |
| Análise, datas, contexto, revisitas | Não | Não |

Filtros: categoria, gênero, ano/década de lançamento, período de conclusão, autoria, sentimentos, avaliação e país. A pesquisa aceita título e autoria. Ordenação inicial A–Z; parâmetros da URL prevalecem sobre preferências locais.

Página individual: identificação e ficha artística/histórica, nota e sentimentos, análise (título opcional), contexto e revisitas cronológicas. Portal inicial: capa editorial, categorias, registros recentes e manifesto; navegação mínima. Sem capa autêntica, apresentar apenas informações textuais.

## 03  Requisitos funcionais

RF-001 a RF-006  •  Prioridade obrigatória para v1.0. CA-RF-nnn é o critério de aceitação correspondente; a execução dos testes está pendente.

### RF-001  Estrutura universal

Manter atributos comuns da obra e da experiência, conforme dicionário de dados. Validar obrigatórios na publicação; aceitar data de conclusão desconhecida. Título editorial opcional.

CA-RF-001: Um registro válido de cada categoria preserva os campos comuns; ausência de título ou nota impede publicar.

Rastreabilidade: UC-005, UC-011, UC-014, UC-017 | RN-015, RN-026, RN-027, RN-028, RN-029, RN-030, RN-031, RN-052

### RF-002  Álbuns

Cadastrar atributos musicais, faixas e favoritas, sem nota individual de faixa.

CA-RF-002: Cadastrar álbum com duas faixas e uma favorita; nenhuma faixa recebe nota.

Rastreabilidade: UC-011, UC-014 | RN-001

### RF-003  Jogos

Cadastrar jogos e expansões com atributos específicos; aceitar conclusão declarada pelo proprietário.

CA-RF-003: Cadastrar jogo sem final narrativo como concluído e expansão referenciada ao jogo base.

Rastreabilidade: UC-011, UC-014 | RN-002, RN-003

### RF-004  Animes

Cadastrar temporadas e formatos independentes com atributos próprios.

CA-RF-004: Cadastrar duas temporadas da mesma franquia com avaliações independentes; episódios sem nota.

Rastreabilidade: UC-011, UC-014 | RN-004, RN-005, RN-006

### RF-005  Entidades auxiliares

Consultar, criar, editar e excluir entidades reutilizáveis, preservando integridade dos vínculos.

CA-RF-005: Alterar nome de gênero e verificar reflexo em obras vinculadas; impedir exclusão que deixe vínculo inválido.

Rastreabilidade: UC-023 | RN-007

### RF-006  Cadastro contextual

Criar entidades auxiliares durante o preenchimento da obra sem perda de dados.

CA-RF-006: Criar sentimento novo no editor; os campos anteriores permanecem preenchidos.

Rastreabilidade: UC-011, UC-023 | RN-007

## 03  Requisitos funcionais

RF-007 a RF-012  •  Prioridade obrigatória para v1.0. CA-RF-nnn é o critério de aceitação correspondente; a execução dos testes está pendente.

### RF-007  Exclusão de registros

Retirar obra do público e encaminhar à lixeira; individualmente ou em massa (RF-043).

CA-RF-007: Após excluir, obra deixa a listagem e URL pública e aparece na lixeira.

Rastreabilidade: UC-020, UC-043 | RN-011, RN-016, RN-068

### RF-008  Recuperação

Restaurar registro com dados, vínculos e identificador originais.

CA-RF-008: Restaurar obra excluída e comparar dados e ID com os anteriores.

Rastreabilidade: UC-021 | RN-011, RN-012, RN-017

### RF-009  Exclusão definitiva

Eliminar registro da lixeira mediante confirmação explícita individual, sem operação em massa.

CA-RF-009: Cancelar exclusão preserva dados; confirmar remove o registro e impede reutilização do ID.

Rastreabilidade: UC-022 | RN-012

### RF-010  Auditoria

Registrar operações, data/hora, campos, valores anteriores e novos, origem e registro afetado.

CA-RF-010: Editar nota via painel e CLI; consultar eventos com origem e valores corretos.

Rastreabilidade: UC-018, UC-025, UC-033, UC-042, UC-043 | RN-013, RN-014, RN-051, RN-055

### RF-011  Versionamento

Consultar, comparar e restaurar versões privadas. Versionar salvamentos explícitos e publicações, não cada autosave.

CA-RF-011: Comparar duas versões; restaurar cria nova versão privada, sem apagar histórico nem alterar publicação.

Rastreabilidade: UC-018, UC-025, UC-026 | RN-013, RN-014

### RF-012  Estados de publicação

Gerenciar estados rascunho, publicado, oculto e excluído; edição privada não altera a versão pública até confirmação individual.

CA-RF-012: Publicar, editar sem publicar, confirmar nova publicação, ocultar e restaurar visibilidade; só versão publicada é pública.

Rastreabilidade: UC-015, UC-017, UC-019, UC-020, UC-021, UC-041 | RN-015, RN-016, RN-017, RN-038

## 03  Requisitos funcionais

RF-013 a RF-018  •  Prioridade obrigatória para v1.0. CA-RF-nnn é o critério de aceitação correspondente; a execução dos testes está pendente.

### RF-013  Rascunhos

Salvar registros incompletos, privados e retomáveis; manter alterações pendentes de obras publicadas sem expô-las.

CA-RF-013: Salvar obra sem nota; reabrir e encontrar dados; URL pública indisponível.

Rastreabilidade: UC-011, UC-015, UC-018, UC-039, UC-044 | RN-015, RN-016, RN-069

### RF-014  Gerenciamento de imagens

Obter imagem autêntica da obra por integração, upload ou URL, respeitando autorização de uso.

CA-RF-014: Importar imagem válida por cada modo; falhas são informadas sem perder rascunho.

Rastreabilidade: UC-013 | RN-018, RN-019, RN-020

### RF-015  Processamento de imagens

Preservar originais autorizados e gerar derivados técnicos otimizados, sem descaracterizar a obra nem criar substitutas.

CA-RF-015: Original e derivado autorizado preservados; sem capa, lista, galeria e ficha exibem texto sem imagem substituta.

Rastreabilidade: UC-013 | RN-018, RN-019, RN-020

### RF-016  Editor Markdown

Editar Markdown com formatação, títulos, capitulares, citações, links, listas, imagens legendadas, notas de rodapé, divisores e spoilers; título autoral opcional.

CA-RF-016: Salvar/reabrir fonte Markdown; prévia e publicação preservam formatação e extensões seguras.

Rastreabilidade: UC-014, UC-024, UC-044 | RN-021, RN-022, RN-052

### RF-017  Prévia e salvamento automático

Pré-visualizar fielmente a interface pública, salvar automaticamente em privado e indicar sucesso/falha sem publicar.

CA-RF-017: Reabrir autosave; prévia fiel; simular falha; versão pública e histórico de versões não mudam pelo autosave.

Rastreabilidade: UC-015, UC-016, UC-018, UC-042, UC-044 | RN-021, RN-022, RN-069

### RF-018  Spoilers

Permitir marcar trechos e revelá-los explicitamente na interface.

CA-RF-018: Trecho inicia oculto, pode ser revelado e ocultado novamente sem afetar resto do texto.

Rastreabilidade: UC-006, UC-014 | RN-022

## 03  Requisitos funcionais

RF-019 a RF-024  •  Prioridade obrigatória para v1.0. CA-RF-nnn é o critério de aceitação correspondente; a execução dos testes está pendente.

### RF-019  Importação

Importar JSON individual ou em lote, validando erros e duplicidades.

CA-RF-019: Importar lote válido; lote com campo inválido apresenta erro antes de gravar o item inválido.

Rastreabilidade: UC-027 | RN-023, RN-008, RN-010

### RF-020  Exportação

Exportar registros individuais, seleção múltipla ou acervo completo em JSON, CSV, Markdown e ZIP, conforme conteúdo aplicável.

CA-RF-020: Exportar cada formato; ZIP inclui metadados, textos e imagens autorizadas; JSON válido é legível.

Rastreabilidade: UC-028, UC-043 | RN-024, RN-025, RN-068

### RF-021  Registro temporal

Registrar início e conclusão com precisão completa, mês/ano, ano ou desconhecida.

CA-RF-021: Salvar cada precisão, sem fabricar dia, mês ou ano; recuperar valor e precisão originais.

Rastreabilidade: UC-011, UC-014 | RN-026, RN-027, RN-028

### RF-022  Tipo de avaliação

Distinguir avaliação original e retrospectiva, com indicação pública.

CA-RF-022: Publicar uma de cada tipo e verificar rótulo correto na página individual.

Rastreabilidade: UC-005, UC-014 | RN-029, RN-030, RN-031

### RF-023  Reflexões complementares

Adicionar revisitas em Markdown, com referência temporal e título editorial opcional, sem novas notas ou emoções.

CA-RF-023: Inserir revisitas com e sem título; nota principal intacta; textos exibidos cronologicamente.

Rastreabilidade: UC-005, UC-024 | RN-032, RN-033, RN-034, RN-035

### RF-024  URLs individuais

Gerar URL única com ID e slug; preservar endereços anteriores enquanto publicada.

CA-RF-024: Publicar títulos iguais com IDs distintos; renomear e acessar URL antiga; ocultar bloqueia acesso.

Rastreabilidade: UC-001, UC-005, UC-017, UC-018, UC-019, UC-041 | RN-036, RN-037, RN-038

## 03  Requisitos funcionais

RF-025 a RF-030  •  Prioridade obrigatória para v1.0. CA-RF-nnn é o critério de aceitação correspondente; a execução dos testes está pendente.

### RF-025  Listagem

Exibir lista padrão e galeria alternativa; portal com capa editorial, categorias, recentes e manifesto; páginas de categorias e obra conforme ACV-004.

CA-RF-025: Abrir todos os percursos; comparar modos; análise só na obra; início sem rankings, estatísticas ou carrosséis.

Rastreabilidade: UC-001, UC-002, UC-005, UC-008 | RN-039, RN-040

### RF-026  Pesquisa

Pesquisar título original, alternativo e autoria por correspondência parcial, sem distinção de caixa ou acentos.

CA-RF-026: Consultar texto parcial e sem acento; localizar obra esperada por título alternativo e autoria.

Rastreabilidade: UC-003 | RN-041, RN-042

### RF-027  Filtros e ordenação

Combinar filtros de categoria, gênero, lançamento, conclusão, autoria, sentimentos, nota e país; atualizar resultados dinamicamente e limpar critérios. Filtros avançados em área expansível.

CA-RF-027: Combinar categoria e nota; alterar filtro atualiza resultados sem recarga integral; limpar restaura padrão.

Rastreabilidade: UC-003, UC-004 | RN-041, RN-042, RN-043, RN-044

### RF-028  Paginação

Paginar com números e tamanhos 25, 50, 100; padrão 25.

CA-RF-028: Com 60 obras, página 2 tem 25 itens e página 3 tem 10; trocar tamanho recalcula páginas.

Rastreabilidade: UC-002, UC-003, UC-004 | RN-041, RN-042

### RF-029  Ordenação

Ordenar por título, conclusão, publicação, lançamento, nota e ID em ambas as direções; A–Z padrão.

CA-RF-029: Abrir sem preferências: A–Z; alternar para nota decrescente; valores desconhecidos ficam ao final.

Rastreabilidade: UC-002, UC-004 | RN-043, RN-044

### RF-030  Preferências locais

Preservar tema claro (padrão) ou escuro, visualização, quantidade e ordenação no navegador; permitir reset.

CA-RF-030: Alterar preferências, reabrir, verificar persistência; URL explícita prevalece; reset restaura padrões.

Rastreabilidade: UC-002, UC-004, UC-007 | RN-045, RN-046, RN-047

## 03  Requisitos funcionais

RF-031 a RF-036  •  Prioridade obrigatória para v1.0. CA-RF-nnn é o critério de aceitação correspondente; a execução dos testes está pendente.

### RF-031  Painel privado

Centralizar obras, entidades, mídias, lixeira, auditoria, integrações e sistema; menu lateral, área de trabalho e atalhos. Formulário único por seções.

CA-RF-031: Proprietário acessa seções e edita formulário sem etapas obrigatórias; visitante não acessa operações privadas.

Rastreabilidade: UC-009, UC-010, UC-011, UC-023, UC-029, UC-042–044 | RN-048, RN-050

### RF-032  Dashboard

Apresentar totais por categoria/estado, atividades e saúde da aplicação; dashboard operacional sem gráficos decorativos.

CA-RF-032: Criar e publicar obra; contadores e eventos refletem os estados corretos.

Rastreabilidade: UC-010, UC-031 | RN-048

### RF-033  Autenticação administrativa

Autenticar proprietário único por usuário e senha, proteger sessões, limitar tentativas, auditar autenticação, exigir HTTPS na publicação e permitir recuperação via CLI.

CA-RF-033: Credenciais válidas autenticam; inválidas falham; expiração encerra sessão; recuperação redefine acesso; HTTPS e auditoria verificados.

Rastreabilidade: UC-009, UC-035 | RN-049, RN-050

### RF-034  CLI

Executar gestão, manutenção, automação e catalogação com suporte não interativo e saída JSON.

CA-RF-034: Criar rascunho sem interação e receber JSON válido; operação inválida não grava e retorna erro.

Rastreabilidade: UC-030, UC-031, UC-032, UC-033, UC-035 | RN-050, RN-051

### RF-035  API programática

Disponibilizar API documentada e versionada para interfaces e integrações.

CA-RF-035: Consultar contrato OpenAPI; executar operação autorizada e verificar validação equivalente à do painel.

Rastreabilidade: UC-033, UC-036, UC-037, UC-039 | RN-051, RN-053, RN-054, RN-055

### RF-036  Autorização de integrações

Autenticar integrações separadamente e restringir suas operações.

CA-RF-036: Credencial de agente cria rascunho, mas não publica sem autorização do proprietário; evento identifica agente.

Rastreabilidade: UC-017, UC-034, UC-036, UC-037, UC-039, UC-041 | RN-052, RN-053, RN-054, RN-055

## 03  Requisitos funcionais

RF-037 a RF-041  •  Prioridade obrigatória para v1.0. CA-RF-nnn é o critério de aceitação correspondente; a execução dos testes está pendente.

### RF-037  Fontes externas

Integrar múltiplos fornecedores substituíveis, configuráveis por categoria.

CA-RF-037: Consultar dois fornecedores configurados; desativar um sem impedir cadastro manual.

Rastreabilidade: UC-012, UC-029, UC-038 | RN-056, RN-057, RN-058, RN-059

### RF-038  Procedência

Registrar origem dos metadados e permitir revisão manual.

CA-RF-038: Recuperar metadados, visualizar fontes e corrigir valor sem perder referência de origem.

Rastreabilidade: UC-012, UC-040 | RN-058, RN-061

### RF-039  Atualização sob demanda

Permitir recuperar e comparar metadados sob solicitação, sem sincronização periódica.

CA-RF-039: Solicitar atualização, visualizar diferenças; negar substituição mantém dados; aceitar atualiza e audita.

Rastreabilidade: UC-012, UC-040 | RN-060, RN-061, RN-062, RN-063

### RF-040  Resiliência externa

Tratar indisponibilidade, limite, divergência e falhas de comunicação.

CA-RF-040: Simular timeout e limite de requisições; permitir alternativa ou entrada manual, sem afetar consulta pública.

Rastreabilidade: UC-012, UC-038 | RN-059, RN-064, RN-065, RN-066

### RF-041  Monitoramento de integrações

Registrar falhas, credenciais inválidas e limites nos logs administrativos.

CA-RF-041: Simular erro de credencial; log registra fornecedor e erro sem revelar segredo.

Rastreabilidade: UC-029, UC-032 | RN-058, RN-064, RN-065, RN-066

## 04  Regras de negócio

RN-001 a RN-014  •  Obrigatórias. A matriz da seção 03 estabelece vínculo com os RF e respectivos critérios.

| ID | Regra |
| --- | --- |
| RN-001 | Álbum avaliado como conjunto; faixas podem ser favoritas, sem nota. Singles independentes, em evolução futura. |
| RN-002 | Conclusão de jogo declarada pelo proprietário, sem exigir 100%, conquistas ou final. |
| RN-003 | Expansão tem registro e avaliação independentes; referência ao jogo base, ainda que não catalogado. |
| RN-004 | Cada temporada de anime recebe avaliação própria; episódios não recebem notas. |
| RN-005 | Somente unidades de anime integralmente concluídas entram no acervo. |
| RN-006 | Filmes de anime, OVAs, ONAs e especiais podem ser unidades independentes. |
| RN-007 | Entidades auxiliares têm ID único; detectar possíveis duplicidades e preservar vínculos. |
| RN-008 | Detectar possíveis obras duplicadas por título, autoria, categoria e lançamento. |
| RN-009 | Edições deluxe, remasters, relançamentos e plataformas da mesma obra compartilham registro; remakes, expansões e temporadas são distintos. |
| RN-010 | Duplicidade gera alerta, não bloqueio absoluto; proprietário pode confirmar continuidade. |
| RN-011 | Lixeira sem expiração automática. |
| RN-012 | ID público já atribuído nunca é reutilizado. |
| RN-013 | Restaurar cria nova versão privada; histórico preservado. Autosave não versiona; salvamentos explícitos e publicações versionam. |
| RN-014 | Auditoria exclusivamente administrativa. |

## 04  Regras de negócio

RN-015 a RN-028  •  Obrigatórias. A matriz da seção 03 estabelece vínculo com os RF e respectivos critérios.

| ID | Regra |
| --- | --- |
| RN-015 | Publicação exige experiência concluída e atributos obrigatórios válidos. |
| RN-016 | Somente registros publicados são públicos, inclusive por URL direta. |
| RN-017 | ID sequencial definitivo atribuído na primeira publicação e preservado. |
| RN-018 | Imagens autorizadas armazenadas na infraestrutura própria. |
| RN-019 | Somente imagens autênticas da obra; sem capa, exibir texto. Proibidas representações substitutas geradas por IA ou por composição automatizada. |
| RN-020 | Registrar origem e condições de utilização de imagens quando disponíveis. |
| RN-021 | Preservar análises no formato Markdown original. |
| RN-022 | Renderização Markdown deve impedir scripts e conteúdo malicioso. |
| RN-023 | Validar importação e apresentar erros antes da gravação dos registros inválidos. |
| RN-024 | Exportações utilizam formatos abertos e independentes do software. |
| RN-025 | Exportação não substitui backup de infraestrutura. |
| RN-026 | Precisões temporais: dia/mês/ano, mês/ano, ano ou desconhecida. |
| RN-027 | Permitir catalogação retrospectiva, inclusive com data desconhecida. |
| RN-028 | Não inventar datas ausentes. |

## 04  Regras de negócio

RN-029 a RN-042  •  Obrigatórias. A matriz da seção 03 estabelece vínculo com os RF e respectivos critérios.

| ID | Regra |
| --- | --- |
| RN-029 | Avaliação original representa a primeira experiência concluída. |
| RN-030 | Avaliação retrospectiva reconstrói a experiência original pela memória. |
| RN-031 | Exibir publicamente o tipo de avaliação; ambos têm mesma relevância. |
| RN-032 | Revisitas não substituem automaticamente avaliação ou análise principal; proprietário pode editar. |
| RN-033 | Revisitas possuem referência temporal, Markdown e título opcional; exibição cronológica. |
| RN-034 | Revisitas não geram nova obra nem novo ID público. |
| RN-035 | Revisitas exclusivamente escritas, sem novas notas ou classificação emocional. |
| RN-036 | URL identifica unicamente obra, mesmo com título idêntico. |
| RN-037 | Alteração de título preserva URL anterior por redirecionamento permanente se publicada. |
| RN-038 | Rascunhos, ocultos e excluídos não são públicos por URL. |
| RN-039 | Listagens resumidas; datas, contexto e análise na obra; análise após nota. Nota sem distinção cromática por valor. |
| RN-040 | Cada item permite acesso à URL individual. |
| RN-041 | Pesquisa, filtros, ordenação e página representados na URL. |
| RN-042 | Alteração de pesquisa ou filtro retorna à primeira página. |

## 04  Regras de negócio

RN-043 a RN-056  •  Obrigatórias. A matriz da seção 03 estabelece vínculo com os RF e respectivos critérios.

| ID | Regra |
| --- | --- |
| RN-043 | Ordenação alfabética crescente pelo título exibido como padrão inicial; preferência salva pode prevalecer. |
| RN-044 | Valores desconhecidos ao final em qualquer direção de ordenação. |
| RN-045 | Preferências armazenadas apenas no navegador. |
| RN-046 | Parâmetros explícitos da URL prevalecem sobre preferências locais. |
| RN-047 | Permitir restaurar preferências padrão. |
| RN-048 | Ambiente administrativo separado da interface pública em permissões e identidade visual; foco operacional. |
| RN-049 | Hash seguro de senhas, sessões protegidas, limite de tentativas, auditoria de autenticação e HTTPS na publicação. |
| RN-050 | Operações administrativas exigem autenticação apropriada à interface; CLI local não implica root do SO. |
| RN-051 | Painel, CLI e API compartilham regras, validações e auditoria. |
| RN-052 | Agentes preparam metadados e rascunhos; nota, sentimentos e reflexão são de responsabilidade do autor. |
| RN-053 | Agentes podem consultar, recuperar metadados, cadastrar e preparar rascunhos conforme permissão. |
| RN-054 | Publicação exige autorização explícita individual em qualquer interface; autosave e restauração não publicam. |
| RN-055 | Auditoria identifica a integração responsável por operações automatizadas. |
| RN-056 | Nenhum fornecedor externo é indispensável ao funcionamento do sistema. |

## 04  Regras de negócio

RN-057 a RN-066  •  Obrigatórias. A matriz da seção 03 estabelece vínculo com os RF e respectivos critérios.

| ID | Regra |
| --- | --- |
| RN-057 | Priorizar fontes gratuitas ou abertas; contratação paga só com autorização explícita. |
| RN-058 | Respeitar licenças, condições de uso e limites de requisições. |
| RN-059 | Indisponibilidade externa não impede cadastro manual nem compromete registros existentes. |
| RN-060 | Não executar sincronizações externas periódicas automáticas. |
| RN-061 | Armazenar metadados localmente conforme condições de utilização. |
| RN-062 | Apresentar diferenças e exigir autorização antes de substituir metadados. |
| RN-063 | Consulta pública não gera requisições a fornecedores de metadados. |
| RN-064 | Isolar falhas externas do acervo público e catalogação manual. |
| RN-065 | Limitar reconexões e respeitar limites do fornecedor. |
| RN-066 | Não contratar serviços ou ativar recursos tarifados automaticamente. |

## 05  Requisitos não funcionais

RNF-001 a RNF-008  •  Obrigatórios; metas preliminares e exceções indicadas. Cada CA-RNF é critério de verificação proposto.

### RNF-001  Eficiência

Baixo consumo de recursos, compatível com máquina local e infraestrutura pequena.

CA-RNF-001: Medir CPU, RAM e disco no cenário de referência; limites serão fixados na arquitetura.

### RNF-002  Portabilidade

Executar localmente e migrar para VPS/servidor sem alteração significativa de código ou perda de dados.

CA-RNF-002: Migrar instalação de teste e comparar acervo e funcionamento.

### RNF-003  Desempenho

Metas preliminares: 10 mil obras, 50 visitantes simultâneos, LCP até 2,5 s, p95 API interna e pesquisa até 500 ms; imagens sob demanda e otimizadas, cache quando pertinente. Animações não bloqueiam a navegação.

CA-RNF-003: Executar carga e medição em ambiente documentado; aferir metas separadamente, sem incluir latência de fornecedor.

### RNF-004  Escalabilidade

Ampliar recursos gradualmente sem complexidade ou custo prematuro.

CA-RNF-004: Documentar procedimento de aumento de recursos e testar sem alteração de regras de negócio.

### RNF-005  Backup e recuperação

Backup diário automático e manual via painel/CLI; dados, mídias, históricos e configurações necessárias.

CA-RNF-005: Gerar backup e restaurar instalação de teste; comparar registros e imagens.

### RNF-006  Retenção

7 diários, 4 semanais e 12 mensais.

CA-RNF-006: Simular calendário e verificar retenção por classe.

### RNF-007  Integridade de backup

Verificar cada backup, registrar falhas e restaurar via CLI; testar recuperação periodicamente.

CA-RNF-007: Corromper cópia de teste; verificação sinaliza falha; restaurar cópia íntegra.

### RNF-008  Destino externo

Permitir configurar destino externo, inicialmente diretório local dedicado.

CA-RNF-008: Configurar destino independente e verificar cópia recuperável.

## 05  Requisitos não funcionais

RNF-009 a RNF-016  •  Obrigatórios; metas preliminares e exceções indicadas. Cada CA-RNF é critério de verificação proposto.

### RNF-009  Observabilidade

Observabilidade nativa de disponibilidade, integridade e desempenho, sem stack externa obrigatória.

CA-RNF-009: Simular falha interna e observar estado e métricas disponíveis.

### RNF-010  Logs

Estruturados, temporais, rotativos; níveis DEBUG/INFO/WARNING/ERROR/CRITICAL; não registrar segredos.

CA-RNF-010: Gerar eventos, inspecionar campos e rotação; verificar ausência de credenciais e tokens.

### RNF-011  Health check

Verificar saúde da aplicação e dependências internas, incluindo banco e armazenamento.

CA-RNF-011: Desconectar banco em teste; health indica degradação; recuperar conexão.

### RNF-012  Monitoramento

Painel e CLI mostram saúde, disco, backups, latência e erros; métricas de recursos conforme ambiente.

CA-RNF-012: Consultar as duas interfaces e comparar estados; simular falha de backup.

### RNF-013  Alertas

Gerar eventos operacionais de disponibilidade, segurança, desempenho, armazenamento, backup e integridade.

CA-RNF-013: Simular falhas representativas; alertas são registrados quando componente monitor permanece ativo.

### RNF-014  Severidade

Classificar alertas por severidade e prioridade.

CA-RNF-014: Gerar alerta crítico e alerta médio; classificação diferenciada.

### RNF-015  Histórico de incidentes

Registrar data/hora, componente, descrição, severidade e situação.

CA-RNF-015: Abrir e resolver incidente; histórico mantém ocorrência e estado.

### RNF-016  Notificações extensíveis

Preparar canais futuros Telegram, webhooks e monitoramento externo.

CA-RNF-016: Verificar contrato de integração e testar emissão para adaptador de teste; canais reais futuros.

## 05  Requisitos não funcionais

RNF-017 a RNF-024  •  Obrigatórios; metas preliminares e exceções indicadas. Cada CA-RNF é critério de verificação proposto.

### RNF-017  Qualidade de código

Simplicidade, legibilidade, eficiência, manutenção humana, sem abstrações e duplicação desnecessárias.

CA-RNF-017: Revisão humana e análise estática; justificativa para complexidade adicional.

### RNF-018  Padrões de código

Inglês, nomenclatura descritiva, tipagem quando suportada, comentários úteis, formatação automatizada; referências iniciais: linha 100 caracteres, função 50 linhas, arquivo 300, complexidade 10; cobertura do núcleo 80%.

CA-RNF-018: Executar lint, formatação e cobertura; exceções de tamanho/complexidade justificadas. Limites finais na convenção técnica.

### RNF-019  Princípios

KISS, DRY, YAGNI, SOLID quando pertinente, separação de responsabilidades, Fail Fast e Secure by Design. Separar estilos públicos, administrativos, componentes funcionais e lógica.

CA-RNF-019: Revisão de design e código registra aderência ou exceção justificada.

### RNF-020  Independência de IA

Aplicação executável, testável, diagnosticável e mantida sem LLM.

CA-RNF-020: Executar instalação, testes e operações essenciais sem credenciais de IA.

### RNF-021  SDD

Especificação, esclarecimento, plano, tarefas, análise de consistência, implementação, verificação e aprovação humana.

CA-RNF-021: Selecionar funcionalidade e verificar spec, plano, tarefas, critérios, testes e revisão rastreáveis.

### RNF-022  Governança de agentes

Agentes respeitam specs, padrões e ADRs; não introduzem dependências ou mudanças de contratos/arquitetura sem autorização.

CA-RNF-022: Revisar mudança de teste e comprovar autorização para alteração de dependência ou contrato.

### RNF-023  ECC

Usar ECC no desenvolvimento, sem dependência de runtime; selecionar recursos e fixar versão revisada.

CA-RNF-023: Executar aplicação e testes sem ECC; documentar versão e configuração de desenvolvimento.

### RNF-024  Idiomas

Inglês em código, comentários, banco, API, CLI, commits e logs; português em documentação e interfaces; análises livres.

CA-RNF-024: Revisar amostra de código, interface, documentação e logs.

## 05  Requisitos não funcionais

RNF-025 a RNF-032  •  Obrigatórios; metas preliminares e exceções indicadas. Cada CA-RNF é critério de verificação proposto.

### RNF-025  Internacionalização

Separar textos de interface da lógica; outros idiomas fora da v1.0.

CA-RNF-025: Adicionar tradução de teste sem modificar lógica de negócio.

### RNF-026  Privacidade

Sem publicidade, rastreamento comportamental ou comercialização de dados; coleta operacional mínima.

CA-RNF-026: Inspecionar requisições, cookies e scripts durante navegação pública.

### RNF-027  Recursos locais

Hospedar localmente fontes (Barlow Condensed, Source Serif 4 e IBM Plex Mono), bibliotecas e imagens autorizadas.

CA-RNF-027: Verificar carregamento público sem dependências externas desnecessárias.

### RNF-028  Telemetria

Telemetria externa desligada por padrão; logs de acesso com retenção configurável.

CA-RNF-028: Inspecionar configuração inicial e testar expiração de logs.

### RNF-029  Acessibilidade

WCAG 2.2 AA: teclado, contraste, semântica, texto alternativo, tecnologia assistiva e movimento reduzido.

CA-RNF-029: Auditoria automatizada e manual dos fluxos públicos e privados, com teclado, leitor de tela e movimento reduzido.

### RNF-030  Compatibilidade

Desktop, tablet e celular; Chrome, Firefox, Edge e Safari modernos. Fluxos públicos e administrativos completos em mobile.

CA-RNF-030: Testar fluxos críticos, inclusive cadastro, escrita, prévia e publicação mobile, em matriz de navegadores e tamanhos.

### RNF-031  SEO e compartilhamento

Metadados por obra, sitemap, URL canônica, Open Graph; apenas conteúdo publicado indexável.

CA-RNF-031: Validar HTML e sitemap; ocultar obra e verificar remoção dos índices fornecidos pelo site.

### RNF-032  Consistência visual

Design System conforme ACV-004: brutalismo editorial imersivo, tokens, temas, componentes funcionais consistentes e expressivos livres; painel neutro e independente.

CA-RNF-032: Inspecionar temas, páginas, estados especiais e movimento; validar identidade, acessibilidade e aprovação autoral.

## 06  Casos de uso

Fluxos derivados para validação. UC-036 a UC-041 descrevem contratos previstos para agentes; o agente efetivo é evolução futura.

### UC-001  Acessar início

Ator: Visitante. Pré-condições: Site disponível.

Fluxo principal: Abrir início; apresentar identidade, categorias e registros recentes.

Alternativo: Sem registros: apresentar estado vazio. Pós-condição: Página inicial acessível.

Requisitos: RF-024, RF-025 | ACV-002 §05.1/07.1

### UC-002  Consultar acervo

Ator: Visitante. Pré-condições: Site disponível.

Fluxo principal: Abrir acervo; listar publicadas; alternar lista/galeria e navegar páginas.

Alternativo: Sem resultados: apresentar estado vazio. Pós-condição: Consulta apresentada.

Requisitos: RF-025, RF-028, RF-029, RF-030

### UC-003  Pesquisar obras

Ator: Visitante. Pré-condições: Acervo acessível.

Fluxo principal: Informar termo; normalizar e consultar título/autoria; apresentar resultados.

Alternativo: Sem correspondência: informar ausência. Pós-condição: Consulta filtrada.

Requisitos: RF-026, RF-027, RF-028

### UC-004  Filtrar e ordenar

Ator: Visitante. Pré-condições: Acervo acessível.

Fluxo principal: Selecionar critérios; combinar filtros; atualizar URL e resultados; navegar páginas.

Alternativo: Limpar filtros restaura consulta padrão. Pós-condição: Consulta reproduzível.

Requisitos: RF-027, RF-028, RF-029, RF-030

### UC-005  Consultar obra

Ator: Visitante. Pré-condições: Obra publicada.

Fluxo principal: Acessar URL; mostrar ficha, nota, emoções, análise (título opcional), contexto e revisitas cronológicas.

Alternativo: URL antiga redireciona; obra privada indisponível. Pós-condição: Detalhes exibidos.

Requisitos: RF-001, RF-022, RF-023, RF-024, RF-025

### UC-006  Revelar spoilers

Ator: Visitante. Pré-condições: Análise com spoiler.

Fluxo principal: Acionar controle; revelar trecho; permitir ocultar.

Alternativo: Sem spoiler: não exibir controle. Pós-condição: Preferência aplicada ao trecho.

Requisitos: RF-018

## 06  Casos de uso

Fluxos derivados para validação; agentes externos efetivos são evolução futura.

### UC-007  Preferências

Ator: Visitante. Pré-condições: Navegador disponível.

Fluxo principal: Alterar tema, modo, tamanho ou ordenação; gravar localmente.

Alternativo: Armazenamento indisponível: usar padrão da sessão; reset restaura padrões. Pós-condição: Preferência aplicada.

Requisitos: RF-030

### UC-008  Consultar manifesto

Ator: Visitante. Pré-condições: Site disponível.

Fluxo principal: Abrir Sobre; ler propósito, filosofia, metodologia e transformação; menção nominal sem biografia/foto.

Alternativo: Conteúdo ainda não definido: não aprovar lançamento. Pós-condição: Manifesto exibido.

Requisitos: RF-025, RF-042 | ACV-002 §05.1/07.1; ACV-004 06.5–06.6

### UC-009  Autenticar-se

Ator: Proprietário. Pré-condições: Conta única configurada.

Fluxo principal: Informar credenciais; validar; abrir sessão.

Alternativo: Credencial inválida ou limite atingido: rejeitar. Pós-condição: Sessão autenticada.

Requisitos: RF-031, RF-033

### UC-010  Consultar dashboard

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Abrir painel; consultar totais, estados e eventos.

Alternativo: Dependência indisponível: indicar falha. Pós-condição: Indicadores disponíveis.

Requisitos: RF-031, RF-032

### UC-011  Cadastrar obra

Ator: Proprietário. Pré-condições: Proprietário autenticado; experiência concluída.

Fluxo principal: Selecionar categoria; preencher formulário único; criar entidades; validar duplicidade; salvar.

Alternativo: Dados incompletos: salvar rascunho; duplicidade: confirmar ou cancelar. Pós-condição: Rascunho criado.

Requisitos: RF-001, RF-002, RF-003, RF-004, RF-006, RF-013, RF-021, RF-031

### UC-012  Recuperar metadados

Ator: Proprietário. Pré-condições: Proprietário autenticado; fornecedor configurado.

Fluxo principal: Pesquisar; selecionar resultado; comparar; confirmar dados.

Alternativo: Falha: outra fonte ou cadastro manual. Pós-condição: Dados validados e procedência preservada.

Requisitos: RF-037, RF-038, RF-039, RF-040

## 06  Casos de uso

Fluxos derivados para validação. UC-036 a UC-041 descrevem contratos previstos para agentes; o agente efetivo é evolução futura.

### UC-013  Gerenciar imagens

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Importar por fonte, upload ou URL; validar; otimizar e salvar.

Alternativo: Falha ou restrição: informar; permitir seguir sem imagem. Pós-condição: Imagem autêntica vinculada ou registro sem imagem.

Requisitos: RF-014, RF-015

### UC-014  Registrar avaliação e análise

Ator: Proprietário. Pré-condições: Rascunho de experiência concluída.

Fluxo principal: Informar nota, sentimentos, tipo, data e Markdown; título editorial opcional; salvar.

Alternativo: Campos inválidos: mostrar erros. Pós-condição: Experiência registrada.

Requisitos: RF-001, RF-002, RF-003, RF-004, RF-016, RF-018, RF-021, RF-022

### UC-015  Salvar rascunho

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Preencher parcial; salvar manualmente ou automaticamente; retomar sem alterar publicação.

Alternativo: Falha de gravação: informar, não confirmar sucesso. Pós-condição: Rascunho privado.

Requisitos: RF-012, RF-013, RF-017

### UC-016  Pré-visualizar

Ator: Proprietário. Pré-condições: Rascunho acessível ao proprietário.

Fluxo principal: Gerar prévia fiel da página pública com ficha e Markdown.

Alternativo: Conteúdo inválido: informar ou renderizar de forma segura. Pós-condição: Prévia privada.

Requisitos: RF-017

### UC-017  Publicar obra

Ator: Proprietário. Pré-condições: Proprietário autenticado; experiência concluída; campos válidos.

Fluxo principal: Validar; confirmar; atribuir ID na primeira publicação; gerar URL e auditar.

Alternativo: Campo inválido: manter privado; sem autorização: recusar. Pós-condição: Obra publicada.

Requisitos: RF-001, RF-012, RF-024, RF-036

### UC-018  Editar obra

Ator: Proprietário. Pré-condições: Proprietário autenticado; registro existente.

Fluxo principal: Alterar campos; validar; salvar nova versão privada; auditar; publicar apenas via UC-017.

Alternativo: Erro: preservar versão anterior. Pós-condição: Alterações privadas; versão pública intacta.

Requisitos: RF-010, RF-011, RF-013, RF-017, RF-024

## 06  Casos de uso

Fluxos derivados para validação. UC-036 a UC-041 descrevem contratos previstos para agentes; o agente efetivo é evolução futura.

### UC-019  Ocultar obra

Ator: Proprietário. Pré-condições: Proprietário autenticado; obra publicada.

Fluxo principal: Solicitar ocultação; confirmar; retirar do público.

Alternativo: Sem confirmação: manter estado. Pós-condição: Obra oculta; ID preservado.

Requisitos: RF-012, RF-024

### UC-020  Excluir obra

Ator: Proprietário. Pré-condições: Proprietário autenticado; obra existente.

Fluxo principal: Solicitar exclusão; encaminhar à lixeira; retirar do público.

Alternativo: Cancelar: manter registro. Pós-condição: Obra excluída logicamente.

Requisitos: RF-007, RF-012

### UC-021  Restaurar obra

Ator: Proprietário. Pré-condições: Proprietário autenticado; obra na lixeira.

Fluxo principal: Selecionar; restaurar dados e vínculos; preservar ID.

Alternativo: Inconsistência: informar; não restaurar parcialmente. Pós-condição: Registro recuperado.

Requisitos: RF-008, RF-012

### UC-022  Excluir definitivamente

Ator: Proprietário. Pré-condições: Proprietário autenticado; obra na lixeira.

Fluxo principal: Selecionar; confirmar explicitamente; eliminar registro.

Alternativo: Cancelar: preservar na lixeira. Pós-condição: Registro removido, ID reservado.

Requisitos: RF-009

### UC-023  Gerenciar entidades

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Consultar, criar, editar ou excluir entidades; validar vínculos.

Alternativo: Duplicidade ou vínculo inválido: alertar ou rejeitar exclusão inconsistente. Pós-condição: Entidades consistentes.

Requisitos: RF-005, RF-006, RF-031

### UC-024  Adicionar reflexão

Ator: Proprietário. Pré-condições: Proprietário autenticado; obra existente.

Fluxo principal: Registrar referência temporal, Markdown e título opcional; salvar.

Alternativo: Texto inválido: informar. Pós-condição: Revisita vinculada; nota principal intacta.

Requisitos: RF-016, RF-023

## 06  Casos de uso

Fluxos derivados para validação. UC-036 a UC-041 descrevem contratos previstos para agentes; o agente efetivo é evolução futura.

### UC-025  Consultar histórico

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Selecionar registro; consultar operações e comparar versões privadas.

Alternativo: Sem histórico: informar. Pós-condição: Histórico privado exibido.

Requisitos: RF-010, RF-011

### UC-026  Restaurar versão

Ator: Proprietário. Pré-condições: Proprietário autenticado; versão disponível.

Fluxo principal: Selecionar versão; confirmar; gerar nova versão privada e auditar.

Alternativo: Falha: manter versão atual. Pós-condição: Versão privada restaurada; publicação intacta.

Requisitos: RF-011

### UC-027  Importar registros

Ator: Proprietário. Pré-condições: Proprietário autenticado; JSON disponível.

Fluxo principal: Carregar; validar; apontar duplicidades; confirmar itens válidos.

Alternativo: Erros: impedir gravação dos itens inválidos. Pós-condição: Importação informada.

Requisitos: RF-019

### UC-028  Exportar registros

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Selecionar registro, conjunto ou acervo e formato; gerar arquivo.

Alternativo: Falha: informar sem fornecer arquivo incompleto como válido. Pós-condição: Arquivo disponível.

Requisitos: RF-020

### UC-029  Gerenciar integrações

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Configurar, testar, desativar fontes; consultar erros.

Alternativo: Credencial inválida: informar sem expor segredo. Pós-condição: Configuração aplicada.

Requisitos: RF-031, RF-037, RF-041

### UC-030  Gerenciar backups

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Configurar destino; gerar backup; verificar integridade; restaurar via CLI.

Alternativo: Falha ou corrupção: registrar e recusar restauração inválida. Pós-condição: Backup verificado ou restauração concluída.

Requisitos: RF-034 | RNF-005 a RNF-008

## 06  Casos de uso

Fluxos derivados para validação. UC-036 a UC-041 descrevem contratos previstos para agentes; o agente efetivo é evolução futura.

### UC-031  Monitorar saúde

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Consultar estado de componentes e métricas por painel/CLI.

Alternativo: Componente falho: mostrar degradação. Pós-condição: Estado operacional apresentado.

Requisitos: RF-032, RF-034 | RNF-009 a RNF-016

### UC-032  Consultar logs e alertas

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Filtrar e consultar eventos, falhas e alertas.

Alternativo: Sem eventos: apresentar estado vazio. Pós-condição: Diagnóstico disponível.

Requisitos: RF-034, RF-041 | RNF-009 a RNF-016

### UC-033  Administrar via CLI

Ator: Proprietário. Pré-condições: Acesso administrativo autorizado.

Fluxo principal: Executar comando; aplicar regras; retornar status/JSON; auditar.

Alternativo: Operação inválida: erro estruturado. Pós-condição: Resultado verificável.

Requisitos: RF-010, RF-034, RF-035

### UC-034  Gerenciar credenciais de integração

Ator: Proprietário. Pré-condições: Proprietário autenticado.

Fluxo principal: Criar, configurar permissões e revogar credencial.

Alternativo: Permissão inválida: rejeitar. Pós-condição: Credencial com escopo definido.

Requisitos: RF-036

### UC-035  Recuperar acesso

Ator: Proprietário. Pré-condições: Acesso administrativo local autorizado.

Fluxo principal: Executar recuperação via CLI; redefinir senha.

Alternativo: Sem autorização: rejeitar. Pós-condição: Acesso restabelecido.

Requisitos: RF-033, RF-034

### UC-036  Autenticar integração

Ator: Agente de automação. Pré-condições: Credencial configurada.

Fluxo principal: Apresentar credencial; validar escopo.

Alternativo: Inválida ou revogada: rejeitar. Pós-condição: Identidade programática reconhecida.

Requisitos: RF-035, RF-036

## 06  Casos de uso

Fluxos derivados para validação. UC-036 a UC-041 descrevem contratos previstos para agentes; o agente efetivo é evolução futura.

### UC-037  Consultar registros

Ator: Agente de automação. Pré-condições: Agente autorizado.

Fluxo principal: Consultar registros permitidos para identificar obra existente.

Alternativo: Sem acesso: rejeitar. Pós-condição: Dados autorizados retornados.

Requisitos: RF-035, RF-036

### UC-038  Pesquisar metadados

Ator: Agente de automação. Pré-condições: Agente autorizado; fonte configurada.

Fluxo principal: Pesquisar fontes; retornar candidatos e procedência.

Alternativo: Falha externa: retornar erro ou alternativa. Pós-condição: Candidatos disponíveis.

Requisitos: RF-037, RF-040

### UC-039  Criar rascunho

Ator: Agente de automação. Pré-condições: Agente autorizado; experiência concluída declarada.

Fluxo principal: Enviar metadados; validar; verificar duplicidades; salvar rascunho.

Alternativo: Dados inválidos ou duplicidade: reportar para resolução. Pós-condição: Rascunho privado.

Requisitos: RF-013, RF-035, RF-036

### UC-040  Atualizar metadados

Ator: Agente de automação. Pré-condições: Agente autorizado.

Fluxo principal: Recuperar dados; comparar; obter autorização de sobrescrita; aplicar e auditar.

Alternativo: Negação ou falha: preservar dados. Pós-condição: Metadados atualizados sob autorização.

Requisitos: RF-038, RF-039

### UC-041  Solicitar publicação

Ator: Agente de automação. Pré-condições: Agente autorizado; rascunho existente.

Fluxo principal: Solicitar validação do proprietário; confirmar autorização explícita; publicar por fluxo UC-017.

Alternativo: Sem autorização ou dados inválidos: manter privado. Pós-condição: Publicação autorizada ou rascunho preservado.

Requisitos: RF-012, RF-024, RF-036

## 07  Validação e processo SDD

### 7.1  Matriz e identificação de testes

A seção 03 e a seção 08 vinculam RF, UC, RN e CA; seção 05 vincula RNF e CA-RNF. A seção 06 e a seção 08 oferecem a visão inversa UC → RF. Convenção de testes: TC-RF-nnn-xx e TC-RNF-nnn-xx; TC-RN-nnn-01 por regra. IDs são reservas, não resultados. Casos transversais podem gerar testes adicionais.

| Critério | Casos de teste planejados | Evidência esperada |
| --- | --- | --- |
| CA-RF-012 | TC-RF-012-01/02 | Publicação válida; rascunho inválido permanece privado. |
| CA-RF-024 | TC-RF-024-01/02/03 | URL única; redirecionamento; bloqueio de URL privada. |
| CA-RF-029 | TC-RF-029-01/02 | Padrão A–Z; ordenação alternativa com desconhecidos ao final. |
| CA-RNF-003 | TC-RNF-003-01/02 | Relatório de carga e métricas p95/LCP. |
| CA-RNF-020 | TC-RNF-020-01 | Execução sem LLM ou ECC. |

### 7.2  Critérios em Gherkin (exemplo)

Feature: Publicação de obra
  Scenario: Publicar registro válido
    Given o proprietário está autenticado e a experiência foi concluída
    And os atributos obrigatórios são válidos
    When o proprietário confirma a publicação
    Then o registro recebe identificador permanente e URL pública
    And a operação é registrada na auditoria
  Scenario: Recusar publicação incompleta
    Given um rascunho sem nota obrigatória
    When o proprietário tenta publicar
    Then o sistema informa o erro e mantém o registro privado

Gherkin será usado quando pertinente; não é obrigatório adotar framework BDD. Cada especificação de funcionalidade deverá detalhar cenários positivos, negativos e limites. Testes automatizados sempre que possível; critérios não automatizáveis terão evidência manual documentada.

### 7.3  Fluxo oficial

Constitution → Specify → Clarify → Plan → Tasks → Analyze → Implement (ECC/TDD) → Verify → Human Approval → Release. O proprietário valida código, comportamento e decisões; IA não é dependência de execução.

## 07  Governança e pendências

### 7.4  Engenharia e definição de pronto

Git, releases SemVer, documentação junto ao código, OpenAPI, ADRs, migrations versionadas, configurações separadas, dependências fixadas e verificadas, ambientes de desenvolvimento/teste/produção, CI/CD, linters, formatadores, testes unitários, integração e E2E. Cobertura inicial do núcleo de negócio: 80%. Pronto = implementado, testado, documentado, revisado por humano e com critérios atendidos. README.md, AGENTS.md, CONSTITUTION.md, CONTRIBUTING.md, CODING_STANDARDS.md, ARCHITECTURE.md, CHANGELOG.md, SECURITY.md e .editorconfig são propostas de organização. A versão e os recursos do ECC serão selecionados e revisados.

### 7.5  Pendências para esclarecimento e arquitetura

| Tema | Decisão a validar |
| --- | --- |
| Dados e consistência | Formato final do ID; regras de desempate, ordenação com datas parciais, estado após restauração, exclusão definitiva versus retenção de auditoria/backup; nota e sentimentos exigidos apenas na publicação; desempate para títulos iguais. |
| Importação e exportação | Esquema JSON, comportamento de lote e duplicidades, preservação/reatribuição de IDs, escopo de exportação de privados, versões e backups. |
| Interface e conteúdo | Manifesto/assinatura finais, ativos e licenças, sintaxe Markdown e spoiler, validação visual, contraste, dispositivos e evidências WCAG; diretrizes no ACV-004. |
| Arquitetura e operação | Stack, armazenamento, fornecedores/licenças, contrato API/CLI, credenciais e autorização de publicação, HTTPS obrigatório na publicação e isolamento futuro, hardware, SLOs, RPO/RTO, limiares de alertas, retenção de logs. |
| Qualidade e SDD | Limites definitivos por linguagem, configuração ECC, cadência de teste de restauração, casos de teste executáveis e evidências de aceitação. |

### 7.6  Complementos de segurança para revisão

Validar uploads e URLs contra conteúdo malicioso e acesso indevido a rede interna; proteger sessão, CSRF, segredos e credenciais de integração; proteger dados privados também em cache, mídia e indexação; não executar aplicação com privilégios root do SO. Detalhes serão especificados em arquitetura e testes. São refinamentos propostos, não escolhas de tecnologia.

### 7.7  Referências metodológicas

GitHub Spec Kit: https://github.com/github/spec-kit
ECC: https://github.com/affaan-m/ecc
Kiro: https://kiro.dev/
Cucumber / BDD: https://cucumber.io/docs/bdd/
WCAG 2.2: https://www.w3.org/TR/WCAG22/

Aprovação formal: revisão da v1.1 pelo proprietário pendente. Decisões conceituais de design aprovadas; implementação, protótipo e execução de testes ainda pendentes.

## 08  Complementos da revisão v1.1

Requisitos adicionais obrigatórios da versão 1.0, derivados do ACV-004. Os IDs RF-001 a RF-041, RN-001 a RN-066, RNF-001 a RNF-032 e UC-001 a UC-041 permanecem estáveis.

### RF-042  Conteúdo autoral do portal

Editar privadamente os textos da homepage e manifesto e disponibilizar alterações mediante publicação explícita. A composição visual permanece no código. O manifesto contém propósito, origem filosófica, metodologia e evolução; apenas menção nominal do autor, sem biografia ou foto.

CA-RF-042: Editar e pré-visualizar textos; confirmar publicação; conferir conteúdo público e ausência de editor visual e apresentação pessoal.

Rastreabilidade: UC-042, UC-001, UC-008 | RN-048, RN-054, RN-067 | ACV-004 06.1–06.6, 09.4

### RF-043  Operações administrativas em massa

Pesquisar, ordenar, filtrar e selecionar múltiplos registros no painel. Permitir ocultação, alteração de classificações, exportação e envio à lixeira. Publicação e exclusão definitiva somente com confirmação individual. Validar permissões e regras por registro e auditar resultados.

CA-RF-043: Selecionar registros, executar cada ação permitida, verificar efeitos por item e auditoria; publicação e exclusão definitiva em massa indisponíveis.

Rastreabilidade: UC-043, UC-019, UC-020, UC-028 | RN-011, RN-012, RN-051, RN-054, RN-068 | ACV-004 09.2

### RF-044  Modo de concentração

Oferecer editor convencional e modo de concentração sem menus e informações secundárias. Compartilhar conteúdo, Markdown, autosave e prévia; alternar sem perda de dados, inclusive em mobile.

CA-RF-044: Escrever, alternar modos, reabrir rascunho e comparar conteúdo; executar em desktop e celular sem alteração pública.

Rastreabilidade: UC-044, UC-014, UC-015, UC-016 | RN-021, RN-022, RN-069 | ACV-004 09.1

## 08  Regras e qualidade visual

### Regras adicionais

RN-067 | A marca e a estética são evolutivas; mudanças visuais ocorrem pelo código, com Git, testes e implantação. Painel edita conteúdo textual, não layouts ou temas.

RN-068 | Ações em massa limitadas às previstas no RF-043; regras e auditoria aplicadas por registro. Não permitem publicação nem exclusão definitiva em massa.

RN-069 | Edição, autosave e restauração permanecem privados até publicação explícita. A versão pública permanece estável enquanto houver alterações pendentes; ocultação e exclusão continuam operações explícitas de visibilidade.

### RNF-033  Evolução e independência estética

Centralizar tokens de cor, tipografia, espaçamento, grid, bordas, contraste e movimento. Separar apresentação pública, painel, componentes e regras de negócio. Logotipo e linguagem gráfica podem mudar integralmente. Sem motor de eras ou construtor visual na V1.0.

CA-RNF-033: Inspecionar separação e realizar alteração visual de teste sem mudança em regras de negócio ou painel; verificar documentação, Git e testes.

### RNF-034  Tratamento artístico integral

Aplicar brutalismo editorial imersivo em temas claro e escuro, com paleta e tipografia do ACV-004. Categorias podem ter composições próprias. Notas têm tratamento uniforme; capas originais preservadas. Estados de erro, vazio, carregamento, manutenção e notificações recebem tratamento coerente. Interface privada neutra e objetiva.

CA-RNF-034: Inspecionar todas as páginas, categorias, temas e estados em desktop/mobile; comparar notas distintas e registros sem capa; registrar aprovação autoral.

### RNF-035  Movimento e silêncio

Abertura breve na homepage, com linguagem de impressão, colagem e tipografia; sem bloquear conteúdo. Movimento reduzido respeitado. V1.0 sem áudio. Efeitos alheios à direção vigente não devem comprometer a coerência artística.

CA-RNF-035: Testar navegação durante abertura, preferência de movimento reduzido, ausência de áudio e fluidez; aferir metas RNF-003.

## 08  Casos de uso adicionais

### UC-042  Editar conteúdo do portal

Ator: Proprietário. Pré-condição: Autenticado. Fluxo: abrir conteúdo da homepage ou manifesto; editar texto; pré-visualizar; confirmar publicação; auditar. Alternativo: cancelar ou falhar mantém conteúdo público anterior. Pós-condição: Conteúdo publicado ou edição privada preservada.

Requisitos: RF-042, RF-010, RF-017, RF-031.

### UC-043  Gerenciar seleção de registros

Ator: Proprietário. Pré-condição: Autenticado. Fluxo: pesquisar/filtrar; selecionar registros; escolher ação permitida; validar e executar; apresentar resultado por item e auditar. Alternativo: item inválido não sofre alteração; operação não permitida é recusada. Pós-condição: Resultado verificável por registro.

Requisitos: RF-043, RF-007, RF-010, RF-012, RF-020, RF-031.

### UC-044  Escrever em concentração

Ator: Proprietário. Pré-condição: Registro em edição. Fluxo: abrir editor; ativar concentração; escrever com Markdown; salvar automaticamente; pré-visualizar; voltar ao formulário. Alternativo: falha de salvamento informada; conteúdo não é publicado. Pós-condição: Rascunho compartilhado preservado.

Requisitos: RF-044, RF-013, RF-016, RF-017, RF-031.

### Critérios transversais de regressão

TC-RF-015-02: registro sem capa aparece sem substituta em lista, galeria, ficha, prévia e compartilhamento (metadados sem imagem inventada). TC-RF-012-03: edição privada não vaza por página, API pública, cache, mídia ou indexação; confirmar publicação altera somente a versão autorizada. TC-RF-011-02: autosave não cria versões; salvar explicitamente, comparar e restaurar preserva histórico.

TC-RF-043-02: tentar publicar/excluir definitivamente seleção múltipla; negar e preservar registros. TC-RNF-034-02: comparar experiência pública em claro/escuro e estados especiais; validar ausência de hierarquia cromática das notas. Cenários planejados, não executados.

## 08  Registro de alterações e validação

### Rastreabilidade da revisão

| Origem (ACV-004) | Impacto nesta versão |
| --- | --- |
| 01–05 / 07.1–07.5 | RF-030; RNF-003/019/027/029/030/032–035; RN-067 |
| 06.1–06.6 / 08.1–08.2 | RF-025/042; UC-001/005/008/042; RN-039; RNF-034 |
| 06.3 / 08.4 | RF-014/015; RN-018–020; UC-013; dicionário e testes de ausência |
| 06.4 / 08.3 / 08.5 | RF-001/016/018/023; RN-021/022/033; UC-005/014/024 |
| 06.7–06.9 / 09.1 | RF-013/016/017/031/032/044; UC-010/011/015/016/044 |
| 09.2 | RF-007/009/010/012/020/043; RN-054/068; UC-043 |
| 09.3 | RF-011/012/013/017; RN-013/069; UC-018/025/026 |
| 09.4 / 10 | RF-042; RN-067; RNF-033; estratégia e aceitação de protótipo |

### Linha de base e pendências

Total: 44 RF, 69 RN, 35 RNF e 44 UC. Há 79 critérios principais (44 CA-RF e 35 CA-RNF), além de cenários derivados. Os 31 itens conceituais do ACV-004 são referência vinculada, não evidência de implementação.

Próximo passo: protótipo navegável em HTML/CSS/JS, dados demonstrativos, sem backend, com imagens de obras apenas autênticas e autorizadas. Validar desktop/mobile, estados, navegação, acessibilidade e aprovação autoral; registrar resultados antes do ACV-005. A stack definitiva não é definida pelo protótipo.

Decisões de implementação ainda abertas: sintaxe das extensões Markdown, atomicidade de lotes, política de concorrência e conflitos de edição, retenção e formato de versões, ativos finais e assinatura. Atualizar ACV-001/002 quando aplicável; manter v1.0 da ERS intacta.
