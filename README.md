# Laboratório Keycloak

Ambiente de estudos e experimentação do Keycloak, utilizando Docker para facilitar a configuração, execução e reprodução do ambiente.

## Objetivos

- Compreender a arquitetura e o funcionamento do Keycloak.
- Estudar o gerenciamento de identidades e acessos (IAM).
- Configurar realms, clientes, usuários, grupos e papéis.
- Estudar os protocolos OAuth 2.0 e OpenID Connect (OIDC).
- Experimentar fluxos de autenticação e autorização.
- Integrar aplicações ao Keycloak.

## Pré-requisitos

- Docker Engine ou Docker Desktop.
- Docker Compose.

## Executando o ambiente

Iniciar os serviços:

```bash
docker compose up -d
```

Acessar o console administrativo do Keycloak:

http://localhost:8080

## Comandos úteis

### Gerenciamento do ambiente

```bash
# Iniciar os serviços
docker compose up -d

# Parar os serviços
docker compose stop

# Iniciar os serviços previamente parados
docker compose start

# Reiniciar os serviços
docker compose restart

# Parar e remover os containers e redes
docker compose down

# Parar e remover os containers, redes e volumes
docker compose down -v

# Baixar as imagens dos serviços
docker compose pull
```

### Monitoramento e diagnóstico

```bash
# Listar os containers em execução
docker compose ps

# Listar todos os containers, incluindo os parados
docker compose ps -a

# Visualizar os logs dos serviços
docker compose logs

# Acompanhar os logs em tempo real
docker compose logs -f

# Acompanhar os logs do Keycloak
docker compose logs -f keycloak

# Monitorar o consumo de recursos
docker compose stats
```

### Configuração e manutenção

```bash
# Verificar a versão do Docker
docker --version

# Verificar a versão do Docker Compose
docker compose version

# Validar o arquivo compose.yaml
docker compose config --quiet

# Exibir a configuração efetiva do ambiente
docker compose config

# Acessar o terminal do container do Keycloak
docker compose exec keycloak bash
```

## Reinicialização do laboratório

Para remover os dados persistidos e reconstruir o ambiente:

```bash
docker compose down -v
docker compose up -d
```

**Atenção:** esse procedimento remove os volumes gerenciados pelo
Compose e seus respectivos dados, incluindo as configurações do
Keycloak armazenadas nesses volumes.

## Documentação oficial

- [Keycloak](https://www.keycloak.org/documentation)
- [Docker](https://docs.docker.com/)
- [Docker Compose](https://docs.docker.com/compose/)

## Disclaimer

Este ambiente destina-se exclusivamente a estudos e experimentações,
não sendo configurado para utilização em produção.
