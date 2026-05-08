#!/bin/bash

IP_LOCAL=$(hostname -I | awk '{print $1}')
echo -e "\e[92m[+] Configurando infraestructura para la IP: $IP_LOCAL\e[0m"

echo "const SERVER_IP = '$IP_LOCAL';" > ./phishing-site/config.js

echo -e "\e[94m[+] Iniciando Servidor Web (Nginx) en puerto 8080...\e[0m"
docker compose down 2>/dev/null
docker compose up -d

echo -e "\n\e[93m=== ESCANEA ESTE QR PARA ENTRAR A LA PRUEBA ===\e[0m"
qrencode -t ansiutf8 "http://$IP_LOCAL:8080"
echo -e "\e[93mURL Directa: http://$IP_LOCAL:8080\e[0m\n"

python3 soc_server.py

trap "echo -e '\n\e[91m[!] Apagando infraestructura...\e[0m'; docker compose down; exit" INT
