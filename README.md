# Disparities in cervical and breast cancer screening and HIV testing among immigrant African women in seven sub-Saharan African countries

Analysis code (Stata) for: Houvessou GM, Silveira MF, Waldman EA, Mahoche M. *Disparities in cervical and breast cancer screening and HIV testing among immigrant African women in seven sub-Saharan African countries: a cross-sectional study.*

No DHS microdata and no individual-level derived data are included in this repository.

## Study

Cross-sectional analysis of the most recent Demographic and Health Surveys (2019–2023) of seven countries. Women aged 15–49 years. Exposure: immigration status. Outcomes: lifetime cervical cancer screening (women 30–49), breast cancer screening (women 40–49) and HIV testing (women 15–49). Unadjusted and adjusted odds ratios were estimated with multilevel logistic regression (women nested in clusters nested in regions), with survey weights rescaled within each country, and country-specific odds ratios were obtained from immigration status by country interactions.

| Country | DHS code (`v000`) |
|---|---|
| Burkina Faso | BF8 |
| Côte d'Ivoire | CI8 |
| Gabon | GA7 |
| Ghana | GH8 |
| Kenya | KE8 |
| Mozambique | MZ8 |
| Senegal | SN8 |

Gabon did not collect breast cancer screening; its cervical cancer screening variable is `s1326` and the immigration variable is derived from `s123`. Gabon's survey included women up to 64 years; only women aged 15–49 were kept.

## Contents

| File | Description |
|---|---|
| `stata/Stata_code.do` | Variable construction, pooling, descriptive tables (Tables 1–2, S1–S2), weighted prevalences (Figure 1) and multilevel models (Tables 3–5) |
| `LICENSE` | MIT License |
| `CITATION.cff`, `.zenodo.json` | Citation metadata |

## Data

The DHS Program does not allow redistribution of its microdata. Register at https://dhsprogram.com/data/ and request the Standard DHS individual recode (IR) files of the seven surveys listed above.

## How the code was run

`stata/Stata_code.do` is the code used for the analysis reported in the article, kept as it was written. It is organised by step and was run in parts, not end to end in a single session:

1. Variable construction. Each country's IR file was opened separately and the blocks marked for that country were run (outcomes, exposure, covariates and religion recode). The two `keep` statements list the variables retained (the second one is for Gabon).
2. Pooling. The seven country files were appended (the original used the `db append` dialog; `append using` gives the same result).
3. Descriptive tables. Tables 1, S1 and S2 are run on the pooled data.
4. Weighted prevalences and models. For each outcome, the pooled data were reloaded, restricted to women with a valid answer and in the eligible age group, and the weights were rescaled (`sweight_s1`, `weights`). The model for that outcome (Table 3 breast, Table 4 cervical, Table 5 HIV) was fitted on that dataset. The `keep` statements in this section therefore must not be run one after the other in the same session.

The `bootstrap` line after Table 5 is fitted without survey weights or covariates.

## Software

Stata, with the user-written `egenmore` package for `egen nvals()` (`ssc install egenmore`).

## Notes for reuse

The variable `marital_status1` is referred to as `marital_status`, and the region variable `regions` as `region` in the random-effects part of the models; both work through Stata's variable-name abbreviation. Region names are decoded from `v024` within each country before pooling.

## Corresponding author

Manuel Mahoche (manuelmahoche@gmail.com), ORCID 0000-0002-9784-6402.

## Licence

MIT License (see `LICENSE`).
