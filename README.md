
Proyecto: Laboratorio de Ingeniería Social (Phishing) - Unifranz

Autor: Alejandro Iriarte

Materia: Ciberseguridad (8vo Semestre)

Entorno: Simulación de captura de credenciales - Caso YPFB
1. Resumen Técnico

El sistema despliega una infraestructura de red local para simular un vector de ataque por suplantación de identidad. Utiliza contenedores para el frontend y un socket de escucha en Python para el backend (C2).
2. Stack Tecnológico

    Frontend: Nginx (Containerized)

    Backend/C2: Python 3 (Server-side interception)

    Env: Docker-Compose

    Logic: JavaScript Fetch API para exfiltración asíncrona.

3. Instalación y Despliegue (Quickstart)
Bash

# 1. Acceder al directorio
cd ~/ypfb-reto

# 2. Permisos de ejecución
chmod +x iniciar.sh

# 3. Lanzar infraestructura
./iniciar.sh

4. Funcionamiento del Laboratorio

Una vez ejecutado el script iniciar.sh:

    Orquestación: El script detecta la IP privada del host y la inyecta dinámicamente en el frontend (config.js).

    Servicio Web: Se levanta un contenedor Nginx en el puerto 8080 con la interfaz visual.

    Servidor de Escucha: Se inicia el proceso soc_server.py en el puerto 9000 para interceptar peticiones GET con parámetros sensibles.

    Captura: Los datos ingresados se muestran por salida estándar (STDOUT) en la terminal y se persisten en el archivo evidencia_forense.log.

5. Archivos del Sistema

    docker-compose.yml: Definición del servicio web.

    soc_server.py: Listener encargado de la captura y registro forense.

    iniciar.sh: Automatización del despliegue y generación de QR de acceso.

    phishing-site/: Directorio raíz de la web falsa.

Nota: Laboratorio desarrollado para fines académicos y pruebas de penetración controladas.
