# cdslabs

Datasets for data science courses and bootcamps at the Rutgers Center for Data Science.

## Install

In the R console in Positron:

```r
install.packages("remotes")
remotes::install_github("wevanjohnson/cdslabs")
```

## Use

```r
library(cdslabs)
head(murders)                # use a dataset by name
?murders                     # what it is, and where it came from
data(package = "cdslabs")    # list everything
```

## Datasets

| Topic | Datasets |
|---|---|
| Public health | `murders`, `gapminder`, `us_contagious_diseases`, `heights` |
| Tuberculosis | `tb_nanostring`, `tb_microbiome_counts` and `_samples`, `hivtb_counts` and `_samples`, `india_tb_counts` and `_samples` |
| Genomics | `tissue_gene_expression`, and `viral.fasta.gz` (file) |
| Machine learning practice | `mnist_27`, `olive`, `movielens`, `polls_2008`, `cereal`, `car_prices`, `esl_mixture` |
| Coding practice | `na_example`, and `fertility-two-countries-example.csv` (file) |

Open the files with `system.file("extdata", "viral.fasta.gz", package = "cdslabs")`.

## Sources

Every dataset has a help page that cites its source. Several come from the
[dslabs](https://CRAN.R-project.org/package=dslabs) package by Rafael Irizarry and Amy Gill (Artistic-2.0).
Please cite the original sources, not this package.
