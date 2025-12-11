#!/bin/bash

# 1. Iniciamos Tmate en segundo plano
# La opción -F hace que corra, pero el '&' lo manda al fondo para seguir ejecutando comandos
tmate -F &

# 2. Esperamos 5 segundos para asegurar que Tmate conecte con sus servidores
sleep 5

# 3. Imprimimos el enlace de conexión en los Logs de Railway
echo "-----------------------------------------------------------"
echo "✅ VPS INICIADO CORRECTAMENTE"
echo "📋 Copia y pega el siguiente comando en tu terminal:"
echo "-----------------------------------------------------------"
# Este comando le pide a la sesión activa de tmate que nos diga su dirección SSH
tmate -S /tmp/tmate.sock display -p "#{tmate_ssh}"
echo "-----------------------------------------------------------"

# 4. El truco del "Keep Alive"
# Si el script termina aquí, Docker piensa que el trabajo acabó y apaga el VPS.
# 'tail -f /dev/null' es un comando que se queda leyendo "la nada" infinitamente.
tail -f /dev/null
