library(cdslabs)
items <- data(package = "cdslabs")$results[, "Item"]
stopifnot(length(items) == 17)
stopifnot(nrow(murders) == 51, sum(is.na(na_example)) == 145)
stopifnot(round(mean(murders$total / murders$population * 1e5), 2) == 2.78)
# samples line up with counts
stopifnot(identical(colnames(tb_microbiome_counts), tb_microbiome_samples$run))
# one complete row per person
stopifnot(nrow(nhanes_diet) == 3709, !anyDuplicated(nhanes_diet$person_id), !anyNA(nhanes_diet))
# files
for (f in c("fertility-two-countries-example.csv", "viral.fasta.gz", "nanostring_annotation.txt",
            "clinic_visits.csv"))
  stopifnot(file.exists(system.file("extdata", f, package = "cdslabs")))
# download functions: listing and errors work without the internet
stopifnot(nrow(get_course_file()) == 4)
stopifnot(inherits(try(get_course_file("nothing"), silent = TRUE), "try-error"))
