"""Verify the notebook, search, and OCR dependencies without running a lab."""

from importlib import import_module
from pathlib import Path
import shutil


for name in ("numpy", "pandas", "matplotlib", "scipy", "sklearn", "PIL", "pytesseract", "pytest", "jupyterlab", "ipykernel"):
    import_module(name)

tesseract = shutil.which("tesseract")
windows_default = Path(r"C:\Program Files\Tesseract-OCR\tesseract.exe")
if tesseract is None and windows_default.is_file():
    tesseract = str(windows_default)

print("Artificial Intelligence Python packages are ready.")
if tesseract:
    print(f"Tesseract found at {tesseract}. Run its version check before live OCR in Lab 6.")
else:
    print("Tesseract was not found. Lab 6 can run on the supplied cached OCR predictions.")
