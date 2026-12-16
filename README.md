# DevOps Lab

Laboratório prático voltado ao aprendizado de DevOps,
Observabilidade e Site Reliability Engineering (SRE).

## Objetivo

Desenvolver um ambiente de infraestrutura para praticar
deploy de aplicações, automação, monitoramento,
troubleshooting e gerenciamento de incidentes.

## Tecnologias utilizadas

- Ubuntu Server
- VirtualBox
- Nginx
- SSH
- Bash / Shell Script
- Cron
- Git e GitHub

## Atividades realizadas

### Etapa 01 - Infraestrutura e Deploy

- Configuração do Ubuntu Server.
- Configuração do acesso remoto via SSH.
- Instalação e configuração do Nginx.
- Deploy manual de uma página web.

### Etapa 02 - Logs e Troubleshooting

- Análise de logs do Nginx.
- Análise de códigos de resposta HTTP.
- Monitoramento de recursos do servidor.
- Simulação e resolução de incidente.

### Etapa 03 - Automação e Monitoramento

- Desenvolvimento de Shell Script.
- Monitoramento do serviço Nginx.
- Verificação de disponibilidade HTTP.
- Monitoramento de memória RAM e disco.
- Configuração de limites de alerta.
- Armazenamento dos resultados em logs.
- Automação da execução utilizando Cron.
- Simulação e detecção automática de falhas.

### Etapa 04 - Versionamento

- Configuração do Git.
- Criação do repositório local.
- Configuração do .gitignore.
- Autenticação via SSH.
- Publicação do projeto no GitHub.

## Executando o monitoramento

Em um ambiente Linux com Nginx instalado:

```bash
chmod +x scripts/monitor.sh
./scripts/monitor.sh
```

## Próximas implementações

- [ ] Python
- [ ] Docker e Docker Compose
- [ ] Elasticsearch e Kibana
- [ ] Elastic Agent e APM
- [ ] Prometheus
- [ ] Grafana
- [ ] OpenTelemetry
- [ ] Pipelines CI/CD
- [ ] AWS
- [ ] Terraform
- [ ] Kubernetes


## Aula 05 — Python, Flask e Proxy Reverso

### Implementações

- Criação de ambiente virtual Python (venv).
- Desenvolvimento de uma API REST com Flask.
- Gerenciamento de dependências com requirements.txt.
- Configuração do Nginx como proxy reverso.
- Armazenamento e análise de logs da aplicação.
- Monitoramento automatizado da disponibilidade e latência da API.

### Endpoints

| Endpoint | Funcionalidade |
|---|---|
| /api/ | Informações da aplicação |
| /api/health | Health Check |
| /api/status | Status do servidor |
| /api/error | Simulação de erro HTTP 500 |

### Troubleshooting

Foi simulada a indisponibilidade da aplicação Flask, mantendo o Nginx operacional.

Durante o incidente, a página principal continuou retornando HTTP 200, enquanto a API retornou HTTP 502 Bad Gateway.

A causa foi identificada através dos logs do Nginx e dos testes de conectividade.

O script de monitoramento foi atualizado para detectar automaticamente falhas e identificar a recuperação da API através do Cron.

### Resultados

- Proxy reverso funcional.
- Detecção automática de indisponibilidade.
- Monitoramento básico de latência.
- Recuperação manual com validação automatizada.

## Aula 06 - Docker e Docker Compose

### Implementações

- Instalação do Docker Engine e Docker Compose.
- Criação de imagem personalizada da API Flask.
- Configuração de Dockerfile e .dockerignore.
- Containerização da aplicação.
- Integração com Nginx como Reverse Proxy.
- Configuração de rede dedicada com Docker Compose.
- Limitação de recursos: 128 MB de memória e 0.5 CPU.
- Health Check automatizado.
- Política de reinicialização unless-stopped.
- Rotação dos logs do container.

### Arquitetura

Cliente -> Nginx (80) -> Docker (5000) -> Flask API

### Gerenciamento da aplicação

```bash
sudo docker compose up -d --build
sudo docker compose ps
sudo docker compose logs -f api
sudo docker compose stop api
sudo docker compose start api
```

### Testes de resiliência

| Incidente | Falha simulada | Recuperação |
|---|---|---|
| INC-004 | Parada manual do container | Manual |
| INC-005 | Encerramento inesperado do processo | Automática |
| INC-006 | Travamento da aplicação | Retomada manual |

### Resultados

- INC-004: indisponibilidade identificada pelo HTTP 502.
- INC-005: reinicialização automática em 1,25 segundos e confirmação de saúde em 7,98 segundos após o evento de encerramento.
- INC-006: detecção de timeout e classificação unhealthy após falhas consecutivas, sem reinicialização automática.

### Aprendizados

- Diferença entre imagens e containers.
- Isolamento de processos e redes.
- Gerenciamento declarativo de containers.
- Monitoramento de saúde e disponibilidade.
- Fault Injection, Self-healing e troubleshooting.
- Diferença entre Restart Policy e Health Check.

### Limitações atuais

- Servidor Flask de desenvolvimento, não indicado para produção.
- Health Check não reinicia automaticamente containers unhealthy.
- Monitoramento local, sem alertas externos ou coleta centralizada.



## Observabilidade com Elastic e OpenTelemetry

### Implementações

- Coleta de métricas de infraestrutura com OpenTelemetry.
- Integração com Elastic Cloud.
- Dashboard personalizado no Kibana.
- Consultas de métricas utilizando ES|QL.
- Monitoramento de CPU, memória, disco e System Load.
- Regras de alertas de infraestrutura.
- Simulação controlada de incidentes.
- Criação e vinculação de Runbooks.
- Documentação de incidentes com Postmortem.

### Runbooks

- [High CPU Utilization](docs/runbooks/high-cpu.md)
- [High Memory Utilization](docs/runbooks/high-memory.md)
- [High Disk Utilization](docs/runbooks/high-disk.md)

### Incidentes documentados

| Incidente | Descrição | Status |
|---|---|---|
| [INC-007](docs/incidents/INC-007.md) | Saturação de CPU | Resolvido |

### Resultados

- Detecção automática de utilização elevada de CPU.
- Identificação da causa raiz.
- Validação da disponibilidade da aplicação.
- Recuperação automática do estado do alerta.
- Documentação do ciclo de resposta ao incidente.


## Autor

Lucas Thiago

Estudante de Ciência da Computação, com interesse
em Infraestrutura, Cloud, DevOps, Observabilidade e SRE.

Projeto em desenvolvimento contínuo.
