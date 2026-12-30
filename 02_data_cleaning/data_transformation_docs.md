# Phase 2 — Data Transformation Documentation

## Architecture Principles
- **No Blind Merging**: Each public dataset retains its own grain and source provenance (`source_id`, `source_row`). `sale_listings` (Apr 2026) is never unioned into `sale_benchmark` (Aug 2025), and `rental_listings` (Dec 2025) is never unioned into `rental_benchmark` (Jul 2021).
- **Star-Schema Conformed Dimensions**:
  - `dim_locality`: Conforms locality strings across all 4 property listing tables via lowercase alphanumeric `locality_key`.
  - `dim_pincode`: Conforms 6-digit Pune district pincodes across `rera_projects` and `postal_places`.
  - `source_manifest`: Links every fact table via `source_id` to preserve license, URL, retrieval date, and scope notes.

## Field-Level Transformation Rules
1. **Currency Standardization (`asking_price_inr`)**:
   - `sale_2026`: Regex parser converts `"1.75 Cr"` → `17,500,000` INR and `"85 Lac"` / `"85 Lakh"` → `8,500,000` INR. Non-numeric `"Call for Price"` strings map to `NULL`.
   - `sale_2025`: Multiplies numeric `price_lakhs` by `100,000` to produce INR.
2. **Area Standardization (`sqft`)**:
   - Converts `sqm` (× 10.7639), `sqyrd` (× 9.0), `gunta` (× 1,089), and `acre` (× 43,560) into square feet.
   - Distinguishes `carpet_sqft` and `super_sqft` in `sale_listings`; preserves `area_sqft_unspecified` where source does not clarify area basis.
   - Zero or negative areas (e.g., `area == 0.0` in `rent_2021`) are converted to `NULL` so per-sqft calculations never divide by zero.
3. **Furnishing Normalization**:
   - Consolidates variants (`Semifurnished`, `Semi-Furnished`, `Unfurnished`, `Furnished`, `NaN`) into 4 canonical values: `Furnished`, `Semi-Furnished`, `Unfurnished`, `Unknown`.
4. **Deduplication**:
   - Exact raw-row deduplication removes 3 exact duplicates in `sale_2026` (930 → 927) and 203 cross-split exact duplicates in `rent_2021` train+test (16,245 → 16,042).
5. **Temporal Integrity**:
   - MahaRERA dates (`registration_date`, `original_completion`, `proposed_completion`) parsed to strict `YYYY-MM-DD` ISO format.
   - Undated listing snapshots explicitly carry no fabricated listing date column.
