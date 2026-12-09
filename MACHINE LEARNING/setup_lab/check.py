"""Verify the notebook, modeling, and serving dependencies without running a lab."""

from importlib import import_module
import platform
import sys


for name in (
    "numpy", "pandas", "matplotlib", "scipy", "sklearn", "joblib", "jupyterlab",
    "ipykernel", "nltk", "flask", "streamlit", "pytest",
):
    import_module(name)

if sys.platform == "darwin" and platform.machine() != "arm64":
    print("PyTorch was skipped for Intel macOS. Use a supported runtime for Labs 7 and 8.")
else:
    torch = import_module("torch")
    assert torch.tensor([1, 2], device="cpu").sum().item() == 3
    print(f"PyTorch {torch.__version__} passed its CPU check.")

print("Machine Learning Python packages are ready.")
