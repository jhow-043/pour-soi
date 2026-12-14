# Registro de backup e recuperação

## Backup

| Campo | Preenchimento |
|---|---|
| ID do snapshot, data, ambiente e responsável | |
| Destino e referência com acesso autorizado | |
| Escopo de banco e mídias, versão e ponto de consistência | |
| Manifesto, hashes, verificação de integridade e evidência | |
| Idade da última cópia válida e retenção aplicada | |

## Restore e metas

| Campo | Preenchimento |
|---|---|
| Ambiente isolado, versões, snapshot e ponto restaurado | |
| Início da indisponibilidade e fim após validação operacional | |
| Comandos, duração, resultados e evidências | |
| Comparação de registros, histórico, relações, hashes e leitura de mídias | |
| Smoke tests e validação de integridade | |
| RPO observado e comparação com a meta de 24 h | |
| RTO observado e comparação com a meta de 4 h | |
| Resultado, limitações, falhas, incidente e tratamento | |
| Responsável e autorização, quando necessária | |

Calcular o RPO pela idade do ponto efetivamente recuperado ao início da
indisponibilidade. Medir o RTO até a validação da recuperação operacional.
Referenciar as evidências de consistência entre banco e mídias.

[ACV-008 Q07 e Anexo B.2](../../engineering/ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[ACV-007 Q16 e Anexo C.3](../../engineering/ACV-007_Qualidade_e_Homologacao_v1.0.md) ·
[Registro de incidente](registro-de-incidente.md).
