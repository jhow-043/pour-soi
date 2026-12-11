# ADR-005 | Execução assíncrona e monitoramento

## Contexto

Tarefas da aplicação e rotinas do host precisam de responsáveis identificáveis.
Uma indisponibilidade total exige detecção externa à aplicação.

## Decisão de origem

- Usar fila durável em PostgreSQL e processos separados de worker e scheduler. Tarefas
  têm idempotência, tentativas limitadas, recuperação de abandono e registro de falhas.
- Usar o scheduler para tarefas internas e systemd timers para backup e rotinas do
  host. Designar um executor por rotina. Somente o perfil Owner autoriza solicitações
  administrativas de backup. O encaminhamento ao host exige essa autorização e ocorre
  sem acesso da aplicação ao Docker Socket. O perfil Integration fica restrito aos
  seus escopos, que excluem a administração de backups.
- Usar saúde, métricas, logs estruturados e alertas internos com dados protegidos.
  Para a publicação, validar monitoramento externo de disponibilidade e pelo menos
  um canal que avise o proprietário. Telegram permanece uma extensão futura.

## Consequências

A recuperação deve demonstrar que o mesmo trabalho não gera efeitos duplicados.
A prova de alerta externo precisa cobrir indisponibilidade total, além das falhas
observáveis pelos componentes que permanecem ativos.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Agendamento interno e semântica de recuperação | M00-T10 | Validar contrato de execução, tentativas, idempotência e recuperação em uma tarefa técnica. |
| Telemetria e notificações | M00-T21 | Especificar os sinais e a interface de notificação. Validar falha, deduplicação e recuperação sem expor dados sensíveis. |
| Rotinas do host e solicitações de backup | M00-T22, com o fluxo de recuperação da M00-T20 | Definir executor, autorização, concorrência e passagens de estado antes de liberar a rotina. Demonstrar execução isolada sem Docker Socket. |
| Destino do alerta e monitoramento externo | Tarefa de validação operacional da F08.1 | Escolher canal autorizado e demonstrar detecção e notificação de queda total antes da publicação. |

## Fontes

[ACV-005 Q12, Q41 e Q54](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[ACV-008 Q10–Q12](../engineering/ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[RT-03 e RT-04](../engineering/BASELINE.md#2-consolidações-aprovadas) ·
[ERS RNF-009–RNF-016](../engineering/ACV-003_Especificacao_de_Requisitos_de_Software_v1.1.md).
