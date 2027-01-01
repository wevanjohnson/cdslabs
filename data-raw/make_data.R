# Rebuilds every dataset in data/. Run from the package folder:
#   Rscript data-raw/make_data.R <path to rutgersCourses> <path to the unpacked homework2 folder>
# Needs dslabs (source of several datasets). The TB RNA-seq studies are downloaded by R/fetch.R instead.
# nhanes_diet is built by make_nhanes_diet.R, straight from CDC.
a <- commandArgs(TRUE); courses <- a[1]; hw2 <- a[2]
boot <- file.path(courses, "2026_Summer_BMIHAI_RNAseq_Bootcamp")
keep <- function(...) save(..., file = file.path("data", paste0(as.character(substitute(list(...)))[2], ".rda")),
                           envir = parent.frame(), compress = "xz", version = 2)
# From dslabs (Artistic-2.0)
for (n in c("murders", "na_example", "gapminder", "heights", "us_contagious_diseases", "movielens",
            "mnist_27", "olive", "polls_2008", "tissue_gene_expression")) {
  assign(n, get(n, envir = asNamespace("dslabs")$.__NAMESPACE__.$lazydata))
  save(list = n, file = file.path("data", paste0(n, ".rda")), compress = "xz", version = 2)
}
invisible(file.copy(system.file("extdata", "fertility-two-countries-example.csv", package = "dslabs"), "inst/extdata", overwrite = TRUE))
# TB NanoString
tb_nanostring <- readRDS(file.path(boot, "workshop_4", "TBnanostring.rds")); keep(tb_nanostring)
# TB microbiome
rd <- function(f) read.table(file.path(hw2, f), header = TRUE, sep = "\t", quote = "", comment.char = "", row.names = 1, check.names = FALSE)
tb_microbiome_counts <- as.matrix(rd("TB_microbiome_data.txt"))
m <- rd("TB_microbiome_annotation.txt")
tb_microbiome_samples <- data.frame(run = rownames(m), patient = m$isolate_s, disease = m$Disease, age = m$age_s, sex = m$sex_s, tissue = m$tissue_s)
stopifnot(setequal(colnames(tb_microbiome_counts), tb_microbiome_samples$run))
tb_microbiome_counts <- tb_microbiome_counts[, tb_microbiome_samples$run]
keep(tb_microbiome_counts); keep(tb_microbiome_samples)
# Practice data for machine learning
cereal <- read.csv(file.path(boot, "workshop_3", "cereal.csv")); keep(cereal)
car_prices <- read.csv(file.path(boot, "workshop_3", "Car price prediction.csv")); keep(car_prices)
load(file.path(boot, "lecture_3", "ESL.mixture.rda")); esl_mixture <- ESL.mixture; keep(esl_mixture)
# Viral genomes
con <- gzfile("inst/extdata/viral.fasta.gz", "w"); writeLines(readLines(file.path(hw2, "viral.fasta")), con); close(con)
