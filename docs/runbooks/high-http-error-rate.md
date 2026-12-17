# Runbook - High HTTP Error Rate

## Condição do alerta

- Error Rate superior a 5%.
- Janela de análise: 5 minutos.
- Mínimo de 10 requisições.
- Avaliação a cada 1 minuto.

## Possíveis causas

- Falha interna da aplicação.
- Container indisponível.
- Falha de comunicação com o upstream.
- Sobrecarga de recursos.
- Erros de configuração do Nginx.

## Investigação

1. Verificar o dashboard Application Monitoring.
2. Identificar os endpoints com erros HTTP 5xx.
3. Verificar a saúde da API:

   curl -i http://localhost/api/health

4. Verificar o Nginx:

   sudo systemctl status nginx
   sudo tail -n 50 /var/log/nginx/access.log
   sudo tail -n 50 /var/log/nginx/error.log

5. Verificar o container:

   sudo docker ps
   sudo docker logs --since 10m devops-api
   sudo docker stats --no-stream

## Resolução

- Identificar a causa raiz.
- Corrigir a falha identificada.
- Reiniciar serviços somente quando necessário.

## Validação

- Confirmar HTTP 200 no endpoint /api/health.
- Verificar a redução do Error Rate.
- Confirmar a recuperação do alerta no Elastic.
- Documentar o incidente.
