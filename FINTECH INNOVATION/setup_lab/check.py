"""Check the NumPy and pandas operations used by the FinTech practicals."""

import numpy as np
import pandas as pd


series = pd.Series(np.array([1.0, 3.0]))
assert series.mean() == 2.0
print(f"FinTech Innovation packages are ready (NumPy {np.__version__}, pandas {pd.__version__}).")
