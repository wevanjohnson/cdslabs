# TB data for the KHU workshop (Jan 19-21, 2027)

Two CSV files, one row per person, no missing values. No install is needed in Google Colab:

```python
import pandas as pd

base = "https://raw.githubusercontent.com/wevanjohnson/cdslabs/main/workshops/khu2027/"
nanostring = pd.read_csv(base + "tb_nanostring.csv")
malnutrition = pd.read_csv(base + "tb_malnutrition.csv")
```

## tb_nanostring.csv (179 people, 107 genes)
| Column | Meaning |
|---|---|
| `sample_id` | New label, N001 to N179, in random order |
| `tb_status` | `TB` (active, 79) or `LTBI` (latent infection, 100) |
| remaining 107 | Blood gene expression, normalized and scaled (mean 0, SD 1 per gene) |

Source: `tb_nanostring` in github.com/wevanjohnson/cdslabs. Kaipilyawar et al. 2022, doi:10.1093/cid/ciac010.
All source rows and genes are kept. `IL.13` was renamed `IL13`, and values were rounded to 4 decimals.

## tb_malnutrition.csv (91 people, 1,057 genes)
| Column | Meaning |
|---|---|
| `sample_id` | New label, M001 to M091, in random order |
| `tb_status` | `TB` (44) or `LTBI` (47) |
| `nutrition` | `malnourished` (BMI below 16, 41) or `well_nourished` (BMI 16 or above, 50) |
| `bmi` | Body mass index, 1 decimal |
| `batch` | `batch_1` (48) or `batch_2` (43): two studies sequenced separately |
| remaining 1,057 | Blood RNA-seq expression, log2(counts per million + 1) |

Source: GEO GSE152218 (batch_1) and GSE101705 (batch_2), through Bioconductor curatedTBData, joined the same way as
`get_india_tb()` in cdslabs. Johnson et al. 2021, doi:10.1186/s12879-020-05598-z; VanValkenburg et al. 2022,
doi:10.3389/fimmu.2022.1011166.
Genes: the 1,000 most variable within batch (chosen without using TB or nutrition labels), plus NanoString panel genes
that were expressed. 91 of the 107 panel genes are in this file. Genes on the Y chromosome, XIST, HLA genes, immune
receptor segments and most non-coding genes were left out.

## De-identification
GEO accession numbers, age and sex are not in these files. Rows were shuffled and relabeled, and no key was kept.
The malnutrition study is public on GEO, so a person could still match its expression values back to the GEO record.

## Limits to teach
| TB status, nutrition | batch_1 | batch_2 |
|---|---|---|
| LTBI, malnourished | 16 | 0 |
| LTBI, well nourished | 16 | 15 |
| TB, malnourished | 16 | 9 |
| TB, well nourished | 0 | 19 |

- Batch, TB and nutrition are entangled. Values are not batch corrected, and a model can tell the batches apart almost perfectly.
- `well_nourished` here means BMI 16 or above. It includes people who are underweight by the usual 18.5 cutoff.
- NanoString genes were scaled using all 179 people before any train/test split, which is a mild data leak.
