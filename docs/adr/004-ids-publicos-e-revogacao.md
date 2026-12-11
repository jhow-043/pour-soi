# ADR-004 | IDs públicos e revogação de conteúdo

## Contexto

Uma entrada publicada tem endereço estável. Restaurar um backup antigo pode recuperar um
estado anterior a emissões de IDs. Ocultar conteúdo requer revogar acessos controlados,
inclusive por URLs diretas e caches.

## Decisão de origem

- Usar UUIDv4 interno e BIGINT público de sequência global, atribuído na primeira
  publicação. O ID público é imutável. Lacunas são aceitas. Redirecionar slugs anteriores
  apenas enquanto a entrada estiver pública.
- Preservar registro durável das emissões ou reservas fora do ponto restaurável do banco.
  Bloquear novas emissões se, após uma recuperação, faltarem provas do limite seguro.
- Publicar a versão correspondente de forma coerente com a identificação pública.
  Ocultação e exclusão revogam acesso via API, pesquisa, caches e URLs sob controle do
  projeto. Preservar mídia compartilhada por publicação ainda visível. Cópias já
  obtidas por terceiros ficam fora do alcance dessa revogação.

## Consequências

A validação da publicação inclui recuperação de estado anterior e verificação das
superfícies de consulta. A exposição pública de mídia depende das referências vigentes.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Registro de emissões e reconciliação | Tarefa de especificação de publicação e IDs da F02.3 | Antes de M02, registrar o contrato e os ensaios de recuperação previstos em RT-11. Demonstrar ausência de reutilização em restore antigo e bloqueio quando a perda conjunta impedir provar o limite seguro. |
| Cache, pesquisa e entrega de mídia | Tarefa de especificação de publicação e mídia da F02.3 | Antes de M02, definir revogação por superfície e condição de falha de invalidação. Especificar como verificar URLs antigas, conteúdo privado e referências compartilhadas. |

## Fontes

[ACV-005 Q18, Q21, Q28–Q29, Q32 e Q46](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[RT-11 e RT-13](../engineering/BASELINE.md#2-consolidações-aprovadas) ·
[ERS RF-009, RF-012, RF-014 e RF-024, RN-016, RN-017, RN-038 e RN-069](../engineering/ACV-003_Especificacao_de_Requisitos_de_Software_v1.1.md) ·
[ACV-006 Anexo B](../engineering/ACV-006_Planejamento_do_Desenvolvimento_v1.0.md).
