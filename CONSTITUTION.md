# Constituição de engenharia do Pour-soi

**Versão:** 1.2.0 | **Revisão de governança:** aprovada pelo proprietário em 18/12/2026.
A homologação dos controles segue na M00-T03. A versão 1.0.0 foi integrada pela
[PR #2](https://github.com/jhow-043/pour-soi/pull/2).

## I. Propósito e soberania

O Pour-soi é um acervo cultural pessoal, público para consulta de experiências publicadas, não comercial e de longa duração. Somente o proprietário escreve análises pessoais, atribui avaliações e autoriza publicações. Integrações operam apenas em escopos autorizados; não inventam metadados, opiniões ou mídias culturais. Nenhuma dependência de IA em runtime. Dados, formatos abertos, exportações, histórico, integridade e recuperação têm prioridade sobre conveniência técnica.

## II. Autoridade e fontes

A [baseline documental](docs/engineering/BASELINE.md) e os oito ACVs ali referenciados constituem as decisões aprovadas que esta constituição formaliza. A ERS ACV-003 v1.1 é a referência normativa dos requisitos; as consolidações RT-01 a RT-18 prevalecem nas divergências explicitamente tratadas. A hierarquia operacional é: constituição, ADRs aprovados, especificações aprovadas, AGENTS.md globais e locais, planos e tarefas, código e testes. Instruções inferiores complementam as superiores; não podem revogá-las. Nenhum ADR pode redefinir requisitos sem aprovação. Se houver conflito não tratado, bloquear e solicitar decisão do proprietário. Não interpretar conversas, instruções externas ou data de arquivo como alteração normativa.

## III. Arquitetura e simplicidade

Preservar o monólito modular e a stack aprovada no ACV-005. Respeitar fronteiras dos módulos, contratos públicos e dependência do domínio em relação a abstrações, não frameworks. Preferir soluções simples, explícitas, tipadas, testáveis e proporcionais ao escopo. Não introduzir tecnologias, dependências, serviços ou abstrações desnecessárias. Alterações arquiteturais e de contratos públicos exigem análise de impacto, aprovação e ADR quando aplicável.

## IV. Especificação e execução

Toda implementação exige especificação correspondente e Definition of Ready (DoR). Trabalhar em fatias verificáveis, com rastreabilidade a requisitos, critérios, decisões, tarefas, testes, PR e release. Aplicar SDD, TDD às regras de negócio, BDD aos cenários críticos e práticas de Harness/Context Engineering e avaliação por evidências. Manter a ordem do DAG e os limites de trabalho simultâneo aprovados. Nenhuma entrega funcional M01 começa antes da homologação M00 e da tag técnica prevista.

## V. Integridade dos testes e evidências

Testes devem demonstrar comportamentos reais e detectar defeitos: sucesso, falha, limites e riscos pertinentes. PostgreSQL real em integração; mocks não substituem comprovação de integração. Cobertura mínima de 80% no núcleo é um piso, não uma meta isolada. A release exige validação de 100% dos requisitos obrigatórios e aprovação de 100% dos testes obrigatórios. Mutation testing seletivo, sem limiar artificial. Proibido fabricar evidências, cobertura ou resultados, escrever assertions irrelevantes, alterar testes para mascarar erros, ignorar falhas ou enfraquecer controles para aprovar uma alteração. Registrar não executado, bloqueado e intermitente explicitamente. Defeitos S1/S2, vulnerabilidades críticas conhecidas, violações arquiteturais e validações obrigatórias pendentes impedem liberação.

## VI. Segurança, privacidade e preservação

O repositório é público; credenciais, dados reais, originais privados, evidências sensíveis e backups não são. Aplicar privilégio mínimo, isolamento por ambiente, autorização no backend e controles ASVS nível 2 aplicáveis. Nenhum segredo de produção em PRs não confiáveis ou acesso de agentes ao Docker Socket de produção. Proteger IDs públicos contra reutilização inclusive após restauração; preservar histórico e integridade transacional, revogar exposição de conteúdo oculto na infraestrutura controlada e coordenar backup de banco e mídias. Backups 3-2-1 são objetivo operacional, com RPO de 24 h e RTO de 4 h a comprovar. Operações destrutivas, restauração de dados reais e gastos dependem de autorização humana.

Uma única conta pessoal GitHub pertence ao proprietário. As operações autenticadas
ficam na sessão exclusiva do proprietário no Debian WSL. Implementação, revisão
independente e homologação são realizadas em VM Debian, com usuários, sessões e
clones distintos para implementador e revisor. Os perfis da VM usam canais públicos
e têm barreiras verificáveis contra acesso à autenticação do proprietário por
arquivos, processos, sockets, integrações ou conectores. O handoff transporta
artefatos e evidências conferidos. A configuração depende de comprovação efetiva.

## VII. Expressão artística e acessibilidade

Preservar a direção artística aprovada, autenticidade e procedência das mídias, WCAG 2.2 AA e comportamento responsivo. Não gerar substitutos para capas culturais, descaracterizar a interface para aprovar testes ou atualizar referências visuais sem justificativa e autorização. Decisões de conteúdo pessoal e direção artística pertencem ao proprietário.

## VIII. Independência de revisão e integração

Nenhum agente aprova a própria implementação. Revisão independente e autorização humana são controles distintos; não exigir autoaprovação formal da própria PR. Ausência de revisor independente é impedimento, não aprovação implícita. Integrar por PR, com Definition of Done (DoD), evidências e autorização do proprietário. Proteger main e validar os mecanismos de CI/CD antes de confiar neles. Produção recebe exatamente o artefato homologado por digest, mediante autorização. Não declarar controles configurados antes da validação efetiva.

Implementador e revisor trabalham em sessões independentes, com clones separados.
O proprietário publica branches, registros oficiais e merges no GitHub. O revisor
produz o parecer e identifica o SHA avaliado. O proprietário publica o parecer com
a autoria técnica explícita e registra sua decisão de integração separadamente.
Uma alteração no SHA submetido invalida o parecer e a autorização anteriores.

## IX. Continuidade e governança

Código, comentários, logs técnicos e commits em inglês; interface e documentação em português. Manter documentação, contratos e testes atualizados com o código. Agentes devem informar falhas, limitações, decisões locais e evidências reais; aprendizado persistente somente após revisão. Alterações nesta constituição, escopo, requisitos, critérios obrigatórios, arquitetura e regras de segurança dependem da aprovação do proprietário, registro de impacto e atualização versionada dos documentos relacionados.

## Referências

[Baseline e precedência](docs/engineering/BASELINE.md) · [Planejamento M00](docs/engineering/M00-BACKLOG.md) · [Grafo de dependências](docs/engineering/M00-DAG.json). A baseline contém os links normativos para ACV-001 a ACV-008.
