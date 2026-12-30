# HOMIGO Analytics 360
### Pune Real Estate Intelligence | End-to-end data analytics portfolio

![Python](https://img.shields.io/badge/Python-3.11%2B-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-SQLite%20%7C%20MySQL-4479A1?logo=mysql&logoColor=white)
![Jupyter](https://img.shields.io/badge/Notebooks-7-F37626?logo=jupyter&logoColor=white)
![BI](https://img.shields.io/badge/BI-HTML%20%2B%20DAX-F2C811)
![ML](https://img.shields.io/badge/ML-NumPy%20%2B%20SciPy-0D9488)

**Mayur Khushal Suryawanshi** · HOMIGO real estate analytics portfolio

HOMIGO Analytics 360 explores Pune asking prices, rents, locality-level market patterns and registered real estate project timelines. It connects independent source snapshots to business questions through reproducible Python analysis, SQL, visual reporting and predictive modeling. It is a portfolio study, not a live property marketplace or valuation service.

## Project at a glance

| Scope | Included work |
|---|---|
| Data | 36,621 cleaned observations across six fact tables; not 36,621 unique properties |
| SQL | 100 numbered analytical queries, MySQL schema, views and procedures |
| EDA | Six analysis notebooks plus one predictive analytics notebook |
| BI | Eight-page interactive HTML dashboard supplied privately; 45 DAX measures and Power Query implementation guide |
| ML | Sale and rent regression, locality segmentation, outlier detection, extension classification |
| Business | 30 business questions, documented findings and recommendations |

## Dashboard preview

![Static executive dashboard preview](docs/assets/executive-preview.png)

[View supply and model performance preview](docs/assets/supply-model-preview.png) · [Open the portfolio landing page](docs/index.html) · [Dashboard & screenshot instructions](docs/DASHBOARD.md)

The preview is a newly generated static dashboard export from the supplied summary values, not a screenshot of the original HTML or a native Power BI report. The full HTML dashboard is in the private download; it loads Chart.js and Tailwind from external CDNs. There is no .pbix file.

## Selected findings (reported source snapshot results)

| Indicator | Result |
|---|---:|
| Sale asking median (sale_2026) | ₹1.30 crore |
| Sale asking median (sale_2025) | ₹99 lakh |
| Monthly asking rent median (rent_2025) | ₹23,000 |
| Furnished vs. unfurnished median rent difference (unadjusted) | +84.3% |
| Pune district MahaRERA registrations | 14,682 |
| Reported proposed completion extensions | 6,959 (47.4% of all registrations) |

The furnishing comparison is descriptive, not a causal estimate; differences in locality, area and configuration may confound it. Completion extensions are revisions to proposed dates, not necessarily actual delays. Listing dates are unavailable, so the different source snapshots cannot establish a historical price trend. Asking prices are not closing prices.

## Data and analytical workflow

```text
Independent source snapshots
    → profile and standardize → six fact tables + two dimensions + source manifest
    → SQL analysis → EDA and statistical tests
    → predictive modeling → dashboard and business recommendations
```

| Source grain | Clean rows |
|---|---:|
| Sale listings (sale_2026) | 927 |
| Sale benchmark (sale_2025) | 2,400 |
| Rental listings (rent_2025) | 1,779 |
| Rental benchmark (rent_2021) | 16,042 |
| MahaRERA projects (Pune district) | 14,682 |
| GeoNames postal places | 791 |
| **Total** | **36,621** |

[Source manifest](docs/source_manifest.csv) · [Data dictionary](01_data_understanding/data_dictionary.md) · [Business questions](01_data_understanding/30_business_questions.md) · [Data quality report](02_data_cleaning/data_quality_report.md)

## Predictive results

Reported held-out test scores from the original model evaluation report; these were not rerun during packaging.

| Task | Model | Metric |
|---|---|---:|
| Sale asking price | Random Forest | R² 0.8632 |
| Sale asking price | Gradient Boosting | R² 0.8608 |
| Monthly asking rent | Random Forest | R² 0.7324 |
| Proposed completion extension | Random Forest | ROC-AUC 0.8137 |

The implementation uses custom NumPy trees and SciPy optimization rather than scikit-learn estimators. The original split is random 80/20; locality target encoding uses training-group medians, not truly out-of-fold training encodings. Results are preliminary, not evidence of temporal or external-market generalization. See [model evaluation](06_predictive_analytics/model_evaluation_report.md) and [methodology notes](docs/METHODOLOGY.md).

## Repository map

| Folder | Purpose |
|---|---|
| [01_data_understanding](01_data_understanding/) | Profiling, dictionary, business questions |
| [02_data_cleaning](02_data_cleaning/) | Python cleaning pipeline and transformation rules |
| [03_sql_database](03_sql_database/) | SQL schema, analytical queries and reusable views |
| [04_eda_notebooks](04_eda_notebooks/) | Six standalone analysis notebooks |
| [05_power_bi](05_power_bi/) | DAX, Power Query and report build guide |
| [06_predictive_analytics](06_predictive_analytics/) | Model code, notebook and evaluation report |
| [07_business_reporting_and_portfolio](07_business_reporting_and_portfolio/) | Public business summary; full original reports local only |
| [docs](docs/) | Setup, data-use review, static Pages portfolio |
| private_reference/ | Original complete ZIP; local only, ignored by Git |

## Run locally

```powershell
py -3.11 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m jupyterlab
```

The downloadable private package contains the cleaned CSVs and SQLite database; public clones do not. The seven original raw source files are not in the input archive. See [SETUP](docs/SETUP.md) for data acquisition, notebook startup, database commands and optional screenshot capture.

## Responsible data use

The source manifest lists uploader-declared licenses, but the upstream listing rights have not been independently established. Record-level data, database, full HTML dashboard and outputs that may expose records are ignored by Git by default. No blanket repository license is asserted. Review [DATA_USE](docs/DATA_USE.md) before public release and [PUBLISH](docs/PUBLISH.md) for exact Git commands.

**Status:** portfolio snapshot, December 2026. No live feeds, deployed predictive API or native Power BI binary.
