#!/bin/bash

# Obtém containers (rodando e parados)
# Formata: ID, Nome, Status, Portas
docker ps -a --format '{{json .}}' | jq -s '.' | jq 'map({
    id: .ID,
    name: .Names,
    status: .Status,
    state: .State, 
    ports: .Ports,
    image: .Image
})'