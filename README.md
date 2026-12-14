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

## Autor

Lucas Thiago

Estudante de Ciência da Computação, com interesse
em Infraestrutura, Cloud, DevOps, Observabilidade e SRE.

Projeto em desenvolvimento contínuo.
