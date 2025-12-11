# Usamos Ubuntu 22.04 como base (ligero y compatible)
FROM ubuntu:22.04

# Evitamos preguntas de configuración durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# 1. Actualizamos e instalamos lo básico
# tmate: Para la conexión remota
# nano: Para editar archivos
# curl/wget: Para descargar cosas
# git: Para clonar repositorios
# sudo: Para permisos de administrador
RUN apt-get update && apt-get install -y \
    tmate \
    nano \
    curl \
    wget \
    git \
    sudo \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

# 2. Copiamos tu script al contenedor
COPY start.sh /start.sh

# 3. Le damos permisos de ejecución al script
RUN chmod +x /start.sh

# 4. Ejecutamos el script al iniciar
CMD ["/start.sh"]
