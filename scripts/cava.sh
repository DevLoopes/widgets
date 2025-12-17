#!/bin/bash

# Mata instâncias antigas do cava para não sobrecarregar a CPU
pkill -f "cava -p /dev/stdin"

# Configuração injetada diretamente
config_file=$(mktemp)
cat <<EOF > "$config_file"
[general]
framerate = 60
bars = 12
[input]
method = pulse
source = auto
[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 6
[smoothing]
integral = 70
monstercat = 1
waves = 0
EOF

cava -p "$config_file" | sed -u 's/;//g;s/0/ /g;s/1/▂/g;s/2/▃/g;s/3/▄/g;s/4/▅/g;s/5/▆/g;s/6/▇/g;s/7/█/g;'