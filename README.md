# cdslabs

Datasets for data science courses and bootcamps at the Rutgers Center for Data Science.

## Install

In the R console in Positron:

```r
install.packages("remotes")
remotes::install_github("wevanjohnson/cdslabs")
```

Using Python? The same datasets are in the [python](python/) folder. In the Terminal in Positron:

```bash
pip install "https://github.com/wevanjohnson/cdslabs/archive/main.zip#subdirectory=python"
```

Then load data with `import cdslabs` and `cdslabs.load("murders")`.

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
| Tuberculosis | `tb_nanostring`, `tb_microbiome_counts` and `tb_microbiome_samples`, and `nanostring_annotation.txt` (file) |
| Genomics | `tissue_gene_expression`, and `viral.fasta.gz` (file) |
| Machine learning practice | `mnist_27`, `olive`, `movielens`, `polls_2008`, `cereal`, `car_prices`, `esl_mixture` |
| Coding practice | `na_example`, `fertility-two-countries-example.csv` (file), and `clinic_visits.csv` (file): a small, made-up clinic file with common data entry problems |

Open the files with `system.file("extdata", "viral.fasta.gz", package = "cdslabs")`.

## Workshop files

Small, ready-to-use CSV files for single workshops are in [workshops](workshops/). They are not part of the installed package.

| Workshop | Files |
|---|---|
| [Kyung Hee University winter program, January 2027](workshops/khu2027/) | TB NanoString, and TB and malnutrition RNA-seq |

## Larger data, downloaded when you need it

Some data are too large to install with the package. These functions download them once and keep a copy on your computer.

| Function | What you get |
|---|---|
| `get_india_tb()` | RNA-seq of TB and malnutrition in India, 91 people in two batches |
| `get_hivtb()` | RNA-seq of HIV and TB in Uganda, 33 people |
| `get_course_file()` | Sequencing reads and genome files for alignment practice. Run it with no name to list them. |

The two RNA-seq studies come from our [curatedTBData](https://bioconductor.org/packages/curatedTBData) package.
Install it once:

```r
install.packages("BiocManager")
BiocManager::install("curatedTBData")
```

Then:

```r
hivtb <- get_hivtb()
dim(hivtb$counts)       # genes by samples
head(hivtb$samples)     # one row per sample
```

## Hands-on examples from our own research

Many of these datasets come from studies and software by our group and collaborators.

| Data | Read more |
|---|---|
| `tb_nanostring` | Kaipilyawar et al. (2022), a TB gene signature. [Clin Infect Dis 75:1022](https://doi.org/10.1093/cid/ciac010) |
| `get_india_tb()` | Johnson et al. (2021), TB signatures and malnutrition. [BMC Infect Dis 21:106](https://doi.org/10.1186/s12879-020-05598-z) |
| `get_india_tb()` | VanValkenburg et al. (2022), malnutrition and inflammation. [Front Immunol 13:1011166](https://doi.org/10.3389/fimmu.2022.1011166) |
| `get_hivtb()` | Verma et al. (2018), TB in advanced HIV. [BMC Infect Dis 18:220](https://doi.org/10.1186/s12879-018-3127-4) |
| curatedTBData | Wang et al. (2025), 49 curated TB studies. [Tuberculosis 153:102649](https://doi.org/10.1016/j.tube.2025.102649) |
| Batch correction practice | Manimaran et al. (2016), BatchQC. [Bioinformatics 32:3836](https://doi.org/10.1093/bioinformatics/btw538) |

## Get the latest version

The package on GitHub is updated as the courses go. To update, run the install line again:

```r
remotes::install_github("wevanjohnson/cdslabs")
```

See [NEWS.md](NEWS.md) for what changed. If you need an exact version for a paper or a homework,
add its tag: `remotes::install_github("wevanjohnson/cdslabs@v0.1.0")`.

## Sources

Every dataset has a help page that cites its source. Several come from the
[dslabs](https://CRAN.R-project.org/package=dslabs) package by Rafael Irizarry and Amy Gill (Artistic-2.0).
Please cite the original sources, not this package. Reuse terms that differ from the package license are in
[inst/COPYRIGHTS](inst/COPYRIGHTS); in particular, `movielens` may not be used commercially without permission.
