# Runbook - High Disk Utilization

## Objetivo

Investigar e solucionar incidentes relacionados
à utilização elevada de armazenamento.

## Condição do alerta

Utilização de disco superior ao limite
configurado na regra do Kibana.

## Impactos potenciais

- Falhas na gravação de arquivos.
- Interrupção da geração de logs.
- Falhas em aplicações e containers.
- Indisponibilidade de serviços.

## Investigação

1. Verificar a utilização dos discos:
   df -h

2. Verificar a utilização de inodes:
   df -i

3. Identificar os maiores diretórios:
   sudo du -xhd1 / 2>/dev/null | sort -hr

4. Verificar o tamanho dos logs:
   sudo du -sh /var/log/*

5. Verificar o armazenamento do Docker:
   sudo docker system df

6. Verificar o armazenamento do journal:
   sudo journalctl --disk-usage

7. Verificar a disponibilidade da API:
   curl -i http://localhost/api/health

## Resolução

- Identificar a origem do consumo elevado.
- Avaliar arquivos temporários e logs antigos.
- Verificar imagens e containers não utilizados.
- Avaliar políticas de retenção de logs.
- Avaliar a expansão do armazenamento.
- Não excluir arquivos sem verificar seu impacto.

## Validação

- Confirmar a redução da utilização do disco.
- Verificar a disponibilidade da aplicação.
- Confirmar a recuperação do alerta no Kibana.
- Documentar a causa e as ações realizadas.
