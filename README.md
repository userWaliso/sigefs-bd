# SIGEFS: Banco de Dados

**Sistema Integrado de Gestão de Franquias de Supermercado.** Projeto Físico final da disciplina de Banco de Dados.

O banco roda em **PostgreSQL 16** dentro de um container **Docker**. Assim, todos os integrantes (e o professor) usam exatamente o mesmo ambiente, sem precisar instalar o PostgreSQL na máquina.

## Pré-requisitos

- [Docker](https://docs.docker.com/get-docker/) com o plugin **Docker Compose v2** (comando `docker compose`)

## Como subir o banco

```bash
git clone https://github.com/userWaliso/sigefs-bd.git
cd sigefs-bd
docker compose up -d --wait
```

Na primeira execução, o container:

1. cria o banco `sigefs` e o usuário `sigefs` (UTF-8, ordenação pt-BR, fuso `America/Sao_Paulo`);
2. executa, em ordem, os scripts da pasta `db/init/`.

O `--wait` só termina quando o banco estiver pronto para receber conexões.

> **Porta ocupada?** Se você já tem outro PostgreSQL na porta 5432, crie o arquivo `.env` a partir do modelo e troque a porta:
> ```bash
> cp .env.example .env    # depois edite DB_PORT=5433, por exemplo
> ```

## Como acessar

**Pelo terminal**, com o `psql` de dentro do container (não precisa instalar nada):

```bash
docker compose exec db psql
```

**Por um cliente gráfico**, como DBeaver, pgAdmin ou a extensão do VS Code:

| Campo   | Valor                              |
|---------|------------------------------------|
| Host    | `localhost`                        |
| Porta   | `5432` (ou o `DB_PORT` do `.env`)  |
| Banco   | `sigefs`                           |
| Usuário | `sigefs`                           |
| Senha   | `sigefs`                           |

## Estrutura do repositório

```
sigefs-bd/
├── docker-compose.yml     # definição do container PostgreSQL
├── .env.example           # modelo de configuração local (porta, usuário, senha)
├── db/
│   ├── init/              # executados AUTOMATICAMENTE na 1ª subida, em ordem alfabética
│   │   ├── 00_configuracao.sql   # Tópico 1: configuração do banco (fuso, formato de data)
│   │   ├── 01_tabelas.sql        # Tópico 2.1: criação das tabelas
│   │   └── 02_inserts.sql        # Tópico 2.2: carga de dados
│   └── scripts/           # executados MANUALMENTE
│       ├── 03_deletes.sql        # Tópico 2.3
│       ├── 04_updates.sql        # Tópico 2.4
│       ├── 05_selects.sql        # Tópico 2.5
│       └── 05_selects_resultados.md  # saída real de cada consulta do 05
└── README.md
```

> Os scripts `01` a `05` têm o mesmo conteúdo das seções 2.1 a 2.5 do documento do Projeto Físico. Os selects consideram o banco depois de rodar `03_deletes` e `04_updates`, nessa ordem.

### Por que duas pastas?

- **`db/init/`** monta o banco: estrutura e dados iniciais. A imagem oficial do PostgreSQL executa esses arquivos sozinha, **apenas na primeira inicialização** (quando o volume de dados está vazio), em ordem alfabética. Por isso os nomes começam com número.
- **`db/scripts/`** guarda operações que **alteram ou consultam** os dados (deletes, updates e selects). Elas ficam fora da inicialização automática para que o banco suba sempre no mesmo estado inicial. Cada uma é executada quando necessário:

```bash
docker compose exec -T db psql < db/scripts/03_deletes.sql
```

## Comandos úteis

| Ação | Comando |
|---|---|
| Subir o banco | `docker compose up -d --wait` |
| Parar (mantém os dados) | `docker compose stop` |
| Ver os logs | `docker compose logs db` |
| **Recriar do zero** (apaga os dados e reexecuta `db/init/`) | `docker compose down -v && docker compose up -d --wait` |

Alterou algum arquivo de `db/init/`? Use **Recriar do zero**: os scripts de inicialização só rodam com o volume vazio.

## Configuração do banco

| Item | Valor | Onde está definido |
|---|---|---|
| SGBD | PostgreSQL 16 (imagem oficial `postgres:16`) | `docker-compose.yml` |
| Banco | `sigefs`, criado pela imagem via `POSTGRES_DB` | `docker-compose.yml` |
| Schema | `public` (padrão) | — |
| Codificação | UTF-8 | `POSTGRES_INITDB_ARGS` |
| Ordenação de texto | ICU `pt-BR` (acentos ordenados corretamente) | `POSTGRES_INITDB_ARGS` |
| Fuso horário | `America/Sao_Paulo` | `TZ` e `db/init/00_configuracao.sql` |
| Formato de data | `ISO, DMY` (exibe AAAA-MM-DD, interpreta dd/mm/aaaa) | `db/init/00_configuracao.sql` |
| Acesso | apenas `127.0.0.1` (não exposto à rede) | `docker-compose.yml` |
| Persistência | volume Docker `sigefs_dados` | `docker-compose.yml` |
