#!/usr/bin/env bash
# One-shot setup for the NLP / Transformers course (macOS, Apple Silicon).
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v conda >/dev/null 2>&1; then
  echo "conda not found. Open 'Anaconda Prompt'/a new terminal where conda works, then re-run." >&2
  exit 1
fi

if conda env list | awk '{print $1}' | grep -qx ml; then
  echo "Env 'ml' exists -> updating"
  conda env update -n ml -f environment.yml --prune
else
  conda env create -f environment.yml
fi

# Register the env as a Jupyter kernel named "ML"
conda run -n ml python -m ipykernel install --user --name ml --display-name "ML"

conda run -n ml python verify_setup.py
echo
echo "Done. Start with:  conda activate ml && jupyter lab"
