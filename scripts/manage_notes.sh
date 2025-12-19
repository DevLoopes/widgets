#!/bin/bash

# Define o caminho fixo para evitar erros de diretório
LOG_FILE="$HOME/agenda_notas.txt"
DATE=$(date '+%d/%m %H:%M')

# Pega o argumento (o texto do input)
NOTE="$1"

# Só grava se não estiver vazio
if [ -n "$NOTE" ]; then
    echo "[$DATE] $NOTE" >> "$LOG_FILE"
    
    # Notificação visual para confirmar que funcionou (Requer libnotify)
    notify-send "Eww Agenda" "Nota salva: $NOTE"
fi