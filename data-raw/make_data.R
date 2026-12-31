# Rebuilds every dataset in data/. Run from the package folder:
#   Rscript data-raw/make_data.R <path to rutgersCourses> <path to the unpacked homework2 folder>
# Needs dslabs (source of several datasets) and SummarizedExperiment (to read the India data).
a <- commandArgs(TRUE); courses <- a[1]; hw2 <- a[2]
boot <- file.path(courses, "2026_Summer_BMIHAI_RNAseq_Bootcamp")
bmda <- file.path(courses, "2026_Spring_BMDA", "lectures", "week6", "example_data")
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
# HIV and TB RNA-seq
x <- read.table(file.path(bmda, "features_combined.txt"), header = TRUE, sep = "\t", row.names = 1, check.names = FALSE)
m <- read.table(file.path(bmda, "hivtb_SRR_metadata.txt"), header = TRUE, sep = "\t")
stopifnot(setequal(colnames(x), m$SampleID))
hivtb_counts <- as.matrix(x[, m$SampleID]); storage.mode(hivtb_counts) <- "integer"
hivtb_samples <- data.frame(sample = m$SampleID, run = m$sample_name, disease_status = factor(m$disease_status))
keep(hivtb_counts); keep(hivtb_samples)
# India TB and malnutrition RNA-seq: original sample IDs are replaced
s <- readRDS(file.path(boot, "workshop_5", "indata.rds"))
cd <- as.data.frame(SummarizedExperiment::colData(s)); id <- sprintf("Sample_%02d", seq_len(ncol(s)))
india_tb_counts <- as.matrix(SummarizedExperiment::assay(s, "counts"))
stopifnot(all(india_tb_counts == round(india_tb_counts))); storage.mode(india_tb_counts) <- "integer"; colnames(india_tb_counts) <- id
india_tb_samples <- data.frame(sample = id, tb_status = cd$Tb_status, bmi = cd$BMI, nutrition = cd$bmi_cat2, batch = cd$batch)
keep(india_tb_counts); keep(india_tb_samples)
# Practice data for machine learning
cereal <- read.csv(file.path(boot, "workshop_3", "cereal.csv")); keep(cereal)
car_prices <- read.csv(file.path(boot, "workshop_3", "Car price prediction.csv")); keep(car_prices)
load(file.path(boot, "lecture_3", "ESL.mixture.rda")); esl_mixture <- ESL.mixture; keep(esl_mixture)
# Viral genomes
con <- gzfile("inst/extdata/viral.fasta.gz", "w"); writeLines(readLines(file.path(hw2, "viral.fasta")), con); close(con)
