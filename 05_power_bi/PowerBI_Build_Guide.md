# Phase 5 — Power BI Desktop Implementation Guide

Because `.pbix` is a proprietary Windows desktop binary, this kit delivers:
1. **`HOMIGO_Intelligence_Dashboard.html`** — A live, interactive 8-page browser dashboard mirroring all 8 recommended Power BI pages with real data, interactive filters, cross-page KPIs, charts, and tables.
2. **`dax_measures.dax`** — 45 ready-to-paste DAX measures.
3. **`power_query_m_scripts.pq`** — Power Query M scripts for typed ingestion and derived columns.

## Star-Schema Relationships in Power BI Desktop
1. Load all 9 tables from `02_data_cleaning/cleaned_csvs/` (or MySQL `homigo_pune_analytics`).
2. Create **single-direction 1:* relationships**:
   - `dim_locality[locality_key]` (1) → `sale_listings[locality_key]` (*)
   - `dim_locality[locality_key]` (1) → `sale_benchmark[locality_key]` (*)
   - `dim_locality[locality_key]` (1) → `rental_listings[locality_key]` (*)
   - `dim_locality[locality_key]` (1) → `rental_benchmark[locality_key]` (*)
   - `dim_pincode[pincode]` (1) → `rera_projects[pincode]` (*)
   - `dim_pincode[pincode]` (1) → `postal_places[pincode]` (*)
   - `source_manifest[source_id]` (1) → all 6 fact tables `[source_id]` (*)
3. **Never** connect fact tables directly to each other (avoids ambiguous filter context and many-to-many inflation).

## 8 Recommended Report Pages & Advanced Features
- **Page 1: Executive Overview** — KPI cards (36,621 observations, median sale ₹1.30 Cr, median rent ₹23,000, 14,682 MahaRERA projects) + dataset composition bar chart + synchronized slicers.
- **Page 2: Locality Intelligence** — Locality comparison matrix, indicative gross rental yield leaderboard, and GeoNames pincode supply scatter map.
- **Page 3: Sale Pricing** — BHK asking price ladders, carpet vs. super area scatter, affordability tiers (`<50L`, `50L–1Cr`, `1–2Cr`, `2Cr+`), conditional formatting on price/sqft.
- **Page 4: Rental Pricing** — Furnishing premium KPI (+84.3% Furnished vs Unfurnished median), BHK rent box/bar breakdowns, budget bands, and top rental hubs.
- **Page 5: Property Characteristics** — Ready-to-Move vs Under-Construction, Resale vs New Property, bathroom & balcony distributions.
- **Page 6: MahaRERA Intelligence** — Annual registration trend (2017–2026), taluka market share (Haveli 56.6%), top promoters, and status breakdown.
- **Page 7: Project Completion** — Original vs. Proposed completion analysis (47.4% extended, 183-day median delay), extension rate by project type & taluka.
- **Page 8: Data Quality** — Source provenance table, duplicates removed (206 exact rows), missingness % by table, and explicit methodological notes on undated snapshots.
