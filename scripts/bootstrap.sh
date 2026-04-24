#!/usr/bin/env bash
set -euo pipefail

python -m pip install --upgrade pip
python -m pip install aider-install
aider-install

echo "Aider instalado. Agora configure .env e litellm_config.yaml antes de iniciar o proxy."
