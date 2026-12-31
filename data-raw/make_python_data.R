# Writes the R datasets to CSV files for the Python package in python/.
# Run from the package folder, after the R datasets change:
#   Rscript data-raw/make_python_data.R
out <- "python/src/cdslabs/data"
dir.create(out, recursive = TRUE, showWarnings = FALSE)
e <- new.env()
for (f in list.files("data", "[.]rda$", full.names = TRUE)) load(f, e)

save_csv <- function(x, name) {
  con <- gzfile(file.path(out, paste0(name, ".csv.gz")), "wt", encoding = "UTF-8")
  on.exit(close(con))
  write.csv(as.data.frame(x), con, row.names = FALSE, na = "")
}

special <- c("na_example", "mnist_27", "esl_mixture", "tissue_gene_expression",
             "tb_microbiome_counts")
for (name in setdiff(ls(e), special)) save_csv(e[[name]], name)

save_csv(data.frame(x = e$na_example), "na_example")
save_csv(e$mnist_27$train, "mnist_27.train")
save_csv(e$mnist_27$test, "mnist_27.test")
save_csv(data.frame(tissue = e$tissue_gene_expression$y,
                    e$tissue_gene_expression$x, check.names = FALSE),
         "tissue_gene_expression")
save_csv(data.frame(species = rownames(e$tb_microbiome_counts),
                    e$tb_microbiome_counts, check.names = FALSE),
         "tb_microbiome_counts")

mix <- e$esl_mixture
save_csv(data.frame(x1 = mix$x[, 1], x2 = mix$x[, 2], y = mix$y), "esl_mixture.train")
save_csv(data.frame(x1 = mix$xnew[, 1], x2 = mix$xnew[, 2], prob = as.vector(mix$prob)),
         "esl_mixture.grid")

file.copy(list.files("inst/extdata", full.names = TRUE), out, overwrite = TRUE)

# Datasets that come with R, with lower-case names and simple columns
save_csv(airquality, "airquality")
save_csv(BOD, "bod")
save_csv(ChickWeight, "chickweight")
save_csv(DNase, "dnase")
save_csv(EuStockMarkets, "eustockmarkets")
save_csv(Formaldehyde, "formaldehyde")
save_csv(Orange, "orange")
save_csv(ToothGrowth, "toothgrowth")
co2_wide <- as.data.frame(matrix(co2, ncol = 12, byrow = TRUE, dimnames = list(NULL, month.abb)))
save_csv(cbind(year = 1959:1997, co2_wide), "co2")
admit <- reshape(as.data.frame(UCBAdmissions), direction = "wide", timevar = "Dept",
                 idvar = c("Admit", "Gender"))
names(admit) <- sub("Freq.", "Dept_", names(admit), fixed = TRUE)
save_csv(admit, "ucbadmissions")
# Needs install.packages("NHANES")
if (requireNamespace("NHANES", quietly = TRUE))
  save_csv(NHANES::NHANES[c("ID", "Gender", "Age", "AgeDecade", "Race1", "BPSysAve")], "nhanes")
