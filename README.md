# Helpdesk Escolar — Projeto de Computação em Nuvem

## 1. Sobre o projeto

Este projeto consiste na conteinerização de uma aplicação Helpdesk Escolar utilizando Docker e Docker Compose, com integração contínua e publicação automatizada de imagens por meio do GitHub Actions.

O objetivo é facilitar a execução da aplicação, organizar seus serviços em containers e automatizar a publicação de novas versões.

## 2. Tecnologias utilizadas

- Docker
- Docker Compose
- PHP 8.2
- Apache
- MySQL 8.0
- phpMyAdmin
- Git e GitHub
- GitHub Actions
- Docker Hub

## 3. Estrutura do projeto

```text
ProvaCarol4Bimestre/
├── banco/
│   └── init.sql
├── site/
│   ├── conexao.php
│   ├── estilo.css
│   └── index.php
├── .github/
│   └── workflows/
│       └── docker-publish.yml
├── Dockerfile
├── compose.yaml
├── .dockerignore
├── .gitignore
└── README.md
```

## 4. Arquitetura da aplicação

A aplicação utiliza três serviços principais:

- **Web:** executa a aplicação PHP com Apache.
- **Database:** utiliza MySQL 8.0 para armazenar os dados.
- **phpMyAdmin:** permite administrar o banco de dados por uma interface web.

Os serviços estão conectados por uma rede Docker personalizada chamada `rede-helpdesk`.

O banco de dados utiliza um volume persistente chamado `dados_mysql`, garantindo a preservação dos dados mesmo quando os containers são recriados.

## 5. Como executar o projeto

### Pré-requisitos

- Docker Desktop instalado.
- Git instalado.
- Docker Compose disponível.

### Clonar o repositório

```bash
git clone https://github.com/andr3sou/ProvaCarol4Bimestre.git
cd ProvaCarol4Bimestre
```

### Configurar as variáveis de ambiente

Crie um arquivo `.env` na raiz do projeto:

```env
MYSQL_ROOT_PASSWORD=RootSenha123!
DB_PASSWORD=HelpdeskSenha123!
```

**Importante:** o arquivo `.env` é local e não deve ser enviado ao GitHub.

### Construir e iniciar os containers

```bash
docker compose up -d --build
```

### Verificar os serviços

```bash
docker compose ps
```

### Acessar a aplicação

- Aplicação PHP: http://localhost:8080
- phpMyAdmin: http://localhost:8081

## 6. Docker Hub

A imagem da aplicação foi publicada no Docker Hub utilizando o usuário **ANDR3SZ**.

**Repositório da imagem:**

https://hub.docker.com/r/ANDR3SZ/helpdesk-escolar

### Construção manual da imagem

```bash
docker build -t andr3sz/helpdesk-escolar:1.0 .
```

### Publicação da imagem

```bash
docker push andr3sz/helpdesk-escolar:1.0
```

## 7. Integração contínua com GitHub Actions

Foi criado um workflow localizado em:

`.github/workflows/docker-publish.yml`

O pipeline é acionado automaticamente quando ocorre um push na branch `main`.

As etapas executadas são:

1. Baixar o código do repositório.
2. Configurar o Docker Buildx.
3. Realizar login no Docker Hub utilizando secrets do GitHub.
4. Construir a imagem Docker.
5. Publicar a imagem no Docker Hub.

Foram configurados os seguintes secrets no GitHub:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

A imagem é publicada automaticamente com as tags `latest` e o identificador do commit.

## 8. Teste de automação

Foi realizada uma alteração visual no arquivo `site/index.php`, modificando o título da página inicial.

Após a alteração, o código foi enviado para a branch `main`:

```bash
git add .
git commit -m "Atualiza visual da pagina inicial"
git push origin main
```

O GitHub Actions iniciou automaticamente a execução do pipeline, realizando a construção e publicação da nova imagem no Docker Hub.

## 9. Links do projeto

- **GitHub:** https://github.com/andr3sou/ProvaCarol4Bimestre
- **GitHub Actions:** https://github.com/andr3sou/ProvaCarol4Bimestre/actions
- **Docker Hub:** https://hub.docker.com/r/andr3sz/helpdesk-escolar

## 10. Conclusão

O projeto demonstrou a utilização de containers Docker para executar uma aplicação PHP integrada ao MySQL, com persistência de dados, rede personalizada e administração do banco de dados.

Também foi implementado um pipeline de integração e entrega contínua utilizando GitHub Actions, permitindo que alterações enviadas à branch principal sejam automaticamente construídas e publicadas no Docker Hub.

Dessa forma, foram aplicados conceitos importantes de conteinerização, automação e computação em nuvem.