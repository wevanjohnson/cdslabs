# Rebuilds R/sysdata.rda, small tables used by the functions in R/fetch.R:
#   Rscript data-raw/make_internal.R <BatchQC source folder> <folder holding the sequencing files>
a <- commandArgs(TRUE)
load(file.path(a[1], "data", "merged_IDs.rda"))
m <- merged_IDs[!is.na(merged_IDs$BMI), ]
india_bmi <- data.frame(sample = m$subjectID_curatedTBData, bmi = as.numeric(m$BMI))  # original study IDs are left out
f <- c("hivtb_reads.fq.gz", "hg19_chr1_120-150M.fasta.gz", "hg19_chr1_120-150M.gtf", "hg18_chrX_5M.fa.gz")
p <- file.path(a[2], f)
course_files <- data.frame(name = f, megabytes = round(file.size(p) / 1e6, 1), md5 = unname(tools::md5sum(p)))
save(india_bmi, course_files, file = "R/sysdata.rda", compress = "xz", version = 2)
