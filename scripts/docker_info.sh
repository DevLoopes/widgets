#!/bin/bash

# Verifica se o docker está rodando e acessível
if ! docker ps > /dev/null 2>&1; then
    # Se der erro (docker desligado ou sem permissão), retorna array vazio JSON
    echo "[]"
    exit 0
fi

# Obtém os dados. Se a saída for vazia (nenhum container), garante array vazio.
DATA=$(docker ps -a --format '{{json .}}' | jq -s '.')

if [ "$DATA" == "null" ] || [ -z "$DATA" ]; then
    echo "[]"
else
    echo "$DATA" | jq 'map({
        id: .ID,
        name: .Names,
        status: .Status,
        state: .State, 
        ports: .Ports,
        image: .Image
    })'
fi