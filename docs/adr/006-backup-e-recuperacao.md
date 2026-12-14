# ADR-006 | Backup e recuperação

## Contexto

PostgreSQL guarda referências para mídias em armazenamento persistente. O conjunto
restaurado precisa preservar a correspondência entre registros e arquivos.

## Decisão de origem

- Usar pg_dump e pg_restore para PostgreSQL e Restic criptografado para proteger o
  banco exportado, as mídias e as configurações necessárias. Coordenar escritas e
  retenção de mídias com o dump, usando manifesto de snapshot para verificar a
  correspondência e a integridade do conjunto.
- Adotar o objetivo 3-2-1 e retenção de 7 diários, 4 semanais e 12 mensais. Manter
  credenciais e chaves de recuperação independentes do servidor original. Validar
  a integridade após cada backup.
- Ensaiar mensalmente a restauração de banco e mídias, trimestralmente a recuperação
  por cópia externa e semestralmente a reconstrução em servidor novo. Comprovar a
  recuperação integral antes da primeira release, conforme ACV-007 Q16 e ACV-008
  Q07 e Q12.
- Comprovar RPO de até 24 h e RTO de até 4 h em recuperação medida. Evidenciar
  consistência de registros, histórico e mídias, além dos smoke tests.

## Consequências

A verificação deve distinguir a integridade de cada cópia da recuperação conjunta
de banco e mídias. O ensaio precisa cobrir falha parcial e escrita concorrente.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Coordenação temporal e manifesto | M00-T22 | Definir o protocolo e demonstrar backup e restore coerentes com falha parcial e concorrência em alvo isolado antes de dados reais. |
| Snapshot preventivo de implantação | M00-T20 | Validar o ponto recuperável e os limites do rollback e do restore antes de autorizar o fluxo. |
| Destino independente real | Tarefa de backup externo da F08.1 | Obter autorização, comprovar independência e restaurar o conjunto a partir da cópia externa antes da publicação. |

## Fontes

[ACV-005 Q55](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[ACV-007 Q16](../engineering/ACV-007_Qualidade_e_Homologacao_v1.0.md) ·
[ACV-008 Q07 e Q12](../engineering/ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[RT-12](../engineering/BASELINE.md#2-consolidações-aprovadas) ·
[ERS RNF-005–RNF-008](../engineering/ACV-003_Especificacao_de_Requisitos_de_Software_v1.1.md).
