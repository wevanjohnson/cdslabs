# Builds data/nhanes_diet.rda: one row per adult from NHANES 2017-2018 (CDC, public domain).
# Run from the package folder, then run make_python_data.R for the Python copy:
#   Rscript data-raw/make_nhanes_diet.R
dir <- tempfile(); dir.create(dir)
get <- function(name, cols) {
  f <- file.path(dir, paste0(name, "_J.xpt"))
  download.file(paste0("https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/", name, "_J.xpt"), f, mode = "wb", quiet = TRUE)
  d <- foreign::read.xport(f)[c("SEQN", cols)]
  stopifnot(!anyDuplicated(d$SEQN))
  if (!is.null(names(cols))) names(d) <- c("SEQN", names(cols))
  d
}
bp_columns <- c(paste0("BPXSY", 1:3), paste0("BPXDI", 1:3))
parts <- list(
  get("DEMO", c(age = "RIDAGEYR", sex = "RIAGENDR", race_ethnicity = "RIDRETH3", education = "DMDEDUC2",
                income_poverty_ratio = "INDFMPIR", pregnant = "RIDEXPRG")),
  get("DR1TOT", c(reliable = "DR1DRSTZ", energy_kcal = "DR1TKCAL", protein_g = "DR1TPROT", carbohydrate_g = "DR1TCARB",
                  sugar_g = "DR1TSUGR", fiber_g = "DR1TFIBE", fat_g = "DR1TTFAT", saturated_fat_g = "DR1TSFAT",
                  cholesterol_mg = "DR1TCHOL", sodium_mg = "DR1TSODI", potassium_mg = "DR1TPOTA", calcium_mg = "DR1TCALC",
                  iron_mg = "DR1TIRON", vitamin_c_mg = "DR1TVC", caffeine_mg = "DR1TCAFF", alcohol_g = "DR1TALCO")),
  get("BMX", c(bmi = "BMXBMI", waist_cm = "BMXWAIST")),
  get("BPX", setNames(bp_columns, bp_columns)),
  get("GHB", c(hba1c = "LBXGH")),
  get("TCHOL", c(total_cholesterol = "LBXTC")),
  get("DIQ", c(told = "DIQ010")))
d <- Reduce(function(x, y) merge(x, y, by = "SEQN", all.x = TRUE), parts)
d[] <- lapply(d, function(x) replace(x, !is.na(x) & abs(x) < 1e-70, 0))  # how SAS files can store zero
dia <- d[paste0("BPXDI", 1:3)]; dia[dia == 0] <- NA  # zero means no reading
d$systolic_bp <- rowMeans(d[paste0("BPXSY", 1:3)], na.rm = TRUE)
d$diastolic_bp <- rowMeans(dia, na.rm = TRUE)
d$diabetes <- ifelse(d$told %in% 1 | (!is.na(d$hba1c) & d$hba1c >= 6.5), "yes",
                     ifelse(d$told %in% 2:3 & !is.na(d$hba1c), "no", NA))
d <- d[d$age >= 20 & !d$pregnant %in% 1 & d$reliable %in% 1, ]  # adults, not pregnant, with a reliable diet interview
label <- function(x, codes, labels) factor(x, levels = codes, labels = labels)
nhanes_diet <- data.frame(
  person_id = as.integer(d$SEQN), age = as.integer(d$age), sex = label(d$sex, 1:2, c("male", "female")),
  race_ethnicity = label(d$race_ethnicity, c(1:4, 6, 7), c("Mexican American", "Other Hispanic", "Non-Hispanic White",
                         "Non-Hispanic Black", "Non-Hispanic Asian", "Other or multiracial")),
  education = label(d$education, 1:5, c("less than 9th grade", "9th to 11th grade", "high school", "some college", "college graduate")),
  round(d[c("income_poverty_ratio", names(parts[[2]])[-(1:2)], "bmi", "waist_cm", "systolic_bp", "diastolic_bp",
            "hba1c", "total_cholesterol")], 2),
  diabetes = factor(d$diabetes))
nhanes_diet <- nhanes_diet[complete.cases(nhanes_diet), ]  # also drops NaN averages
nhanes_diet <- nhanes_diet[order(nhanes_diet$person_id), ]
rownames(nhanes_diet) <- NULL
save(nhanes_diet, file = "data/nhanes_diet.rda", compress = "xz", version = 2)
