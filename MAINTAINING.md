# Maintaining cdslabs

GitHub is always the current version. CRAN gets an occasional numbered release, so courses never wait for it.

## Add or change a dataset
1. Add it to `data-raw/make_data.R`, and run that script.
2. Describe it in `R/data.R`, **with its source**. If it has its own license, add it to `inst/COPYRIGHTS`.
3. For data about people: replace study IDs with neutral labels, and keep only the columns a lesson needs.
4. Run `devtools::document()`, then `devtools::check()`.
5. For the Python package: run `data-raw/make_python_data.R`, update the shapes in `python/tests/test_cdslabs.py`, install it with
   `pip install ./python`, run `pytest python/tests`, and raise the version in `python/pyproject.toml` and `__init__.py`.
6. Add a line to `NEWS.md`, raise the last part of the version in `DESCRIPTION` (0.1.0 to 0.1.1), commit, push, and tag it (`v0.1.1`).

## Release to CRAN
1. Keep the data under 5 MB in total. That is CRAN's general rule.
2. Settle `movielens`: its no-commercial-use terms conflict with an open source license, so remove it from the CRAN release or ask CRAN first.
3. Run `devtools::check(remote = TRUE, manual = TRUE)` and `devtools::check_win_devel()`.
4. Update `cran-comments.md`, then run `devtools::release()`. CRAN emails the maintainer to confirm.

## Large files
- The files for `get_course_file()` are in a GitHub release tagged `files-v1`, not in the package.
- To add or change one: update `course_files` with `data-raw/make_internal.R`, upload the files to a **new** release
  tag (`files-v2`), and change the tag in `R/fetch.R`. Never replace files in an old release, or old versions break.
- TB RNA-seq studies come from ExperimentHub through curatedTBData, so there is nothing to host.

## ExperimentHub
A package lives on CRAN **or** Bioconductor, not both, and ExperimentHub data need a Bioconductor package. The plan is
to keep cdslabs on CRAN and submit the large genomics files later, in curatedTBData or a small companion package.
Only submit data about people when the consent and data sharing terms allow open release.
