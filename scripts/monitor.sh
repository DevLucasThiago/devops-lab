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

echo "===== PAGINA WEB ====="

HTTP=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 http://localhost)

if [ "$HTTP" = "200" ]; then
    echo "[OK] Pagina disponivel - HTTP $HTTP"
else
    echo "[ALERTA] Pagina indisponivel - HTTP $HTTP"
fi

echo "===== STATUS DA API ====="

API=$(curl -s -o /dev/null -w "%{http_code} %{time_total}" --max-time 5 http://localhost/api/health)

API_HTTP=$(echo "$API" | awk '{print $1}')
API_TEMPO=$(echo "$API" | awk '{print $2}')

if [ "$API_HTTP" = "200" ]; then
    echo "[OK] API disponivel - HTTP $API_HTTP"
else
    echo "[ALERTA] API indisponivel - HTTP $API_HTTP"
fi

echo "Tempo da requisicao: ${API_TEMPO}s"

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
