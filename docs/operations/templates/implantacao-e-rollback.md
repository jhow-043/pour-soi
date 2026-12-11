# Registro de implantação e rollback

| Campo | Preenchimento |
|---|---|
| ID, release, commit e digests homologados | |
| Ambiente, janela, data e responsável | |
| Aprovação do proprietário e referência da homologação | |
| Espaço disponível e controle de concorrência | |
| Backup preventivo válido e referência ao snapshot | |
| Digests anteriores e compatibilidade das migrations | |
| Critérios para contenção, rollback ou restore autorizado | |

| Etapa | Comando ou ação | Horário e duração | Código de saída, resultado e evidência | Referência verificável aos logs |
|---|---|---|---|---|
| | | | | |

Registre obrigatoriamente a referência verificável aos logs de cada etapa executada.
Mantenha logs e outras evidências sensíveis em local de acesso restrito e registre
somente a referência para revisores autorizados.

| Encerramento | Preenchimento |
|---|---|
| Health checks, smoke tests e integridade | |
| Estado final, limitações e incidente relacionado | |
| Rollback ou restore, justificativa e autorização quando necessária | |
| Validação posterior, evidência e responsável | |

Registrar a compatibilidade de esquema e dados antes do rollback da imagem.
Qualquer restauração em produção exige autorização humana.

[ACV-008 Q09 e Anexo B.1](../../engineering/ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[Backup e recuperação](backup-e-recuperacao.md) ·
[Homologação](../../quality/templates/homologacao-e-aprovacao.md).
