# Registro de execução de testes

| Campo | Preenchimento |
|---|---|
| ID, data, executor, tarefa e PR | |
| Commit, release ou RC e digests aplicáveis | |
| Ambiente isolado, versões e configuração relevante | |
| Escopo, referência à matriz e controles obrigatórios | |
| Dados fictícios, fixtures ou seed e pré-condições | |
| Comando exato ou roteiro manual e duração | |
| Resumo observado, código de saída quando existir e artefatos | |
| Falhas, bloqueios, testes omitidos e motivo | |
| Revisão e impedimentos | |

| Requisito ou CA | Cenário e ID do teste | Esperado | Observado | Estado | Evidência e defeito vinculado |
|---|---|---|---|---|---|
| | | | | | |

Quando aplicável, registrar os dados específicos da verificação:

- **Desempenho e estabilidade:** perfil, massa, infraestrutura, cache, método de
  medição, latências, taxa de erro, recursos e duração de carga ou soak.
- **Segurança e acessibilidade:** versão do controle, cenário e evidência manual
  ou automatizada. Para interface, registrar navegador e versão, viewport, tema e
  tecnologia assistiva. A matriz inicial inclui Chrome, Firefox, Edge e Safari.
  Registrar Safari real e Playwright WebKit como execuções distintas.
- **Falha controlada e recuperação:** estado inicial, hipótese, falha observada,
  recuperação e integridade final. Vincular o
  [registro de backup e recuperação](../../operations/templates/backup-e-recuperacao.md)
  para evidência do restore.

[ACV-007 Q05–Q06, Q11–Q16 e Anexo C](../../engineering/ACV-007_Qualidade_e_Homologacao_v1.0.md) ·
[Matriz de rastreabilidade](matriz-de-rastreabilidade.md) ·
[Registro de defeito](registro-de-defeito.md).
