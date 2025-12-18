#!/bin/bash

# Define o nome da janela definido no seu eww.yuck
WINDOW_NAME="music_window"
IS_OPEN="false"

# Loop infinito que verifica a cada 1 segundo
while true; do
    # Obtém o status do player (Playing, Paused, Stopped ou vazio)
    STATUS=$(playerctl status 2>/dev/null)

    # Lógica: Se estiver Tocando (Playing) ou Pausado (Paused), mostra o widget.
    # Se estiver Parado (Stopped) ou sem player, esconde.
    if [[ "$STATUS" == "Playing" || "$STATUS" == "Paused" ]]; then
        if [ "$IS_OPEN" == "false" ]; then
            eww open $WINDOW_NAME
            IS_OPEN="true"
        fi
    else
        if [ "$IS_OPEN" == "true" ]; then
            eww close $WINDOW_NAME
            IS_OPEN="false"
        fi
    fi

    sleep 1
done
