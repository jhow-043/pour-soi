# ADR-002 | Stack, persistência e contrato HTTP

## Contexto

A v1 requer persistência relacional, uma interface pública e administrativa e contratos
verificáveis para a interface e as integrações.

## Decisão de origem

- Usar Python tipado, FastAPI e Pydantic no backend. PostgreSQL concentra persistência
  relacional, busca e fila inicial. SQLAlchemy 2.x e Psycopg 3 compõem a persistência.
  Alembic versiona migrations explícitas. A integração usa PostgreSQL real.
- Servir JSON REST sob `/api/v1/`, com superfícies pública, administrativa e de integração.
  OpenAPI orienta a geração do cliente TypeScript. Erros usam Problem Details conforme
  RFC 9457, código estável e identificação de rastreamento.
- Manter uma aplicação auto-hospedada em Next.js, React e TypeScript strict, com
  experiências pública e administrativa separadas. Autorização e regras de negócio
  ficam no backend.

## Consequências

A integração entre interface e backend exige verificar deriva do contrato. Alterações
de esquema passam por migrations revisadas e validadas em PostgreSQL.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Versões de runtime e ferramentas | M00-T04 | Fixar versões compatíveis e demonstrar instalação repetível com lockfiles. |
| Persistência do scaffold e migrations | M00-T06 | Validar aplicação e reversão da migration de teste e persistência em PostgreSQL real. |
| Contrato OpenAPI, cliente e erros do scaffold | M00-T07 e M00-T09, com o frontend da M00-T08 | Publicar contrato verificável e demonstrar o consumo pelo cliente gerado, incluindo o tratamento de erro do scaffold. |

## Fontes

[ACV-005 Q04–Q12, Q17, Q20–Q22 e Q36](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[ERS RF-035 e RF-036](../engineering/ACV-003_Especificacao_de_Requisitos_de_Software_v1.1.md).
