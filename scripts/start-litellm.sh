#!/usr/bin/env bash
set -euo pipefail

if [ ! -f ".env" ]; then
  echo "Arquivo .env nao encontrado. Rode: cp .env.example .env"
  exit 1
fi

if [ ! -f "litellm_config.yaml" ]; then
  echo "Arquivo litellm_config.yaml nao encontrado. Rode: cp litellm_config.example.yaml litellm_config.yaml"
  exit 1
fi

docker compose up litellm
