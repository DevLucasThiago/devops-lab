#!/bin/bash

SERVIDOR=$(hostname)
DATA=$(date)
NGINX=$(systemctl is-active nginx)

echo "===== DEVOPS LAB ====="
echo "Servidor: $SERVIDOR"
echo "Data: $DATA"

echo "===== STATUS DO NGINX ====="

if [ "$NGINX" = "active" ]; then
    echo "[OK] Nginx operacional"
else
    echo "[ALERTA] Nginx indisponivel"
fi

echo "===== STATUS HTTP ====="

HTTP=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 http://localhost)

if [ "$HTTP" = "200" ]; then
    echo "[OK] Aplicacao disponivel - HTTP $HTTP"
else
    echo "[ALERTA] Falha na aplicacao - HTTP $HTTP"
fi

echo "===== MEMORIA ====="

MEMORIA=$(free | awk '/^Mem:/ {printf "%.0f\n", ($2-$7)/$2 * 100}')

if [ "$MEMORIA" -ge 80 ]; then
    echo "[ALERTA] Memoria elevada: $MEMORIA%"
else
    echo "[OK] Memoria normal: $MEMORIA%"
fi

echo "===== ARMAZENAMENTO ====="

DISCO=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$DISCO" -ge 80 ]; then
    echo "[ALERTA] Disco elevado: $DISCO%"
else
    echo "[OK] Disco normal: $DISCO%"
fi
