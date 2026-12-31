#' cdslabs: datasets for data science courses
#'
#' Teaching datasets from the Rutgers Center for Data Science. Type
#' `data(package = "cdslabs")` to list them, and `?murders` (for example) to
#' read about one, including where it came from.
#'
#' @keywords internal
"_PACKAGE"

#' US gun murders by state, 2010
#'
#' Gun murders and population for the 50 states and Washington, DC.
#'
#' @format A data frame with 51 rows and 5 columns:
#' \describe{
#'   \item{state}{State name}
#'   \item{abb}{State abbreviation}
#'   \item{region}{US region}
#'   \item{population}{Population in 2010}
#'   \item{total}{Number of gun murders in 2010}
#' }
#' @source FBI reports, compiled by Wikipedia, as distributed in: Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' head(murders)
#' murders$total / murders$population * 100000
"murders"

#' Counts with missing values
#'
#' Randomly generated counts, some of them missing, for practice with `NA`.
#'
#' @format An integer vector of length 1,000.
#' @source Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' sum(is.na(na_example))
"na_example"

#' Health and income for 184 countries, 1960 to 2016
#'
#' Yearly health and income measures by country.
#'
#' @format A data frame with 10,545 rows and 9 columns:
#' \describe{
#'   \item{country}{Country}
#'   \item{year}{Year}
#'   \item{infant_mortality}{Infant deaths per 1,000}
#'   \item{life_expectancy}{Life expectancy in years}
#'   \item{fertility}{Average number of children per woman}
#'   \item{population}{Population}
#'   \item{gdp}{Gross domestic product, from the World Bank}
#'   \item{continent}{Continent}
#'   \item{region}{Region}
#' }
#' @source Gapminder, <https://www.gapminder.org/>, as distributed in: Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' head(gapminder)
"gapminder"

#' Self-reported heights
#'
#' Heights reported by students, in inches.
#'
#' @format A data frame with 1,050 rows and 2 columns:
#' \describe{
#'   \item{sex}{Self-reported sex}
#'   \item{height}{Height in inches}
#' }
#' @source Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' head(heights)
"heights"

#' Contagious diseases by US state
#'
#' Yearly case counts for hepatitis A, measles, mumps, pertussis, polio, rubella, and smallpox.
#'
#' @format A data frame with 16,065 rows and 6 columns:
#' \describe{
#'   \item{disease}{Disease}
#'   \item{state}{State}
#'   \item{year}{Year}
#'   \item{weeks_reporting}{Weeks with a report that year}
#'   \item{count}{Reported cases}
#'   \item{population}{State population, estimated between census years}
#' }
#' @source Project Tycho. van Panhuis WG et al. (2013) Contagious diseases in the United States from 1888 to the present. NEJM 369(22):2152-2158. As distributed in: Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' head(us_contagious_diseases)
"us_contagious_diseases"

#' Movie ratings
#'
#' Ratings of movies by users of MovieLens, for clustering and recommendation examples.
#'
#' @format A data frame with 100,004 rows and 7 columns:
#' \describe{
#'   \item{movieId}{Movie identifier}
#'   \item{title}{Title}
#'   \item{year}{Release year}
#'   \item{genres}{Genres}
#'   \item{userId}{User identifier}
#'   \item{rating}{Rating, 0.5 to 5}
#'   \item{timestamp}{Time of the rating, in seconds since 1970}
#' }
#' @source GroupLens. Harper FM, Konstan JA (2015) The MovieLens Datasets: History and Context. ACM TiiS 5(4):19. See <https://grouplens.org/datasets/movielens/> for terms of use. As distributed in: Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' head(movielens)
"movielens"

#' Handwritten 2s and 7s
#'
#' Two features taken from images of handwritten digits, for classification examples.
#'
#' @format A list with `train` (800 rows) and `test` (200 rows) data frames, each with `y`, `x_1`, and `x_2`; the original row numbers `index_train` and `index_test`; and `true_p`, the probability of a 7 on a grid.
#' @source LeCun Y, Cortes C, Burges CJC. The MNIST database. As distributed in: Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' table(mnist_27$train$y)
"mnist_27"

#' Fatty acids in Italian olive oils
#'
#' Percent composition of eight fatty acids in 572 olive oils.
#'
#' @format A data frame with 572 rows and 10 columns:
#' \describe{
#'   \item{region}{Region of Italy}
#'   \item{area}{Area within the region}
#'   \item{palmitic, palmitoleic, stearic, oleic, linoleic, linolenic, arachidic, eicosenoic}{Percent of each fatty acid}
#' }
#' @source Forina M et al. (1983) Classification of olive oils from their fatty acid composition. As distributed in: Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' head(olive)
"olive"

#' Polls for the 2008 US presidential election
#'
#' Average margin by day, for smoothing examples.
#'
#' @format A data frame with 131 rows and 2 columns:
#' \describe{
#'   \item{day}{Days until the election (negative)}
#'   \item{margin}{Obama minus McCain, as a proportion}
#' }
#' @source Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' head(polls_2008)
"polls_2008"

#' Gene expression in seven tissues
#'
#' Expression of 500 genes in 189 samples.
#'
#' @format A list with `x`, a matrix of samples by genes, and `y`, the tissue of each sample.
#' @source Irizarry RA, Gill A. dslabs: Data Science Labs. R package, Artistic-2.0. <https://CRAN.R-project.org/package=dslabs>
#' @examples
#' table(tissue_gene_expression$y)
"tissue_gene_expression"

#' Tuberculosis gene expression from NanoString
#'
#' Blood expression of TB-related genes in people with active tuberculosis or latent infection. Values are normalized and scaled.
#'
#' @format A data frame with 179 rows (people) and 108 columns: `TB_Status`, which is `TB` (active) or `LTBI` (latent infection), and then one column for each of 107 genes.
#' @source Kaipilyawar V, Zhao Y, Wang X, et al. (2022) Development and validation of a parsimonious tuberculosis gene signature using the digital NanoString nCounter platform. Clinical Infectious Diseases 75(6):1022-1030. \doi{10.1093/cid/ciac010}
#' @examples
#' table(tb_nanostring$TB_Status)
#' boxplot(ANKRD22 ~ TB_Status, data = tb_nanostring)
"tb_nanostring"

#' Airway microbiome in tuberculosis: counts
#'
#' Counts of bacterial 16S sequences in airway samples from people with TB and healthy controls. Sample details are in [tb_microbiome_samples].
#'
#' @format An integer matrix with 247 rows (microbes) and 30 columns (samples).
#' @source NCBI BioProject PRJNA242354 (SRA study SRP040549), Human microbiota tuberculosis Targeted Locus, submitted by CorpoGen.
#' @examples
#' dim(tb_microbiome_counts)
"tb_microbiome_counts"

#' Airway microbiome in tuberculosis: samples
#'
#' One row per column of [tb_microbiome_counts], in the same order.
#'
#' @format A data frame with 30 rows and 6 columns:
#' \describe{
#'   \item{run}{SRA run}
#'   \item{patient}{Study label for the person}
#'   \item{disease}{`TB` or `Control`}
#'   \item{age}{Age in years}
#'   \item{sex}{Sex}
#'   \item{tissue}{Where the sample was taken}
#' }
#' @source NCBI BioProject PRJNA242354 (SRA study SRP040549).
#' @examples
#' table(tb_microbiome_samples$disease, tb_microbiome_samples$tissue)
"tb_microbiome_samples"

#' RNA-seq in HIV and tuberculosis: counts
#'
#' Gene counts from blood RNA-seq of people with HIV, with or without tuberculosis. Reads from SRA were aligned and counted for these courses. Sample details are in [hivtb_samples].
#'
#' @format An integer matrix with 25,369 rows (genes) and 33 columns (samples).
#' @source Verma S, et al. (2018) Tuberculosis in advanced HIV infection is associated with increased expression of IFN-gamma and its downstream targets. BMC Infectious Diseases 18:220, \doi{10.1186/s12879-018-3127-4}. Data: GEO GSE107104 (BioProject PRJNA418996, SRA study SRP125233).
#' @examples
#' dim(hivtb_counts)
"hivtb_counts"

#' RNA-seq in HIV and tuberculosis: samples
#'
#' One row per column of [hivtb_counts], in the same order.
#'
#' @format A data frame with 33 rows and 3 columns:
#' \describe{
#'   \item{sample}{Sample label}
#'   \item{run}{SRA run}
#'   \item{disease_status}{`HIV`, `TB-HIV`, or `TB-HIV-ART` (on antiretroviral treatment)}
#' }
#' @source See [hivtb_counts].
#' @examples
#' table(hivtb_samples$disease_status)
"hivtb_samples"

#' RNA-seq in tuberculosis and malnutrition, India: counts
#'
#' Gene counts from blood RNA-seq, before batch correction. The samples were processed in two batches, which makes this useful for practicing batch correction. Sample details are in [india_tb_samples].
#'
#' @format An integer matrix with 19,351 rows (genes) and 89 columns (samples).
#' @source W. Evan Johnson, Padmini Salgame, and collaborators. Related papers: VanValkenburg A, et al. (2022) Malnutrition leads to increased inflammation and expression of tuberculosis risk signatures in recently exposed household contacts of pulmonary tuberculosis. Frontiers in Immunology 13:1011166, \doi{10.3389/fimmu.2022.1011166}; and Johnson WE, Odom A, Cintron C, et al. (2021) Comparing tuberculosis gene signatures in malnourished individuals using the TBSignatureProfiler. BMC Infectious Diseases 21:106, \doi{10.1186/s12879-020-05598-z}. A further paper on treatment failure is in preparation. Original sample identifiers were replaced for this package.
#' @examples
#' dim(india_tb_counts)
"india_tb_counts"

#' RNA-seq in tuberculosis and malnutrition, India: samples
#'
#' One row per column of [india_tb_counts], in the same order.
#'
#' @format A data frame with 89 rows and 5 columns:
#' \describe{
#'   \item{sample}{Sample label, made for this package}
#'   \item{tb_status}{`TB` or `LTBI`}
#'   \item{bmi}{Body mass index}
#'   \item{nutrition}{`mal` (malnourished) or `well`}
#'   \item{batch}{Processing batch}
#' }
#' @source See [india_tb_counts].
#' @examples
#' table(india_tb_samples$tb_status, india_tb_samples$nutrition)
"india_tb_samples"

#' Breakfast cereals
#'
#' Nutrition and ratings for 77 cereals, for regression examples. The value -1 means missing.
#'
#' @format A data frame with 77 rows and 16 columns:
#' \describe{
#'   \item{name}{Cereal}
#'   \item{mfr}{Manufacturer (first letter)}
#'   \item{type}{Cold (C) or hot (H)}
#'   \item{calories, protein, fat, sodium, fiber, carbo, sugars, potass, vitamins}{Nutrition per serving}
#'   \item{shelf}{Store shelf, 1 to 3 from the floor}
#'   \item{weight, cups}{Serving size}
#'   \item{rating}{Rating}
#' }
#' @source 1993 Statistical Graphics Exposition, StatLib, Carnegie Mellon University.
#' @examples
#' head(cereal)
"cereal"

#' Used car prices in India
#'
#' Asking prices for used cars, for regression examples.
#'
#' @format A data frame with 4,340 rows and 8 columns:
#' \describe{
#'   \item{name}{Make and model}
#'   \item{year}{Year bought}
#'   \item{selling_price}{Price in rupees}
#'   \item{km_driven}{Kilometers driven}
#'   \item{fuel}{Fuel}
#'   \item{seller_type}{Type of seller}
#'   \item{transmission}{Manual or automatic}
#'   \item{owner}{Number of previous owners}
#' }
#' @source CarDekho listings, shared on Kaggle as Vehicle dataset.
#' @examples
#' head(car_prices)
"car_prices"

#' Simulated two-class mixture
#'
#' The simulated example used throughout The Elements of Statistical Learning, with its true decision boundary.
#'
#' @format A list with the 200 training points `x` and `y`; the grid `xnew` with `prob` and `marginal`; grid axes `px1` and `px2`; and the 20 cluster `means`.
#' @source Hastie T, Tibshirani R, Friedman J (2009) The Elements of Statistical Learning, 2nd edition. Springer. <https://hastie.su.domains/ElemStatLearn/>
#' @examples
#' plot(esl_mixture$x, col = esl_mixture$y + 2)
"esl_mixture"
