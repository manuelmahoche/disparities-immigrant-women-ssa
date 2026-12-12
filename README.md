# Disparities in cervical and breast cancer screening and HIV testing among immigrant African women in seven sub-Saharan African countries

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25131686.svg)](https://doi.org/10.5281/zenodo.25131686)

Analysis code (Stata) for: Houvessou GM, Silveira MF, Waldman EA, Mahoche M. *Disparities in cervical and breast cancer screening and HIV testing among immigrant African women in seven sub-Saharan African countries: a cross-sectional study.*

No DHS microdata and no individual-level derived data are included in this repository.

## Abstract

**Background:** International migration has increased substantially in recent decades, with women comprising approximately 48% of international migrants globally. We assessed whether African immigrant women in seven sub-Saharan African (SSA) countries are less likely to undergo cervical and breast cancer screening and HIV testing compared to non-immigrants, as observed in high-income countries.

**Methods:** We conducted a cross-sectional study using recent (2019–2023) Demographic and Health Surveys (DHS) data from Burkina Faso, Côte d'Ivoire, Gabon, Ghana, Kenya, Mozambique, and Senegal. The studied population was women aged 15 to 49 years. The exposure variable was women's immigration status, and the outcomes were lifetime cervical and breast cancer screening and HIV testing. We used multilevel logistic regression, accounting for survey weights, to estimate unadjusted and adjusted odds ratios.

**Findings:** In Burkina Faso, Ghana, and Senegal, no statistically significant differences were found for any outcome. In Côte d'Ivoire, immigrant women had 80% (AOR: 0.2; 95% CI: 0.1–0.6) and 50% (AOR: 0.5; 95% CI: 0.4–0.6) lower odds of being screened for breast cancer and tested for HIV, respectively. In Kenya, immigrant women had 70% lower odds of being screened for cervical cancer (AOR: 0.3; 95% CI: 0.1–0.9) and 50% lower odds of being tested for HIV (AOR: 0.5; 95% CI: 0.3–0.8). In Gabon, immigrant women had 40% (AOR: 0.6; 95% CI: 0.4–0.8) and 30% (AOR: 0.7; 95% CI: 0.7–0.8) lower odds of being screened for cervical cancer and tested for HIV, respectively. In Mozambique, the odds of breast cancer screening were higher among immigrant women, but the estimate was imprecise and not statistically significant (AOR: 2.0; 95% CI: 0.9–4.7).

**Interpretation:** Immigrant women who resided in Côte d'Ivoire, Gabon and Kenya were less likely to screen for cervical or breast cancer or test for HIV than native-born women. In Mozambique, the higher point estimate for breast cancer screening among immigrant women was not statistically significant and should be interpreted with caution given the very small immigrant sample. Health policymakers should develop targeted strategies to reach immigrant women within preventive screening programs to address these disparities.

**Keywords:** Immigrant; cervical cancer; breast cancer; HIV; sub-Saharan Africa.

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

## How to cite

Code: Houvessou GM, Freitas da Silveira M, Waldman EA, Mahoche M. Code for: Disparities in cervical and breast cancer screening and HIV testing among immigrant African women in seven sub-Saharan African countries: a cross-sectional study. Zenodo; 2026. https://doi.org/10.5281/zenodo.25131686

## Corresponding author

Manuel Mahoche (manuelmahoche@gmail.com), ORCID 0000-0002-9784-6402.

## Licence

MIT License (see `LICENSE`).
