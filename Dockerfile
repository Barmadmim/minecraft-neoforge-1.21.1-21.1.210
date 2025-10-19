FROM openjdk:21-jdk-slim

# Instalar dependencias y ngrok v3
RUN apt-get update && apt-get install -y curl unzip jq wget && \
    wget -q https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.tgz -O ngrok.tgz && \
    tar -xzf ngrok.tgz -C /usr/local/bin && \
    rm ngrok.tgz && \
    chmod +x /usr/local/bin/ngrok && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Crear directorio temporal para instalación
WORKDIR /tmp/neoforge-install

# Descargar e instalar NeoForge
ENV NEOFORGE_VERSION="21.1.210"

RUN echo "📦 Descargando NeoForge Installer ${NEOFORGE_VERSION}..." && \
    wget -O neoforge-installer.jar \
    "https://maven.neoforged.net/releases/net/neoforged/neoforge/${NEOFORGE_VERSION}/neoforge-${NEOFORGE_VERSION}-installer.jar" && \
    echo "✅ Descarga del instalador completada"

RUN echo "🔧 Instalando servidor NeoForge..." && \
    java -jar neoforge-installer.jar --installServer && \
    echo "✅ Instalación completada" && \
    echo "📁 Archivos instalados:" && \
    ls -lh

# Crear directorio de configuración de ngrok
RUN mkdir -p /root/.config/ngrok

# Copiar configuración de ngrok
COPY ./ngrok.yml /root/.config/ngrok/ngrok.yml

# Copiar entrypoint
COPY ./entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Cambiar al directorio del servidor
WORKDIR /server

EXPOSE 25565

ENTRYPOINT ["/entrypoint.sh"]