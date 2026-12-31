# Datasets too large to install with the package. The two TB studies come from
# Bioconductor's ExperimentHub, through curatedTBData; the sequencing files come
# from the cdslabs page on GitHub. Both are kept after the first download.

hub_study <- function(ids) {
  for (p in c("curatedTBData", "MultiAssayExperiment", "SummarizedExperiment"))
    if (!requireNamespace(p, quietly = TRUE))
      stop("This dataset needs some Bioconductor packages. Install them once with:\n",
           "  install.packages(\"BiocManager\")\n",
           "  BiocManager::install(\"curatedTBData\")", call. = FALSE)
  suppressMessages(curatedTBData::curatedTBData(ids, dry.run = FALSE, curated.only = FALSE))
}

hub_samples <- function(study) as.data.frame(SummarizedExperiment::colData(study))

hub_counts <- function(study, assay) {
  x <- MultiAssayExperiment::experiments(study)[[assay]]
  if (methods::is(x, "SummarizedExperiment")) x <- SummarizedExperiment::assay(x)
  x <- round(as.matrix(x))
  storage.mode(x) <- "integer"
  x
}

#' RNA-seq in tuberculosis and malnutrition, India
#'
#' Downloads gene counts from blood RNA-seq of people in India with active
#' tuberculosis (TB) or latent infection (LTBI). The data join two studies that
#' were sequenced and processed separately, which makes them useful for
#' practicing batch correction. The data come from Bioconductor's ExperimentHub,
#' through the curatedTBData package, and are kept on your computer after the
#' first download.
#'
#' The two studies are combined as in the BatchQC package. One sample with no
#' body mass index (GSM2712712) is left out. Earlier Rutgers course files used
#' a different alignment of these studies, so numbers will differ slightly.
#'
#' @return A list with two items:
#' \describe{
#'   \item{counts}{An integer matrix of genes (rows) by 91 samples (columns)}
#'   \item{samples}{A data frame with one row per column of `counts`, in the same
#'     order: `sample` (GEO accession), `tb_status` (`TB` or `LTBI`), `bmi` (body
#'     mass index), `nutrition` (`mal` if BMI is below 16, otherwise `well`), and
#'     `batch` (the GEO study)}
#' }
#' @source GEO GSE101705 and GSE152218, from Wang X, Johnson WE, Patil P.
#'   curatedTBData, \doi{10.18129/B9.bioc.curatedTBData}. Body mass index for
#'   GSE101705 is from the BatchQC package, \doi{10.18129/B9.bioc.BatchQC}.
#' @references Johnson WE, Odom A, Cintron C, et al. (2021) Comparing
#'   tuberculosis gene signatures in malnourished individuals using the
#'   TBSignatureProfiler. BMC Infectious Diseases 21:106,
#'   \doi{10.1186/s12879-020-05598-z}.
#'
#'   VanValkenburg A, et al. (2022) Malnutrition leads to increased inflammation
#'   and expression of tuberculosis risk signatures in recently exposed household
#'   contacts of pulmonary tuberculosis. Frontiers in Immunology 13:1011166,
#'   \doi{10.3389/fimmu.2022.1011166}.
#'
#'   Wang X, Harper K, Sinha P, Johnson WE, Patil P (2025) Analysis of the
#'   cross-study replicability of tuberculosis gene signatures using 49 curated
#'   human transcriptomic datasets. Tuberculosis 153:102649,
#'   \doi{10.1016/j.tube.2025.102649}.
#'
#'   Manimaran S, Selby HM, Okrah K, et al. (2016) BatchQC: interactive software
#'   for evaluating sample and batch effects in genomic data. Bioinformatics
#'   32(24):3836-3838, \doi{10.1093/bioinformatics/btw538}.
#' @examples
#' \dontrun{
#' india <- get_india_tb()
#' dim(india$counts)
#' table(india$samples$tb_status, india$samples$batch)
#' }
#' @export
get_india_tb <- function() {
  s <- hub_study(c("GSE152218", "GSE101705"))
  a <- hub_counts(s$GSE152218, "object_raw")
  b <- hub_counts(s$GSE101705, "assay_reprocess_hg38")
  b <- b[, colnames(b) %in% india_bmi$sample]
  genes <- sort(intersect(rownames(a), rownames(b)))
  counts <- cbind(a[genes, ], b[genes, ])
  ma <- hub_samples(s$GSE152218)[colnames(a), ]
  mb <- hub_samples(s$GSE101705)[colnames(b), ]
  bmi <- c(as.numeric(ma$BMI), india_bmi$bmi[match(colnames(b), india_bmi$sample)])
  samples <- data.frame(
    sample = colnames(counts),
    tb_status = factor(ifelse(c(ma$TBStatus, mb$TBStatus) == "PTB", "TB", "LTBI")),
    bmi = bmi,
    nutrition = factor(ifelse(bmi < 16, "mal", "well")),
    batch = factor(rep(c("GSE152218", "GSE101705"), c(ncol(a), ncol(b)))))
  list(counts = counts, samples = samples)
}

#' RNA-seq in HIV and tuberculosis
#'
#' Downloads gene counts from blood RNA-seq of 33 people in Uganda with HIV, with
#' or without tuberculosis. The data come from Bioconductor's ExperimentHub,
#' through the curatedTBData package, and are kept on your computer after the
#' first download.
#'
#' @return A list with two items:
#' \describe{
#'   \item{counts}{An integer matrix with 25,369 genes (rows) and 33 samples (columns)}
#'   \item{samples}{A data frame with one row per column of `counts`, in the same
#'     order: `sample` (GEO accession) and `disease_status` (`HIV`, `TB-HIV`, or
#'     `TB-HIV-ART`, on antiretroviral treatment)}
#' }
#' @source GEO GSE107104, from Wang X, Johnson WE, Patil P. curatedTBData,
#'   \doi{10.18129/B9.bioc.curatedTBData}.
#' @references Verma S, et al. (2018) Tuberculosis in advanced HIV infection is
#'   associated with increased expression of IFN-gamma and its downstream targets.
#'   BMC Infectious Diseases 18:220, \doi{10.1186/s12879-018-3127-4}.
#'
#'   Wang X, Harper K, Sinha P, Johnson WE, Patil P (2025) Analysis of the
#'   cross-study replicability of tuberculosis gene signatures using 49 curated
#'   human transcriptomic datasets. Tuberculosis 153:102649,
#'   \doi{10.1016/j.tube.2025.102649}.
#' @examples
#' \dontrun{
#' hivtb <- get_hivtb()
#' dim(hivtb$counts)
#' table(hivtb$samples$disease_status)
#' }
#' @export
get_hivtb <- function() {
  s <- hub_study("GSE107104")$GSE107104
  counts <- hub_counts(s, "assay_reprocess_hg19")
  m <- hub_samples(s)[colnames(counts), ]
  status <- ifelse(m$TBStatus != "PTB", "HIV", ifelse(m$Treatment == "ART", "TB-HIV-ART", "TB-HIV"))
  list(counts = counts, samples = data.frame(sample = colnames(counts), disease_status = factor(status)))
}

#' Sequencing files for alignment practice
#'
#' Downloads a file the first time you ask for it, keeps it on your computer, and
#' returns its location, ready to give to a program such as Rsubread.
#'
#' @param name Name of the file. Leave it out to list the files.
#' @return The path to the file, or, with no `name`, a data frame of the files:
#' \describe{
#'   \item{hivtb_reads.fq.gz}{About 500,000 RNA-seq reads from one sample of GEO GSE107104 (see [get_hivtb()])}
#'   \item{hg19_chr1_120-150M.fasta.gz}{Human chromosome 1, positions 120 to 150 million, hg19}
#'   \item{hg19_chr1_120-150M.gtf}{Genes in that region}
#'   \item{hg18_chrX_5M.fa.gz}{The last 5 million bases of human chromosome X, hg18}
#' }
#' @source Reads: NCBI SRA study SRP125233, Verma S, et al. (2018)
#'   \doi{10.1186/s12879-018-3127-4}. Genome sequence and genes: UCSC Genome
#'   Browser, <https://genome.ucsc.edu/>.
#' @examples
#' get_course_file()
#' \dontrun{
#' reads <- get_course_file("hivtb_reads.fq.gz")
#' }
#' @export
get_course_file <- function(name) {
  if (missing(name)) return(course_files[, c("name", "megabytes")])
  i <- match(name, course_files$name)
  if (length(i) != 1 || is.na(i))
    stop("Unknown file. Run get_course_file() to list them.", call. = FALSE)
  dir <- tools::R_user_dir("cdslabs", "cache")
  path <- file.path(dir, name)
  good <- function(f) file.exists(f) && identical(unname(tools::md5sum(f)), course_files$md5[i])
  if (good(path)) return(path)
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  new <- tempfile(tmpdir = dir)
  on.exit(unlink(new))
  old <- options(timeout = max(600, getOption("timeout")))
  on.exit(options(old), add = TRUE)
  base <- getOption("cdslabs.files", "https://github.com/wevanjohnson/cdslabs/releases/download/files-v1")
  ok <- tryCatch(utils::download.file(paste0(base, "/", name), new, mode = "wb", quiet = TRUE) == 0,
                 error = function(e) FALSE, warning = function(w) FALSE)
  if (!ok || !good(new))
    stop("Could not download ", name, ". Check your internet connection and try again.", call. = FALSE)
  file.rename(new, path)
  path
}
