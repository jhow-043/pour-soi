# ADR-007 | Entrega e implantação

## Contexto

A fundação começa em ambiente local. A liberação pública depende de artefatos verificáveis,
controle de acesso, autorização humana e recuperação demonstrada.

## Decisão de origem

- Usar Linux, Docker Compose e Nginx em ambientes segregados. Expor as portas públicas
  de aplicação no proxy. Começar localmente, com VPS Linux e Debian Stable como
  preferências para produção, condicionadas a medições e autorização.
- Trabalhar com GitHub público, branches curtas e worktrees isoladas. A integração
  por PR exige controles verificáveis, revisão independente e autorização do
  proprietário. Workflows de PRs não confiáveis executam sem acesso a segredos,
  inclusive de teste e homologação, e sem usar runners pessoais.
- Publicar imagens versionadas no GHCR e promover exatamente os digests homologados.
  Implantar com autorização, backup preventivo, migrations avaliadas e verificações de
  saúde e funcionamento. Recuperação por rollback de imagem exige compatibilidade
  com esquema e dados. Restaurar dados de produção exige decisão humana.

## Consequências

O registro de entrega deve ligar commit, digests, ambiente, gates e autorização.
Os controles de branch, CI e CD precisam de demonstração no contexto do projeto.

## Decisão final da M00-T03

O WSL atende ao desenvolvimento. A VM Debian atende aos testes e à homologação,
com pacote reproduzível e a toolchain e a role `common` da T04. VS Code e ECC
continuam no fluxo. Sessões e clones distintos sustentam a revisão independente.
A homologação da T03 aceita os limites documentados dos ensaios de CLI, IDE e
hipervisor. O isolamento absoluto do IDE fica fora do escopo de homologação.

O proprietário recebe o bundle e o parecer, publica a branch e os registros
oficiais em sua sessão autenticada no WSL e executa a integração por PR. O
parecer identifica o revisor e o SHA. A autorização para o mesmo SHA é um
registro separado. O ruleset da main e os gates de CI/CD permanecem aplicáveis.
O ensaio em repositório descartável integra as evidências da T03. A T18 responde
pelas provas de CI para PRs não confiáveis. A T20 responde pelas provas de
autorização, implantação e recuperação.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Gates de CI no GitHub | M00-T18 | Demonstrar aprovação nos gates de uma PR válida e reprovação de uma PR inválida. Comprovar que workflows de PRs não confiáveis executam sem acesso a segredos, inclusive de teste e homologação, e sem usar runners pessoais. |
| Manifesto de release | M00-T19 | Demonstrar release de teste com imagens identificadas por digest. |
| Implantação e recuperação | M00-T20 | Definir autorização, acesso SSH, janela, concorrência, critérios de rollback e restore. Demonstrar implantação e recuperação em ambiente isolado. |
| Hospedagem, domínio e TLS definitivos | Tarefa de infraestrutura da F08.1 | Selecionar infraestrutura com autorização e medições. Demonstrar domínio, renovação TLS e exposição autorizada antes da publicação. |

## Fontes

[ACV-005 Q47–Q53](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[ACV-007 Q17](../engineering/ACV-007_Qualidade_e_Homologacao_v1.0.md) ·
[ACV-008 Q01–Q05 e Q08–Q09](../engineering/ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[RT-01, RT-07 e RT-09](../engineering/BASELINE.md#2-consolidações-aprovadas).
