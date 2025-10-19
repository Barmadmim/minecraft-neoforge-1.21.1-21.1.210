# 🎮 Servidor Minecraft NeoForge 1.21.1 con Docker

Servidor automatizado de Minecraft con NeoForge 1.21.1, más de 200 mods y túnel público mediante Ngrok.

## 📋 Tabla de Contenidos

- [Características](#-características)
- [Requisitos](#-requisitos)
- [Instalación](#-instalación)
- [Uso](#-uso)
- [Comandos Docker](#-comandos-docker)
- [Gestión del Servidor](#-gestión-del-servidor)
- [Mods Incluidos](#-mods-incluidos)
- [Configuración](#-configuración)
- [Solución de Problemas](#-solución-de-problemas)
- [Backup y Restauración](#-backup-y-restauración)

---

## ✨ Características

- **NeoForge 21.1.77** para Minecraft 1.21.1
- **200+ mods** preinstalados y configurados
- **Docker** para fácil despliegue
- **Ngrok** para acceso público sin abrir puertos
- **Persistencia de datos** con volúmenes Docker
- **Auto-reinicio** en caso de fallos
- **6GB RAM** asignados por defecto

### 🎯 Mods Principales

- **Oh The Biomes We've Gone** - Nuevos biomas
- **Twilight Forest** - Dimensión del bosque crepuscular
- **Farmer's Delight** - Sistema de cocina mejorado
- **When Dungeons Arise** - Mazmorras épicas
- **Waystones** - Sistema de teletransporte
- **FTB Quests** - Sistema de misiones
- **Open Parties and Claims** - Sistema de protección de terrenos
- **Xaero's Minimap & World Map** - Mapas mejorados
- Y muchos más...

---

## 📦 Requisitos

### Software Necesario

- **Docker Desktop** (Windows/Mac) o **Docker Engine** (Linux)
- **Docker Compose** v2.0+
- **6GB RAM** disponibles mínimo (8GB recomendado)
- **20GB** de espacio en disco

### Cliente Minecraft

- **Minecraft Java Edition** 1.21.1
- **NeoForge 21.1.77** instalado
- Los **mismos mods** del servidor

---

## 🚀 Instalación

### 1. Clonar o Crear el Proyecto

```bash
mkdir minecraft-neoforge
cd minecraft-neoforge
```

### 2. Estructura de Archivos

```
minecraft-neoforge/
├── docker-compose.yml
├── Dockerfile
├── entrypoint.sh
├── ngrok.yml
├── mods/              # Carpeta de mods
├── config/            # Configuraciones
└── data/              # Datos del servidor (se crea automáticamente)
```

### 3. Configurar Ngrok

1. Regístrate en [ngrok.com](https://ngrok.com)
2. Obtén tu **authtoken**
3. Edita `docker-compose.yml` y reemplaza el token:

```yaml
environment:
  - NGROK_AUTHTOKEN=TU_TOKEN_AQUI
```

### 4. Construir y Levantar

```bash
docker-compose up -d --build
```

---

## 🎮 Uso

### Conectarse al Servidor

1. **Obtener la dirección pública:**

```bash
docker-compose logs neoforge-auto | grep "tcp://"
```

Verás algo como: `✅ tcp://4.tcp.ngrok.io:16971`

2. **En Minecraft:**
   - Agregar servidor multijugador
   - Dirección: `4.tcp.ngrok.io:16971` (usar tu dirección)
   - Conectar

### Primera Vez

La primera vez que inicies el servidor, tomará **5-15 minutos** en:
- Instalar NeoForge
- Cargar todos los mods
- Generar el mundo

---

## 🐋 Comandos Docker

### Iniciar el Servidor

```bash
docker-compose up -d
```

### Detener el Servidor

```bash
docker-compose down
```

### Ver Logs en Tiempo Real

```bash
docker-compose logs -f neoforge-auto
```

### Ver Solo los Últimos 100 Logs

```bash
docker-compose logs --tail=100 neoforge-auto
```

### Reiniciar el Servidor

```bash
docker-compose restart
```

### Reconstruir Imagen (después de cambios)

```bash
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Ver Estado del Contenedor

```bash
docker-compose ps
```

### Acceder a la Consola del Servidor

```bash
docker attach neoforge-auto
```

> Para salir sin detener: `Ctrl+P` luego `Ctrl+Q`

### Ver Uso de Recursos

```bash
docker stats neoforge-auto
```

---

## 🎛️ Gestión del Servidor

### Comandos del Servidor

Desde la consola del servidor (`docker attach neoforge-auto`):

```
/help                    # Ver todos los comandos
/list                    # Jugadores conectados
/op <jugador>            # Dar permisos de operador
/deop <jugador>          # Quitar permisos
/whitelist add <jugador> # Agregar a whitelist
/whitelist remove <jugador>
/ban <jugador>           # Banear jugador
/pardon <jugador>        # Desbanear
/stop                    # Detener servidor
/save-all                # Guardar mundo
/time set day            # Cambiar hora
/weather clear           # Clima despejado
/gamemode survival <jugador>
/tp <jugador> <x> <y> <z>
```

### Comandos FTB Quests

```
/ftbquests editing_mode  # Modo edición
/ftbquests change_progress <quest> <jugador> complete
```

### Comandos Open Parties and Claims

```
/opac                    # Menú principal
/opac claim              # Reclamar chunk
/opac unclaim            # Liberar chunk
/opac party create       # Crear party
/opac party invite <jugador>
```

---

## ⚙️ Configuración

### Memoria RAM

Editar `docker-compose.yml`:

```yaml
deploy:
  resources:
    limits:
      memory: 8G        # Máximo
    reservations:
      memory: 6G        # Mínimo
```

O editar `entrypoint.sh`:

```bash
exec java -Xmx6G -Xms4G -jar "$SERVER_JAR" nogui
```

### Puerto del Servidor

Editar `docker-compose.yml`:

```yaml
ports:
  - "25565:25565"  # Cambiar primer número
```

### Propiedades del Servidor

Editar `data/server.properties`:

```properties
# Modo de juego por defecto
gamemode=survival

# Dificultad (peaceful, easy, normal, hard)
difficulty=normal

# PvP
pvp=true

# Whitelist
white-list=false

# Modo online (requiere cuentas premium)
online-mode=false

# Número máximo de jugadores
max-players=20

# Distancia de visión
view-distance=10

# Nombre del mundo
level-name=world

# Seed del mundo (vacío = random)
level-seed=

# Mensaje del día (MOTD)
motd=Servidor NeoForge 1.21.1
```

---

## 🔧 Agregar/Remover Mods

### Agregar Mods

1. Descargar el mod compatible con **NeoForge 1.21.1**
2. Colocar el `.jar` en la carpeta `mods/`
3. Reiniciar el servidor:

```bash
docker-compose restart
```

### Remover Mods

1. Eliminar el `.jar` de la carpeta `mods/`
2. Reiniciar el servidor

> ⚠️ **Importante:** Los jugadores deben tener los mismos mods instalados

### Mods Solo Cliente (NO instalar en servidor)

- Shaders/OptiFine
- JEI (Just Enough Items)
- Minimaps con render
- Mods de sonido/música
- Mods de interfaz/HUD

---

## 🗂️ Estructura de Carpetas

```
minecraft-neoforge/
│
├── docker-compose.yml       # Configuración Docker
├── Dockerfile              # Imagen del servidor
├── entrypoint.sh           # Script de inicio
├── ngrok.yml               # Config Ngrok
│
├── mods/                   # ✅ Mods del servidor
│   ├── mod1.jar
│   ├── mod2.jar
│   └── ...
│
├── config/                 # ✅ Configuraciones de mods
│   ├── some-mod-config.toml
│   └── ...
│
└── data/                   # ✅ Datos persistentes (auto-creado)
    ├── world/              # Mundo del servidor
    ├── world_nether/       # Nether
    ├── world_the_end/      # End
    ├── logs/               # Logs del servidor
    ├── server.properties   # Propiedades
    ├── ops.json           # Operadores
    ├── whitelist.json     # Whitelist
    └── banned-players.json # Baneados
```

---

## 💾 Backup y Restauración

### Crear Backup Manual

```bash
# Detener el servidor
docker-compose down

# Crear backup
tar -czf backup-$(date +%Y%m%d-%H%M%S).tar.gz data/

# Reiniciar
docker-compose up -d
```

### Backup Automático (Script)

Crear `backup.sh`:

```bash
#!/bin/bash
DATE=$(date +%Y%m%d-%H%M%S)
BACKUP_DIR="./backups"
mkdir -p $BACKUP_DIR

echo "Creando backup..."
docker-compose exec neoforge-auto rcon-cli save-off
docker-compose exec neoforge-auto rcon-cli save-all
tar -czf $BACKUP_DIR/backup-$DATE.tar.gz data/world
docker-compose exec neoforge-auto rcon-cli save-on
echo "Backup completado: backup-$DATE.tar.gz"
```

### Restaurar Backup

```bash
# Detener servidor
docker-compose down

# Restaurar
tar -xzf backup-FECHA.tar.gz

# Iniciar
docker-compose up -d
```

---

## 🐛 Solución de Problemas

### El servidor no inicia

**Ver logs:**
```bash
docker-compose logs neoforge-auto
```

**Causas comunes:**
- Mods incompatibles
- Falta de memoria RAM
- Puerto 25565 ocupado

### "Out of Memory" Error

**Aumentar RAM:**
Editar `docker-compose.yml`:
```yaml
memory: 8G
```

### Mods no cargan

1. Verificar compatibilidad con NeoForge 1.21.1
2. Verificar dependencias de mods
3. Ver logs: `docker-compose logs | grep ERROR`

### No puedo conectarme

1. **Verificar ngrok:**
```bash
docker-compose logs | grep "tcp://"
```

2. **Verificar que el servidor esté corriendo:**
```bash
docker-compose ps
```

3. **Verificar mods del cliente** (deben coincidir)

### Servidor lento/lag

**Optimizaciones:**

1. Reducir `view-distance` en `server.properties`:
```properties
view-distance=8
```

2. Reducir `simulation-distance`:
```properties
simulation-distance=6
```

3. Limpiar entidades:
```
/kill @e[type=!player]
```

### Mundo corrupto

**Regenerar chunks:**
```bash
docker-compose down
rm -rf data/world/region/*
docker-compose up -d
```

---

## 📊 Monitoreo

### Ver Rendimiento

```bash
docker stats neoforge-auto
```

### Ver Jugadores Online

```bash
docker exec neoforge-auto rcon-cli list
```

### Ver TPS (Ticks Por Segundo)

En el juego:
```
/spark tps
```

---

## 🔐 Seguridad

### Activar Whitelist

En `server.properties`:
```properties
white-list=true
```

Agregar jugadores:
```bash
docker attach neoforge-auto
/whitelist add NombreJugador
```

### Modo Online

Para requerir cuentas premium, en `server.properties`:
```properties
online-mode=true
```

### Operadores

```bash
docker attach neoforge-auto
/op TuNombre
```

---

## 🆘 Soporte

### Logs Importantes

**Servidor:**
```bash
docker-compose logs neoforge-auto > server-logs.txt
```

**Crash reports:**
```bash
ls -la data/crash-reports/
```

### Enlaces Útiles

- [NeoForge Wiki](https://docs.neoforged.net/)
- [Docker Documentation](https://docs.docker.com/)
- [Ngrok Documentation](https://ngrok.com/docs)
- [CurseForge](https://www.curseforge.com/minecraft/mc-mods)
- [Modrinth](https://modrinth.com/)

---

## 📝 Notas Adicionales

### Cambiar Ngrok Region

Editar `ngrok.yml`:
```yaml
region: us  # us, eu, ap, au, sa, jp, in
```

### Limitar Ancho de Banda

En `server.properties`:
```properties
network-compression-threshold=256
rate-limit=0
```

### Pregenerar Chunks

Para reducir lag:
```bash
docker attach neoforge-auto
/chunky radius 5000
/chunky start
```

---

## 📄 Licencia

Este proyecto es de código abierto. Los mods incluidos tienen sus propias licencias individuales.

---

## 🎉 Créditos

- **NeoForge Team** - Framework de modding
- **Autores de mods** - Todos los creadores de contenido
- **Docker** - Containerización
- **Ngrok** - Túnel público

---

## 🚀 Comandos Rápidos

```bash
# Iniciar
docker-compose up -d

# Detener
docker-compose down

# Logs
docker-compose logs -f neoforge-auto

# Reiniciar
docker-compose restart

# Backup
tar -czf backup-$(date +%Y%m%d).tar.gz data/

# Actualizar mods
docker-compose down
# ... agregar/quitar mods en ./mods/
docker-compose up -d
```

---

**¡Disfruta tu servidor!** 🎮✨