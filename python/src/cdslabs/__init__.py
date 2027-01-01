"""Datasets for data science courses at the Rutgers Center for Data Science.

>>> import cdslabs
>>> murders = cdslabs.load("murders")
>>> cdslabs.datasets()      # list everything
"""

from pathlib import Path

import pandas as pd

__version__ = "0.1.2"
__all__ = ["load", "datasets", "file_path"]

_DATA = Path(__file__).parent / "data"
_END = ".csv.gz"


def _tables():
    """Map each dataset name to its tables. Most datasets have one, named ""."""
    found = {}
    for path in sorted(_DATA.glob("*" + _END)):
        name, _, part = path.name[: -len(_END)].partition(".")
        found.setdefault(name, {})[part] = path
    return found


def datasets():
    """Return the names of all the datasets."""
    return list(_tables())


def load(name):
    """Load a dataset by name.

    Returns a pandas DataFrame, except for:

    * ``na_example``: a Series
    * ``mnist_27``: a dictionary with DataFrames ``train`` and ``test``
    * ``esl_mixture``: a dictionary with DataFrames ``train`` and ``grid``
    """
    tables = _tables()
    if name not in tables:
        raise ValueError(
            f"There is no dataset called {name!r}. Choose from: {', '.join(tables)}"
        )
    # Only empty cells are missing, so that text such as "None" is kept. A blank
    # line is a missing value too, in a table with one column.
    parts = {
        part: pd.read_csv(
            path, keep_default_na=False, na_values=[""], skip_blank_lines=False
        )
        for part, path in tables[name].items()
    }
    if name == "na_example":
        return parts[""]["x"].rename(name)
    if name == "tb_microbiome_counts":
        return parts[""].set_index("species")
    return parts[""] if "" in parts else parts


def file_path(name):
    """Return the path of a file that comes with the package, such as ``viral.fasta.gz``."""
    files = sorted(p.name for p in _DATA.iterdir() if not p.name.endswith(_END))
    if name not in files:
        raise ValueError(f"There is no file called {name!r}. Choose from: {', '.join(files)}")
    return _DATA / name
