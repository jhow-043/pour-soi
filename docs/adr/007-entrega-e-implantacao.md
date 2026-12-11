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

## Pendências contratuais

| Pendência | Tarefa responsável | Condição de resolução |
|---|---|---|
| Regra de integração e gates no GitHub | M00-T03 e M00-T18 | Verificar permissões, proteção e fluxo de autorização. Demonstrar aprovação nos gates de uma PR válida e reprovação de uma PR inválida. Comprovar que workflows de PRs não confiáveis executam sem acesso a segredos, inclusive de teste e homologação, e sem usar runners pessoais. |
| Manifesto de release | M00-T19 | Demonstrar release de teste com imagens identificadas por digest. |
| Implantação e recuperação | M00-T20 | Definir autorização, acesso SSH, janela, concorrência, critérios de rollback e restore. Demonstrar implantação e recuperação em ambiente isolado. |
| Hospedagem, domínio e TLS definitivos | Tarefa de infraestrutura da F08.1 | Selecionar infraestrutura com autorização e medições. Demonstrar domínio, renovação TLS e exposição autorizada antes da publicação. |

## Fontes

[ACV-005 Q47–Q53](../engineering/ACV-005_Arquitetura_de_Software_v1.0.md) ·
[ACV-007 Q17](../engineering/ACV-007_Qualidade_e_Homologacao_v1.0.md) ·
[ACV-008 Q01–Q05 e Q08–Q09](../engineering/ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[RT-01, RT-07 e RT-09](../engineering/BASELINE.md#2-consolidações-aprovadas).
