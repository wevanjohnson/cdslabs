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

`nhanes_diet` is the same table in R and Python. It has one row for each of 3,709 adults from NHANES 2017-2018, with no missing values:

| Columns | Meaning |
|---|---|
| `person_id` | CDC's public survey number |
| `age`, `sex`, `race_ethnicity`, `education` | Demographics. Ages over 80 are recorded as 80 |
| `income_poverty_ratio` | Family income divided by the poverty line, up to 5 |
| `energy_kcal` to `alcohol_g` | Food and drink on one day, from an interview: 15 nutrients |
| `bmi`, `waist_cm`, `systolic_bp`, `diastolic_bp` | Exam measurements. Blood pressure is the average of up to 3 readings |
| `hba1c`, `total_cholesterol` | Blood tests: percent, and mg/dL |
| `diabetes` | `yes` if told by a doctor, or if `hba1c` is 6.5 or higher |

To predict `diabetes`, leave out `hba1c`, because it is part of the definition. One day of food is a rough picture of
someone's usual diet. People with any missing value were left out and survey weights are not included, so do not use it
to estimate rates for the US population. The older `nhanes` table repeats some people, so use `nhanes_diet` for training and test sets.

The larger data (`get_india_tb()`, `get_hivtb()`, and `get_course_file()`) are only in the R package for now.

## Sources

The data belong to their original authors. See the [main page](https://github.com/wevanjohnson/cdslabs#sources) and
[COPYRIGHTS](https://github.com/wevanjohnson/cdslabs/blob/main/inst/COPYRIGHTS) for sources and terms.
In particular, `movielens` may not be used commercially without permission.
