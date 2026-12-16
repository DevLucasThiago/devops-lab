# Runbook - High Memory Utilization

## Objetivo

Investigar e solucionar incidentes relacionados
à utilização elevada de memória RAM.

## Condição do alerta

Utilização de memória superior ao limite
configurado na regra do Kibana.

## Impactos potenciais

- Lentidão nas aplicações.
- Aumento do tempo de resposta.
- Encerramento de processos pelo OOM Killer.
- Indisponibilidade de serviços.

## Investigação

1. Verificar a utilização de memória:
   free -h

2. Monitorar a memória em tempo real:
   watch -n 2 free -m

3. Identificar processos com maior consumo:
   ps -eo pid,user,comm,%mem,rss --sort=-rss | head -15

4. Verificar o consumo dos containers:
   sudo docker stats --no-stream

5. Investigar ocorrências de OOM Killer:
   sudo journalctl -k --since "30 minutes ago" | grep -Ei 'oom|out of memory|killed process'

6. Verificar a disponibilidade da API:
   curl -i http://localhost/api/health

## Resolução

- Identificar processos com consumo elevado.
- Investigar possíveis vazamentos de memória.
- Avaliar os limites de recursos dos containers.
- Verificar a necessidade de expansão de memória.
- Reiniciar processos somente após avaliar o impacto.

## Validação

- Confirmar a normalização da memória.
- Verificar a disponibilidade da aplicação.
- Confirmar a recuperação do alerta no Kibana.
- Documentar a causa e as ações realizadas.
