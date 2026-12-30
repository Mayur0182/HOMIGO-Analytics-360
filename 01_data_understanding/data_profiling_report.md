# Phase 1 — Data Understanding & Profiling Report

Comprehensive profile of all 7 original raw files in `HOMIGO_Pune_Data/original/` prior to cleaning.

## Executive Dataset Inventory

| Original File | Raw Rows | Columns | Exact Duplicates | Missing Cells | Purpose & Scope |
|---|---:|---:|---:|---:|---|
| `sale_2026_original.csv` | 930 | 18 | 3 | 4,091 | Pune sale asking listings (updated Apr 2026) |
| `sale_2025_original.csv` | 2,400 | 7 | 0 | 1,405 | Pune 99acres sale benchmark (updated Aug 2025) |
| `rent_2025_original.csv` | 7,691 | 10 | 0 | 0 | India rental listings (updated Dec 2025, filter to Pune) |
| `rent_2021_train_original.csv` | 10,884 | 30 | 82 | 17,428 | Historical Pune rentals train split (updated Jul 2021) |
| `rent_2021_test_original.csv` | 5,361 | 30 | 25 | 8,577 | Historical Pune rentals test split (updated Jul 2021) |
| `maharera_registered_projects_original.csv` | 57,268 | 13 | 0 | 35,315 | AskRera MahaRERA registered projects (as of 24 Dec 2026) |
| `geonames_india_original.tsv` | 155,570 | 12 | 12 | 165,920 | GeoNames India postal places (retrieved 30 Dec 2026) |

## Detailed Column Profiles by Original File

### `sale_2026_original.csv` (930 rows × 18 columns)
- **Purpose:** Pune sale asking listings (updated Apr 2026)
- **Exact Duplicates:** 3

| Column | Data Type | Non-Null | Missing | Missing % | Unique Values |
|---|---|---:|---:|---:|---:|
| `Title` | `object` | 930 | 0 | 0.0% | 846 |
| `Price` | `object` | 930 | 0 | 0.0% | 323 |
| `Rate_per_SqFt` | `object` | 820 | 110 | 11.8% | 687 |
| `Carpet_Area` | `object` | 846 | 84 | 9.0% | 450 |
| `Status` | `object` | 735 | 195 | 21.0% | 1 |
| `Floor` | `object` | 770 | 160 | 17.2% | 293 |
| `Transaction` | `object` | 930 | 0 | 0.0% | 2 |
| `Furnishing` | `object` | 929 | 1 | 0.1% | 3 |
| `facing` | `object` | 776 | 154 | 16.6% | 8 |
| `overlooking` | `object` | 756 | 174 | 18.7% | 11 |
| `Society` | `object` | 811 | 119 | 12.8% | 619 |
| `Ownership` | `object` | 776 | 154 | 16.6% | 4 |
| `Car_Parking` | `object` | 554 | 376 | 40.4% | 21 |
| `Bathroom` | `int64` | 930 | 0 | 0.0% | 8 |
| `Balcony` | `float64` | 867 | 63 | 6.8% | 6 |
| `Super_Area` | `object` | 84 | 846 | 91.0% | 74 |
| `Dimensions` | `object` | 24 | 906 | 97.4% | 23 |
| `Under_Construction` | `object` | 181 | 749 | 80.5% | 37 |

### `sale_2025_original.csv` (2,400 rows × 7 columns)
- **Purpose:** Pune 99acres sale benchmark (updated Aug 2025)
- **Exact Duplicates:** 0

| Column | Data Type | Non-Null | Missing | Missing % | Unique Values |
|---|---|---:|---:|---:|---:|
| `name_property` | `object` | 2,400 | 0 | 0.0% | 1,068 |
| `location` | `object` | 2,400 | 0 | 0.0% | 201 |
| `area_sqft` | `int64` | 2,400 | 0 | 0.0% | 816 |
| `bhk` | `int64` | 2,400 | 0 | 0.0% | 8 |
| `bathroom` | `int64` | 2,400 | 0 | 0.0% | 8 |
| `price_lakhs` | `int64` | 2,400 | 0 | 0.0% | 260 |
| `rating` | `float64` | 995 | 1,405 | 58.5% | 14 |

### `rent_2025_original.csv` (7,691 rows × 10 columns)
- **Purpose:** India rental listings (updated Dec 2025, filter to Pune)
- **Exact Duplicates:** 0

| Column | Data Type | Non-Null | Missing | Missing % | Unique Values |
|---|---|---:|---:|---:|---:|
| `house_type` | `object` | 7,691 | 0 | 0.0% | 5,467 |
| `locality` | `object` | 7,691 | 0 | 0.0% | 1,984 |
| `city` | `object` | 7,691 | 0 | 0.0% | 5 |
| `area` | `float64` | 7,691 | 0 | 0.0% | 1,114 |
| `beds` | `int64` | 7,691 | 0 | 0.0% | 9 |
| `bathrooms` | `int64` | 7,691 | 0 | 0.0% | 11 |
| `balconies` | `int64` | 7,691 | 0 | 0.0% | 10 |
| `furnishing` | `object` | 7,691 | 0 | 0.0% | 3 |
| `area_rate` | `float64` | 7,691 | 0 | 0.0% | 333 |
| `rent` | `float64` | 7,691 | 0 | 0.0% | 294 |

### `rent_2021_train_original.csv` (10,884 rows × 30 columns)
- **Purpose:** Historical Pune rentals train split (updated Jul 2021)
- **Exact Duplicates:** 82

| Column | Data Type | Non-Null | Missing | Missing % | Unique Values |
|---|---|---:|---:|---:|---:|
| `bedroom` | `int64` | 10,884 | 0 | 0.0% | 10 |
| `bathrooms` | `int64` | 10,884 | 0 | 0.0% | 9 |
| `area` | `float64` | 10,884 | 0 | 0.0% | 931 |
| `furnishing` | `object` | 10,884 | 0 | 0.0% | 4 |
| `avalable_for` | `object` | 10,854 | 30 | 0.3% | 7 |
| `address` | `object` | 10,884 | 0 | 0.0% | 6,387 |
| `floor_number` | `int64` | 10,884 | 0 | 0.0% | 10 |
| `facing` | `object` | 10,884 | 0 | 0.0% | 9 |
| `floor_type` | `object` | 10,884 | 0 | 0.0% | 15 |
| `gate_community` | `object` | 10,884 | 0 | 0.0% | 2 |
| `corner_pro` | `object` | 10,884 | 0 | 0.0% | 2 |
| `parking` | `int64` | 10,884 | 0 | 0.0% | 9 |
| `wheelchairadption` | `object` | 1,944 | 8,940 | 82.1% | 1 |
| `petfacility` | `object` | 2,426 | 8,458 | 77.7% | 1 |
| `aggDur` | `int64` | 10,884 | 0 | 0.0% | 25 |
| `noticeDur` | `int64` | 10,884 | 0 | 0.0% | 7 |
| `lightbill` | `int64` | 10,884 | 0 | 0.0% | 2 |
| `powerbackup` | `int64` | 10,884 | 0 | 0.0% | 3 |
| `propertyage` | `object` | 10,884 | 0 | 0.0% | 6 |
| `no_room` | `int64` | 10,884 | 0 | 0.0% | 2 |
| `pooja_room` | `int64` | 10,884 | 0 | 0.0% | 2 |
| `study_room` | `int64` | 10,884 | 0 | 0.0% | 2 |
| `others` | `int64` | 10,884 | 0 | 0.0% | 2 |
| `servant_room` | `int64` | 10,884 | 0 | 0.0% | 2 |
| `store_room` | `int64` | 10,884 | 0 | 0.0% | 2 |
| `maintenance_amt` | `object` | 10,884 | 0 | 0.0% | 174 |
| `brok_amt` | `int64` | 10,884 | 0 | 0.0% | 162 |
| `deposit_amt` | `int64` | 10,884 | 0 | 0.0% | 184 |
| `mnt_amt` | `float64` | 10,884 | 0 | 0.0% | 143 |
| `rent` | `float64` | 10,884 | 0 | 0.0% | 322 |

### `rent_2021_test_original.csv` (5,361 rows × 30 columns)
- **Purpose:** Historical Pune rentals test split (updated Jul 2021)
- **Exact Duplicates:** 25

| Column | Data Type | Non-Null | Missing | Missing % | Unique Values |
|---|---|---:|---:|---:|---:|
| `bedroom` | `int64` | 5,361 | 0 | 0.0% | 7 |
| `bathrooms` | `int64` | 5,361 | 0 | 0.0% | 7 |
| `area` | `float64` | 5,361 | 0 | 0.0% | 683 |
| `furnishing` | `object` | 5,361 | 0 | 0.0% | 4 |
| `avalable_for` | `object` | 5,343 | 18 | 0.3% | 7 |
| `address` | `object` | 5,361 | 0 | 0.0% | 3,694 |
| `floor_number` | `int64` | 5,361 | 0 | 0.0% | 10 |
| `facing` | `object` | 5,361 | 0 | 0.0% | 9 |
| `floor_type` | `object` | 5,361 | 0 | 0.0% | 15 |
| `gate_community` | `object` | 5,361 | 0 | 0.0% | 2 |
| `corner_pro` | `object` | 5,361 | 0 | 0.0% | 2 |
| `parking` | `int64` | 5,361 | 0 | 0.0% | 8 |
| `wheelchairadption` | `object` | 962 | 4,399 | 82.1% | 1 |
| `petfacility` | `object` | 1,201 | 4,160 | 77.6% | 1 |
| `aggDur` | `int64` | 5,361 | 0 | 0.0% | 26 |
| `noticeDur` | `int64` | 5,361 | 0 | 0.0% | 6 |
| `lightbill` | `int64` | 5,361 | 0 | 0.0% | 2 |
| `powerbackup` | `int64` | 5,361 | 0 | 0.0% | 3 |
| `propertyage` | `object` | 5,361 | 0 | 0.0% | 6 |
| `no_room` | `int64` | 5,361 | 0 | 0.0% | 2 |
| `pooja_room` | `int64` | 5,361 | 0 | 0.0% | 2 |
| `study_room` | `int64` | 5,361 | 0 | 0.0% | 2 |
| `others` | `int64` | 5,361 | 0 | 0.0% | 2 |
| `servant_room` | `int64` | 5,361 | 0 | 0.0% | 2 |
| `store_room` | `int64` | 5,361 | 0 | 0.0% | 2 |
| `maintenance_amt` | `object` | 5,361 | 0 | 0.0% | 131 |
| `brok_amt` | `int64` | 5,361 | 0 | 0.0% | 122 |
| `deposit_amt` | `int64` | 5,361 | 0 | 0.0% | 156 |
| `mnt_amt` | `float64` | 5,361 | 0 | 0.0% | 109 |
| `rent` | `float64` | 5,361 | 0 | 0.0% | 231 |

### `maharera_registered_projects_original.csv` (57,268 rows × 13 columns)
- **Purpose:** AskRera MahaRERA registered projects (as of 24 Dec 2026)
- **Exact Duplicates:** 0

| Column | Data Type | Non-Null | Missing | Missing % | Unique Values |
|---|---|---:|---:|---:|---:|
| `rera_id` | `object` | 57,268 | 0 | 0.0% | 57,268 |
| `project_name` | `object` | 57,267 | 1 | 0.0% | 52,011 |
| `promoter_name` | `object` | 55,196 | 2,072 | 3.6% | 35,536 |
| `project_type` | `object` | 57,268 | 0 | 0.0% | 5 |
| `status` | `object` | 57,268 | 0 | 0.0% | 6 |
| `district` | `object` | 57,149 | 119 | 0.2% | 39 |
| `taluka` | `object` | 57,149 | 119 | 0.2% | 292 |
| `pincode` | `float64` | 57,264 | 4 | 0.0% | 1,115 |
| `registration_date` | `object` | 57,268 | 0 | 0.0% | 1,327 |
| `original_completion` | `object` | 57,261 | 7 | 0.0% | 2,943 |
| `proposed_completion` | `object` | 57,268 | 0 | 0.0% | 3,054 |
| `total_units` | `float64` | 24,275 | 32,993 | 57.6% | 913 |
| `as_of` | `object` | 57,268 | 0 | 0.0% | 1 |

### `geonames_india_original.tsv` (155,570 rows × 12 columns)
- **Purpose:** GeoNames India postal places (retrieved 30 Dec 2026)
- **Exact Duplicates:** 12

| Column | Data Type | Non-Null | Missing | Missing % | Unique Values |
|---|---|---:|---:|---:|---:|
| `country_code` | `object` | 155,570 | 0 | 0.0% | 1 |
| `postal_code` | `int64` | 155,570 | 0 | 0.0% | 19,238 |
| `place_name` | `object` | 155,569 | 1 | 0.0% | 128,151 |
| `admin_name1` | `object` | 155,570 | 0 | 0.0% | 35 |
| `admin_code1` | `int64` | 155,570 | 0 | 0.0% | 35 |
| `admin_name2` | `object` | 155,570 | 0 | 0.0% | 658 |
| `admin_code2` | `float64` | 153,257 | 2,313 | 1.5% | 631 |
| `admin_name3` | `object` | 147,534 | 8,036 | 5.2% | 10,035 |
| `admin_code3` | `float64` | 0 | 155,570 | 100.0% | 0 |
| `latitude` | `float64` | 155,570 | 0 | 0.0% | 43,565 |
| `longitude` | `float64` | 155,570 | 0 | 0.0% | 41,406 |
| `accuracy` | `int64` | 155,570 | 0 | 0.0% | 3 |

## Key Structural Findings & Limitations

1. **Different Grains & Sources**: The 36,621 cleaned observations span 6 distinct public datasets (sale listings, sale benchmark, rental listings, historical rentals, MahaRERA projects, and GeoNames postal places). They are **not** 36,621 unique properties and must never be blindly concatenated into one flat table.
2. **Undated Listing Snapshots**: `sale_2026`, `sale_2025`, `rent_2025`, and `rent_2021` have dataset upload/update timestamps, **not** individual listing observation dates. Therefore, month-over-month or time-series price/rent forecasting is statistically invalid on these snapshots.
3. **MahaRERA Temporal Coverage**: `rera_projects` contains true `registration_date`, `original_completion`, and `proposed_completion` dates, supporting multi-year registration trend and completion-delay analysis.
4. **Area Measurement Heterogeneity**: `sale_2026` distinguishes `Carpet_Area` vs `Super_Area`, while `sale_2025`, `rent_2025`, and `rent_2021` report unspecified square-foot areas (and `rent_2021` encodes missing area as `0.0`).
5. **Geographic Linking**: Property listings link via standardized `locality_key` (`dim_locality`), while MahaRERA projects and GeoNames postal places link via 6-digit `pincode` (`dim_pincode`).