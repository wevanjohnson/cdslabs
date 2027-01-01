import gzip

import pandas as pd
import pytest

import cdslabs

SHAPES = {
    "car_prices": (4340, 8),
    "cereal": (77, 16),
    "gapminder": (10545, 9),
    "heights": (1050, 2),
    "movielens": (100004, 7),
    "murders": (51, 5),
    "nhanes_diet": (3709, 28),
    "olive": (572, 10),
    "polls_2008": (131, 2),
    "tb_microbiome_counts": (247, 30),
    "tb_microbiome_samples": (30, 6),
    "tb_nanostring": (179, 108),
    "tissue_gene_expression": (189, 501),
    "us_contagious_diseases": (16065, 6),
}

# Datasets that come with R (or its NHANES package), so only Python needs a copy
FROM_R = {
    "airquality": (153, 6),
    "bod": (6, 2),
    "chickweight": (578, 4),
    "co2": (39, 13),
    "dnase": (176, 3),
    "eustockmarkets": (1860, 4),
    "formaldehyde": (6, 2),
    "nhanes": (10000, 6),
    "orange": (35, 3),
    "toothgrowth": (60, 3),
    "ucbadmissions": (4, 8),
}


@pytest.mark.parametrize("name, shape", (SHAPES | FROM_R).items())
def test_shape_matches_r(name, shape):
    assert cdslabs.load(name).shape == shape


def test_all_datasets_are_tested():
    assert set(cdslabs.datasets()) == set(SHAPES) | set(FROM_R) | {"na_example", "mnist_27", "esl_mixture"}


def test_na_example():
    x = cdslabs.load("na_example")
    assert isinstance(x, pd.Series)
    assert len(x) == 1000 and x.isna().sum() == 145


def test_datasets_with_two_tables():
    digits = cdslabs.load("mnist_27")
    assert digits["train"].shape == (800, 3) and digits["test"].shape == (200, 3)
    mixture = cdslabs.load("esl_mixture")
    assert mixture["train"].shape == (200, 3) and mixture["grid"].shape == (6831, 3)


def test_nhanes_diet_has_one_complete_row_per_person():
    x = cdslabs.load("nhanes_diet")
    assert x["person_id"].is_unique and x.notna().all().all()
    assert x["diabetes"].value_counts().to_dict() == {"no": 2999, "yes": 710}


def test_files():
    with gzip.open(cdslabs.file_path("viral.fasta.gz"), "rt") as f:
        assert sum(line.startswith(">") for line in f) == 83


def test_annotation_file():
    x = pd.read_csv(cdslabs.file_path("nanostring_annotation.txt"), sep="\t")
    assert len(x) == 287 and list(x["TB_status"].unique()) == ["TB", "LTBI"]


def test_clinic_file():
    x = pd.read_csv(cdslabs.file_path("clinic_visits.csv"), dtype={"id": str})
    assert x.shape == (5, 5) and x["id"].iloc[0] == "001"


def test_unknown_names_list_the_choices():
    with pytest.raises(ValueError, match="murders"):
        cdslabs.load("murder")
    with pytest.raises(ValueError, match="viral"):
        cdslabs.file_path("virus")
