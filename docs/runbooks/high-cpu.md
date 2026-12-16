# Runbook - High CPU Utilization

## Objetivo

Investigar e solucionar incidentes relacionados
à utilização elevada de CPU.

## Condição do alerta

Utilização de CPU superior a 80%,
conforme a janela de avaliação da regra.

## Impactos potenciais

- Lentidão nas aplicações.
- Aumento da latência.
- Redução da capacidade de processamento.
- Indisponibilidade de serviços.

## Investigação

1. Verificar a utilização de CPU:
   top

2. Verificar a carga do sistema:
   uptime

3. Identificar processos com maior consumo:
   ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -15

4. Verificar o consumo dos containers:
   sudo docker stats --no-stream

5. Verificar erros recentes do sistema:
   sudo journalctl -p err --since "15 minutes ago"

6. Verificar a disponibilidade da API:
   curl -i http://localhost/api/health

## Resolução

- Identificar a causa do consumo elevado.
- Verificar se o consumo é esperado.
- Avaliar a necessidade de intervenção.
- Reiniciar ou interromper processos somente
  após identificar o impacto e a necessidade.

## Validação

- Confirmar a normalização da CPU.
- Verificar a disponibilidade da aplicação.
- Confirmar a recuperação do alerta no Kibana.
- Documentar a causa e as ações realizadas.
