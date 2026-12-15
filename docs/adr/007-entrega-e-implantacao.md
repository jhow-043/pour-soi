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

## Complemento aprovado em 15/12/2026

A única conta pessoal GitHub fica sob controle do proprietário no Windows. Os
agentes trabalham em Debian WSL, em sessões e clones separados, com acesso
verificado apenas aos canais necessários ao desenvolvimento e à leitura pública.
Uma VM Debian adicional atende à homologação e aos ensaios. VS Code e ECC
continuam no fluxo quando seus canais respeitam a separação. Se o WSL não atender
ao critério sem comprometer o desenvolvimento, apresentar alternativas ao
proprietário antes de alterar o ambiente.

O proprietário recebe bundles e pareceres, publica a branch e os registros
oficiais, atribui o parecer ao revisor e ao SHA correspondente e decide e executa
a integração por PR. Parecer e autorização são registros independentes. O
ruleset da main e os gates de CI/CD permanecem aplicáveis. A T03 demonstra o
isolamento das sessões, a recusa de escrita pelos agentes e a integração no
repositório de ensaio. A T18 continua responsável pelas provas de CI para PRs
não confiáveis. A T20 continua responsável pelas provas de autorização, implantação
e recuperação.

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Regra de integração e gates no GitHub | M00-T03 e M00-T18 | Na T03, demonstrar isolamento, recusa de escrita dos agentes, proteção da main e integração autorizada em ensaio. Na T18, demonstrar aprovação nos gates de uma PR válida e reprovação de uma PR inválida. Comprovar que workflows de PRs não confiáveis executam sem acesso a segredos, inclusive de teste e homologação, e sem usar runners pessoais. |
| Manifesto de release | M00-T19 | Demonstrar release de teste com imagens identificadas por digest. |
| Implantação e recuperação | M00-T20 | Definir autorização, acesso SSH, janela, concorrência, critérios de rollback e restore. Demonstrar implantação e recuperação em ambiente isolado. |
| Hospedagem, domínio e TLS definitivos | Tarefa de infraestrutura da F08.1 | Selecionar infraestrutura com autorização e medições. Demonstrar domínio, renovação TLS e exposição autorizada antes da publicação. |

## Fontes

[ACV-005 Q47–Q53](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[ACV-007 Q17](../engineering/ACV-007_Qualidade_e_Homologacao_v1.0.md) ·
[ACV-008 Q01–Q05 e Q08–Q09](../engineering/ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[RT-01, RT-07 e RT-09](../engineering/BASELINE.md#2-consolidações-aprovadas).
