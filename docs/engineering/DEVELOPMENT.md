# Ambiente de desenvolvimento

A M00-T04 prepara a toolchain local e a base do laboratório Ansible. O WSL do notebook de
trabalho é auxiliar. O computador pessoal é o ambiente principal e recebe os ensaios com
infraestrutura. A especificação conserva os critérios T04-CA-01 a T04-CA-05.
[Especificação da T04](../../specs/m00-t04.md).

## Versões fixadas

| Componente | Versão e motivo | Fonte oficial |
| --- | --- | --- |
| Python | 3.14.11, build Astral `20261211`. A série 3.14 recebe correções e o build fixado fornece CPython relocável para Linux. Licença PSF. | [CPython 3.14.11](https://www.python.org/downloads/release/python-31411/) · [Suporte CPython](https://devguide.python.org/versions/) · [Build Astral](https://github.com/astral-sh/python-build-standalone/releases/tag/20261211) |
| uv | 0.13.15, release estável com suporte ao Python fixado e geração e validação de `uv.lock`. Licenças Apache-2.0 ou MIT. | [uv 0.13.15](https://github.com/astral-sh/uv/releases/tag/0.13.15) |
| Node.js | 24.24.0, patch da linha LTS Krypton, compatível com o pnpm selecionado. Licença MIT e avisos de terceiros na distribuição. | [Node.js 24.24.0](https://nodejs.org/en/download/archive/v24.24.0) · [Calendário de suporte](https://nodejs.org/en/about/previous-releases) |
| pnpm | 12.28.0, release estável da linha 12 e compatível com Node.js 24. O pacote oficial inclui o executável e sua distribuição. Licença MIT. | [pnpm 12.28.0](https://github.com/pnpm/pnpm/releases/tag/v12.28.0) · [Matriz Node.js/pnpm](https://pnpm.io/installation#compatibility) |
| TypeScript | 6.0.3, patch estável com a API JavaScript do compilador. O lockfile fixa a dependência de desenvolvimento usada pelo teste. A integração com Next.js cabe à T08. Licença Apache-2.0. | [TypeScript 6.0](https://www.typescriptlang.org/docs/handbook/release-notes/typescript-6-0.html) · [Metadados de 6.0.3](https://registry.npmjs.org/typescript/6.0.3) |
| `ansible-core` | 2.22.1, release de linha mantida. Python 3.14 é compatível no controlador e Python 3.9 a 3.15 no convidado. O playbook usa módulos integrados. Licença GPL-3.0-or-later. | [ansible-core 2.22.1](https://pypi.org/project/ansible-core/2.22.1/) · [Matriz do Ansible](https://docs.ansible.com/projects/ansible/latest/reference_appendices/release_and_maintenance.html#ansible-core-support-matrix) |

Os hashes SHA-256 dos quatro arquivos de bootstrap ficam em
[`scripts/toolchain.sha256`](../../scripts/toolchain.sha256). A origem é o manifesto
[`SHASUMS256.txt` do Node.js](https://nodejs.org/dist/v24.24.0/SHASUMS256.txt) e os digests dos
artefatos nas releases de uv, pnpm e Python Build Standalone. O script verifica os hashes
antes de extrair. Os lockfiles registram o grafo e os hashes das distribuições de dependências.

## Preparação sem privilégios

Use um clone ou uma worktree em Linux x86_64 com glibc 2.28 ou superior. A configuração foi
verificada em Debian 13.8. São necessários Git, Bash, `jq`, `curl`, `tar`, `xz`, `gzip`,
`sha256sum`, `flock`, utilitários padrão do Linux, libstdc++ e certificados TLS. O bootstrap usa HTTPS
para GitHub Releases, `nodejs.org`, PyPI e npm públicos. O notebook usa as ferramentas e
o acesso já disponíveis na sessão. Os serviços e as credenciais ficam fora desse fluxo.

Execute na raiz do clone:

```bash
bash scripts/toolchain.sh setup
bash scripts/toolchain.sh doctor
bash scripts/toolchain.sh check-locks
```

O `setup` instala os quatro artefatos em `.toolchain/`, sincroniza as venvs em cada projeto
Python e instala o frontend com o store local. A execução normal usa `uv sync --locked` e
`pnpm install --frozen-lockfile` com scripts de pacote desabilitados. O `doctor` mostra os
caminhos efetivos e testa as versões. `check-locks` verifica os manifests com os próprios
gerenciadores. A repetição do `setup` reaproveita apenas o cache dessa worktree e rejeita
outra instalação simultânea no mesmo diretório.

Se um binário de bootstrap estiver ausente de um diretório de artefato já existente em
`.toolchain/`, mova apenas o diretório dessa versão para fora de `.toolchain/` e repita
o `setup`. O diagnóstico mostra o caminho do binário afetado.

Para uma atualização aprovada de versões, atualize o pin e o hash publicado do artefato
correspondente. Para mudar dependências, edite o manifest apropriado. Gere conscientemente
os lockfiles com `bash scripts/toolchain.sh update-locks` e revise o diff completo. Rode de
novo `setup`, `doctor` e a suíte abaixo. O Makefile oficial e sua integração no CI pertencem
às tarefas T17 e T18, respectivamente.

## Testes auxiliares

```bash
bash tests/m00-t04-toolchain.sh --preflight
bash tests/m00-t04-toolchain.sh --full
bash scripts/ansible-base.sh check
```

A suíte clona o commit atual para diretórios descartáveis. A pré-validação cobre ferramenta
ausente, lockfiles ausentes e alvo inválido. A suíte completa instala a partir de dois clones
limpos, repete a instalação, compara versões e hashes e força divergência nos manifests.
Também verifica versão errada, inventário inesperado e parâmetros de conexão recusados
localmente. O comando Ansible `check` lê o inventário, valida sintaxe e lista o alvo sem
conexão ao convidado. Nenhum desses testes requer Docker, acesso SSH ou uma VM.

## Homologação no computador pessoal

Use uma VM Debian Stable descartável, com `/usr/bin/python3`, pacote de certificados CA,
SSH habilitado e um usuário de laboratório sem privilégios, com chave dedicada ao ensaio.
Registre edição e hash da imagem disponível, SHA da entrega e versões das ferramentas.
Confira a impressão digital da chave SSH do convidado pelo console e use uma entrada
verificada no `known_hosts` da sessão pessoal. O inventário versionado usa um endereço de
documentação. O comando de aplicação recebe o IP real e o usuário por argumentos, sem
escrevê-los no repositório. O playbook prepara apenas o diretório privado de trabalho em
`~/.cache/pour-soi-lab` e verifica Linux, Python, TLS e o usuário de ensaio.

```bash
bash scripts/toolchain.sh setup
bash scripts/ansible-base.sh check linux-lab
ANSIBLE_SSH_TRANSFER_METHOD=piped bash scripts/ansible-base.sh apply linux-lab "$LAB_IP" "$LAB_USER"
ANSIBLE_SSH_TRANSFER_METHOD=piped bash scripts/ansible-base.sh apply linux-lab "$LAB_IP" "$LAB_USER"
```

Use `piped` nas duas aplicações para reproduzir a homologação. A variável seleciona
a transferência de arquivos pelo plugin SSH somente durante cada comando. O ajuste
resolveu a falha inicial de transferência e preservou a verificação da chave do host.
[Parâmetro `ssh_transfer_method` do Ansible](https://docs.ansible.com/projects/ansible/latest/collections/ansible/builtin/ssh_connection.html#parameter-ssh_transfer_method).

O alias `linux-lab` é o único alvo aceito. As duas aplicações usam a mesma VM e a mesma
configuração. Na segunda, registre `changed=0`, `failed=0` e `unreachable=0`. Registre também
o acesso e os pré-requisitos conferidos e anexe os resultados ao parecer independente.
[Resultado da homologação da T04](../../specs/m00-t04.md#registro-de-homologação).

| Responsável | Evidência exigida pelo ACV-008 Anexo A |
| --- | --- |
| T04 | Ansible e pré-requisitos fixados, inventário de laboratório, `common` em VM limpa e segunda aplicação idempotente. |
| T05 | Roles de hardening, Docker, firewall e caminhos persistentes sobre a base; Compose, redes, volumes, Nginx e segredos fictícios isolados; VM limpa, segunda aplicação idempotente, acesso, portas e persistência. |

[ACV-008 Q08 e Anexo A](ACV-008_Implantacao_e_Operacao_v1.0.md) ·
[Backlog da T05](M00-BACKLOG.md#m00-t05--f002).
