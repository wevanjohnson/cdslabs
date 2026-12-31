# cdslabs for Python

The same datasets as the [cdslabs](https://github.com/wevanjohnson/cdslabs) R package, as `pandas` DataFrames.

## Install

In the Terminal, with your virtual environment active:

```bash
pip install "https://github.com/wevanjohnson/cdslabs/archive/main.zip#subdirectory=python"
```

To update later, add `--force-reinstall --no-deps` after `install`.

## Use

```python
import cdslabs

murders = cdslabs.load("murders")          # load a dataset by name
cdslabs.datasets()                         # list everything
cdslabs.file_path("viral.fasta.gz")        # find a file that comes with the package
```

`mnist_27` and `esl_mixture` come as dictionaries of DataFrames, for example `cdslabs.load("mnist_27")["train"]`.

Some datasets that already come with R are included too, so Python users have the same data: `airquality`, `bod`, `chickweight`, `co2` (one row per year), `dnase`, `eustockmarkets`, `formaldehyde`, `orange`, `toothgrowth`, `ucbadmissions` (one column per department), and `nhanes` (six columns from the [NHANES](https://CRAN.R-project.org/package=NHANES) package).

The larger data (`get_india_tb()`, `get_hivtb()`, and `get_course_file()`) are only in the R package for now.

## Sources

The data belong to their original authors. See the [main page](https://github.com/wevanjohnson/cdslabs#sources) and
[COPYRIGHTS](https://github.com/wevanjohnson/cdslabs/blob/main/inst/COPYRIGHTS) for sources and terms.
In particular, `movielens` may not be used commercially without permission.
