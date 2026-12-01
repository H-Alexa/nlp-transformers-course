import sys, importlib

print("Python:", sys.version.split()[0])
for name in ["numpy", "pandas", "torch", "transformers", "datasets", "tokenizers", "sklearn", "jupyterlab"]:
    try:
        m = importlib.import_module(name)
        print(f"{name:14s} OK  {getattr(m, '__version__', '')}")
    except Exception as e:
        print(f"{name:14s} MISSING ({e})")

import torch
print("MPS (Apple GPU) available:", torch.backends.mps.is_available())
print("CUDA available:", torch.cuda.is_available())

from transformers import pipeline
clf = pipeline("sentiment-analysis")  # downloads a small model on first run
print(clf("Setting up this environment went smoothly!"))
