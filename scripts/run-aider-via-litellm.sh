#!/usr/bin/env bash
set -euo pipefail

if [ ! -f ".env" ]; then
  echo "Arquivo .env nao encontrado. Rode: cp .env.example .env"
  exit 1
fi

set -a
source .env
set +a

MODEL="${1:-${DEFAULT_AIDER_MODEL:-openai/gpt-4.1}}"

if [ -z "${LITELLM_MASTER_KEY:-}" ]; then
  echo "LITELLM_MASTER_KEY nao definido no .env"
  exit 1
fi

export OPENAI_API_BASE="${LITELLM_BASE_URL:-http://localhost:4000}/v1"
export OPENAI_API_KEY="$LITELLM_MASTER_KEY"

aider --model "openai/$MODEL"
