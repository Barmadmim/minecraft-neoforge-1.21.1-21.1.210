#!/bin/bash

echo "🚀 Iniciando servidor NeoForge..."

# Copiar archivos de instalación al directorio del servidor si no existen
if [ ! -d "/server/libraries" ]; then
    echo "📦 Copiando archivos de instalación desde /tmp/neoforge-install..."
    echo "📁 Archivos disponibles:"
    ls -lah /tmp/neoforge-install/
    cp -r /tmp/neoforge-install/* /server/
    echo "✅ Archivos copiados"
    echo "📁 Verificando /server después de copiar:"
    ls -lah /server/
fi

# Crear eula.txt si no existe
if [ ! -f "/server/eula.txt" ]; then
    echo "eula=true" > /server/eula.txt
fi

# Iniciar ngrok en segundo plano
if [ ! -z "$NGROK_AUTHTOKEN" ]; then
    echo "🔐 Configurando ngrok..."
    ngrok config add-authtoken $NGROK_AUTHTOKEN
    ngrok tcp 25565 --log=stdout > /tmp/ngrok.log &
    NGROK_PID=$!
    
    # Esperar a que ngrok esté listo
    sleep 5
    
    # Obtener URL pública
    PUBLIC_URL=$(curl -s http://localhost:4040/api/tunnels | jq -r '.tunnels[0].public_url')
    
    echo "=== 🌍 DIRECCIÓN PÚBLICA DEL SERVIDOR ==="
    echo "✅ $PUBLIC_URL"
    echo "🔗 Los jugadores pueden conectarse usando esta dirección"
    echo "========================================="
fi

cd /server

# Buscar el JAR del servidor o script de ejecución
if [ -f "run.sh" ]; then
    echo "✅ Ejecutando con run.sh"
    chmod +x run.sh
    exec ./run.sh
elif [ -f "run.bat" ]; then
    echo "✅ Encontrado run.bat, extrayendo comando..."
    # Extraer el comando java del run.bat y ejecutarlo
    SERVER_JAR=$(ls -1 libraries/net/neoforged/neoforge/*/unix_args.txt 2>/dev/null | head -n 1 | xargs dirname | xargs basename)
    if [ ! -z "$SERVER_JAR" ]; then
        exec java @libraries/net/neoforged/neoforge/${SERVER_JAR}/unix_args.txt "$@" nogui
    fi
else
    # Buscar cualquier JAR del servidor
    SERVER_JAR=$(find . -maxdepth 1 -type f \( -name "*server*.jar" -o -name "neoforge*.jar" \) ! -name "*installer*" | head -n 1)
    
    if [ ! -z "$SERVER_JAR" ]; then
        echo "✅ Encontrado servidor: $SERVER_JAR"
        exec java -Xmx5G -Xms4G -jar "$SERVER_JAR" nogui
    else
        echo "❌ ERROR: No se encontró el ejecutable del servidor"
        echo "📁 Contenido del directorio /server:"
        ls -lah /server
        echo ""
        echo "📁 Contenido del directorio /tmp/neoforge-install:"
        ls -lah /tmp/neoforge-install
        exit 1
    fi
fi