# Phase 2 — Data Quality & Before-vs-After Cleaning Report

All 6 analytical fact tables and 2 shared dimensions were independently rebuilt from the 7 original raw files in `original/`.

## Before vs. After Row Reconciliation

| Dataset | Raw Rows | Pune-Scoped Rows | Exact Duplicates Removed | Clean Rows | Key Transformations |
|---|---:|---:|---:|---:|---|
| `sale_listings` (`sale_2026`) | 930 | 930 | 3 | 927 | Parsed Cr/Lakh strings to INR, extracted BHK & locality, standardized sqft & furnishing |
| `sale_benchmark` (`sale_2025`) | 2,400 | 2,400 | 0 | 2,400 | Converted `price_lakhs` × 100,000 to INR, computed price/sqft, normalized locality keys |
| `rental_listings` (`rent_2025`) | 7,691 | 1,779 | 0 | 1,779 | Filtered `city == 'Pune'`, standardized furnishing, computed `rent_per_sqft` |
| `rental_benchmark` (`rent_2021`) | 16,245 | 16,245 | 203 | 16,042 | Appended train+test, removed 203 cross-split dupes, converted 5,914 zero areas to NULL |
| `rera_projects` (`rera_2026`) | 57,268 | 14,682 | 0 | 14,682 | Filtered `district == 'Pune'`, parsed ISO dates, normalized pincodes & status |
| `postal_places` (`geonames`) | 155,570 | 791 | 0 | 791 | Filtered Maharashtra/Pune, typed lat/lon coordinates |
| **Total Observations** | **240,104** | **36,827** | **206** | **36,621** | **Exact match to 36,621 cleaned observations** |

## Derived Dimensions
- `dim_locality`: 1,628 unique standardized Pune locality keys.
- `dim_pincode`: 196 unique Pune district pincodes linking MahaRERA projects and GeoNames postal places.

## IQR Outlier Diagnostics (Flagged, Not Blindly Deleted)
Outliers in real estate often represent genuine luxury villas, penthouses, or commercial-scale plots. We document IQR fences and retain valid records with outlier flags for sensitivity analysis:

| Table | Metric | Q1 (INR) | Q3 (INR) | IQR (INR) | Upper Fence (Q3+1.5×IQR) | Flagged Outliers |
|---|---|---:|---:|---:|---:|---:|
| `sale_listings` | `asking_price_inr` | ₹8,600,000 | ₹21,000,000 | ₹12,400,000 | ₹39,600,000 | 70 (7.6%) |
| `sale_benchmark` | `asking_price_inr` | ₹7,300,000 | ₹14,625,000 | ₹7,325,000 | ₹25,612,500 | 225 (9.4%) |
| `rental_listings` | `monthly_asking_rent_inr` | ₹14,500 | ₹35,000 | ₹20,500 | ₹65,750 | 139 (7.8%) |
| `rental_benchmark` | `monthly_asking_rent_inr` | ₹10,500 | ₹21,000 | ₹10,500 | ₹36,750 | 653 (4.1%) |
