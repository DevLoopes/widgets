#!/bin/bash

# Define um timeout de 2 segundos para não travar o PC se a internet estiver lenta
WEATHER_JSON=$(curl -s --max-time 2 "wttr.in?format=j1")

# Se o curl falhou ou veio vazio
if [ -z "$WEATHER_JSON" ]; then
    echo '{"temp": "--", "desc": "Offline", "icon": ""}'
    exit 0
fi

# Tenta processar. Se der erro no jq, usa valores padrão.
echo "$WEATHER_JSON" | jq -c -r '
  try ({
    temp: .current_condition[0].temp_C,
    desc: (.current_condition[0].lang_pt[0].value // .current_condition[0].weatherDesc[0].value),
    icon: (
        if (.current_condition[0].weatherDesc[0].value | contains("Rain")) then ""
        elif (.current_condition[0].weatherDesc[0].value | contains("Cloud")) then ""
        elif (.current_condition[0].weatherDesc[0].value | contains("Clear") then "")
        elif (.current_condition[0].weatherDesc[0].value | contains("Sun") then "")
        else "" end
    )
  }) catch {"temp": "Err", "desc": "Erro JSON", "icon": ""}
'