library(cdslabs)
items <- data(package = "cdslabs")$results[, "Item"]
stopifnot(length(items) == 20)
stopifnot(nrow(murders) == 51, sum(is.na(na_example)) == 145)
stopifnot(round(mean(murders$total / murders$population * 1e5), 2) == 2.78)
# samples line up with counts
stopifnot(identical(colnames(tb_microbiome_counts), tb_microbiome_samples$run))
stopifnot(identical(colnames(hivtb_counts), hivtb_samples$sample))
stopifnot(identical(colnames(india_tb_counts), india_tb_samples$sample))
# files
for (f in c("fertility-two-countries-example.csv", "viral.fasta.gz"))
  stopifnot(file.exists(system.file("extdata", f, package = "cdslabs")))
