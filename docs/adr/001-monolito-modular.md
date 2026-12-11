# ADR-001 | Monólito modular e monorepo

## Contexto

O acervo é mantido por um único proprietário. As responsabilidades de negócio precisam
de fronteiras verificáveis, com implantação coordenada e preservação da integridade.

## Decisão de origem

- Manter um monorepo e um monólito modular. Frontend, backend e processos auxiliares
  compõem a mesma aplicação, com implantação coordenada e independência de IA em runtime.
- Organizar os módulos pelos limites de responsabilidade de Q14. O domínio é independente
  de frameworks. A aplicação define portas e unidades de trabalho. Adaptadores tratam
  infraestrutura e apresentação, com composição na borda.
- Conectar módulos por contratos públicos tipados. Eventos internos servem a efeitos
  desacoplados. Quando for necessária entrega confiável, gravar o evento na mesma
  transação e consumir de forma idempotente. Cada módulo acessa sua própria persistência.
  O núcleo técnico compartilhado fica livre de regras culturais.

## Consequências

Mudanças transversais podem ser entregues juntas. A verificação das fronteiras e da
direção das dependências faz parte da aceitação do scaffold e dos módulos consumidores.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Fronteiras e direção das dependências do scaffold | M00-T07, com verificação automatizada na M00-T11 | Documentar a superfície pública inicial e verificar o sentido das dependências. |
| Assinaturas e semântica dos contratos entre módulos | Tarefa de especificação da feature que introduzir cada interação, conforme ACV-006 Anexo B | Identificar produtor, consumidor, transação e falhas. Para eventos confiáveis, definir entrega e idempotência antes da implementação. A tarefa de especificação da auditoria da F01.2 deve definir o tratamento de falha de auditoria crítica. |

## Fontes

[ACV-005 Q01–Q03 e Q14–Q19](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[ACV-006 Anexo B](../engineering/ACV-006_Planejamento_do_Desenvolvimento_v1.0.md) ·
[ERS RNF-019, RNF-020 e RNF-021](../engineering/ACV-003_Especificacao_de_Requisitos_de_Software_v1.1.md).
