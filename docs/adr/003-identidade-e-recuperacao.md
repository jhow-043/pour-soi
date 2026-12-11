# ADR-003 | Identidade e recuperação do proprietário

## Contexto

O único proprietário administra e publica o conteúdo. Integrações têm credenciais e
escopos próprios. A recuperação precisa ser possível após a perda da sessão.

## Decisão de origem

- Usar autenticação própria para um proprietário, com senha Argon2id e sessão opaca
  em PostgreSQL. Aplicar proteção de cookies, CSRF e origem, limites de requisição,
  revogação e bootstrap seguro conforme Q40–Q43.
- Autorizar no backend com os perfis proprietário, integração e público. O acesso
  anônimo limita-se ao conteúdo publicado. Integrações operam nos escopos concedidos.
  Análise pessoal, publicação e exclusão definitiva são atribuições do proprietário.
- A CLI normal usa a API. A recuperação de emergência usa comando local separado,
  restrito ao operador do host, auditável e com revogação das sessões. A recuperação
  é independente dos tokens de integração e de endpoints públicos.

## Consequências

A sessão do proprietário, as credenciais de integração e a permissão de operador do
host têm limites e critérios de validação próprios.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Bootstrap, sessão, Argon2id e limites | Tarefa de especificação de identidade da F01.1 | Aprovar parâmetros, ciclo de vida de sessão e matriz de autorização antes de implementar autenticação. |
| Recuperação local de emergência | Tarefa de especificação de recuperação da F01.1 | Aprovar contrato antes da entrada em M01. Definir invocação, autorização, auditoria, revogação e critérios para sucesso, recusa e falha. |
| Operações autorizadas na CLI e integrações | Tarefa de especificação da CLI e integrações da F06.3 | Aprovar operações, escopos, auditoria e prova de autorização do proprietário para operações reservadas antes da implementação. |

## Fontes

[ACV-005 Q38–Q43](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[RT-10](../engineering/BASELINE.md#2-consolidações-aprovadas) ·
[ERS RF-033, RF-034 e RF-036](../engineering/ACV-003_Especificacao_de_Requisitos_de_Software_v1.1.md) ·
[ACV-006 Anexo B](../engineering/ACV-006_Planejamento_do_Desenvolvimento_v1.0.md).
