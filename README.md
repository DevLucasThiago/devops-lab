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
## Autor

Lucas Thiago

Estudante de Ciência da Computação, com interesse
em Infraestrutura, Cloud, DevOps, Observabilidade e SRE.

Projeto em desenvolvimento contínuo.
