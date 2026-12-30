-- ============================================================================
-- HOMIGO Analytics 360 — 100 Portfolio SQL Queries
-- Compatible with MySQL 8.0 (use DATEDIFF(a,b) in MySQL instead of julianday)
-- ============================================================================

-- [Q01] (Beginner) Total row count across all 6 fact tables
SELECT 'sale_listings' AS tbl, COUNT(*) AS cnt FROM sale_listings UNION ALL SELECT 'sale_benchmark', COUNT(*) FROM sale_benchmark UNION ALL SELECT 'rental_listings', COUNT(*) FROM rental_listings UNION ALL SELECT 'rental_benchmark', COUNT(*) FROM rental_benchmark UNION ALL SELECT 'rera_projects', COUNT(*) FROM rera_projects UNION ALL SELECT 'postal_places', COUNT(*) FROM postal_places;

-- [Q02] (Beginner) Distinct furnishing categories in rental_listings
SELECT DISTINCT furnishing FROM rental_listings ORDER BY furnishing;

-- [Q03] (Beginner) Distinct BHK configurations in sale_listings
SELECT DISTINCT bhk FROM sale_listings WHERE bhk IS NOT NULL ORDER BY bhk;

-- [Q04] (Beginner) Top 10 most expensive asking sale listings (2026)
SELECT listing_id, locality, bhk, carpet_sqft, asking_price_inr FROM sale_listings ORDER BY asking_price_inr DESC LIMIT 10;

-- [Q05] (Beginner) Top 10 most affordable asking sale listings (2026)
SELECT listing_id, locality, bhk, carpet_sqft, asking_price_inr FROM sale_listings WHERE asking_price_inr IS NOT NULL ORDER BY asking_price_inr ASC LIMIT 10;

-- [Q06] (Beginner) Top 10 highest monthly asking rents (2025)
SELECT listing_id, locality, bhk, area_sqft_unspecified, monthly_asking_rent_inr FROM rental_listings ORDER BY monthly_asking_rent_inr DESC LIMIT 10;

-- [Q07] (Beginner) Top 10 lowest monthly asking rents (2025)
SELECT listing_id, locality, bhk, area_sqft_unspecified, monthly_asking_rent_inr FROM rental_listings WHERE monthly_asking_rent_inr IS NOT NULL ORDER BY monthly_asking_rent_inr ASC LIMIT 10;

-- [Q08] (Beginner) Distinct MahaRERA project statuses
SELECT DISTINCT status FROM rera_projects ORDER BY status;

-- [Q09] (Beginner) Distinct MahaRERA project types
SELECT DISTINCT project_type FROM rera_projects ORDER BY project_type;

-- [Q10] (Beginner) Distinct Pune talukas in MahaRERA
SELECT DISTINCT taluka FROM rera_projects WHERE taluka IS NOT NULL ORDER BY taluka;

-- [Q11] (Beginner) Ready to Move 2 BHK sale listings under 1 Crore
SELECT listing_id, locality, society, carpet_sqft, asking_price_inr FROM sale_listings WHERE bhk = 2 AND status = 'Ready to Move' AND asking_price_inr <= 10000000 ORDER BY asking_price_inr ASC LIMIT 10;

-- [Q12] (Beginner) Furnished 2 BHK rentals in Baner or Wakad (2025)
SELECT listing_id, locality, area_sqft_unspecified, monthly_asking_rent_inr FROM rental_listings WHERE bhk = 2 AND furnishing = 'Furnished' AND locality_key IN ('baner', 'wakad') ORDER BY monthly_asking_rent_inr ASC LIMIT 10;

-- [Q13] (Beginner) Source manifest overview
SELECT source_id, license, scope, retrieved_on FROM source_manifest ORDER BY source_id;

-- [Q14] (Beginner) Top 10 largest carpet-area properties in sale_listings
SELECT listing_id, locality, bhk, carpet_sqft, asking_price_inr FROM sale_listings WHERE carpet_sqft IS NOT NULL ORDER BY carpet_sqft DESC LIMIT 10;

-- [Q15] (Beginner) GeoNames postal places sample for Pune Haveli taluka
SELECT pincode, place_name, latitude, longitude FROM postal_places WHERE taluka = 'Haveli' ORDER BY pincode LIMIT 10;

-- [Q16] (Intermediate) Sale_listings count & average asking price by BHK
SELECT bhk, COUNT(*) AS listings, ROUND(AVG(asking_price_inr), 0) AS avg_price_inr, MIN(asking_price_inr) AS min_price, MAX(asking_price_inr) AS max_price FROM sale_listings WHERE bhk IS NOT NULL GROUP BY bhk ORDER BY bhk;

-- [Q17] (Intermediate) Sale_benchmark count & average asking price by BHK
SELECT bhk, COUNT(*) AS listings, ROUND(AVG(asking_price_inr), 0) AS avg_price_inr, ROUND(AVG(asking_price_per_sqft), 0) AS avg_psf FROM sale_benchmark WHERE bhk IS NOT NULL GROUP BY bhk ORDER BY bhk;

-- [Q18] (Intermediate) Rental_listings count & average rent by furnishing
SELECT furnishing, COUNT(*) AS listings, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent, ROUND(AVG(rent_per_sqft), 2) AS avg_rent_psf FROM rental_listings GROUP BY furnishing ORDER BY avg_rent DESC;

-- [Q19] (Intermediate) Rental_benchmark count & average rent by furnishing (2021)
SELECT furnishing, COUNT(*) AS listings, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent, ROUND(AVG(rent_per_sqft), 2) AS avg_rent_psf FROM rental_benchmark GROUP BY furnishing ORDER BY avg_rent DESC;

-- [Q20] (Intermediate) Sale listings segmented into price tiers using CASE
SELECT CASE WHEN asking_price_inr < 5000000 THEN 'Budget (<50L)' WHEN asking_price_inr < 10000000 THEN 'Mid-Market (50L-1Cr)' WHEN asking_price_inr < 20000000 THEN 'Upper-Mid (1Cr-2Cr)' ELSE 'Luxury (2Cr+)' END AS price_tier, COUNT(*) AS listings, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings WHERE asking_price_inr IS NOT NULL GROUP BY price_tier ORDER BY avg_price;

-- [Q21] (Intermediate) Rental listings (2025) segmented into monthly budget bands
SELECT CASE WHEN monthly_asking_rent_inr < 15000 THEN '<15k' WHEN monthly_asking_rent_inr < 25000 THEN '15k-25k' WHEN monthly_asking_rent_inr < 40000 THEN '25k-40k' WHEN monthly_asking_rent_inr < 60000 THEN '40k-60k' ELSE '60k+' END AS rent_band, COUNT(*) AS listings, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_listings WHERE monthly_asking_rent_inr IS NOT NULL GROUP BY rent_band ORDER BY avg_rent;

-- [Q22] (Intermediate) Localities with >= 15 sale listings in 2026 (HAVING)
SELECT locality, COUNT(*) AS listings, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings GROUP BY locality HAVING COUNT(*) >= 15 ORDER BY listings DESC;

-- [Q23] (Intermediate) Localities with >= 30 rental listings in 2025 (HAVING)
SELECT locality, COUNT(*) AS listings, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_listings GROUP BY locality HAVING COUNT(*) >= 30 ORDER BY listings DESC;

-- [Q24] (Intermediate) JOIN sale_listings with dim_locality and source_manifest
SELECT dl.locality_name, sm.scope, COUNT(sl.listing_id) AS cnt, ROUND(AVG(sl.asking_price_inr), 0) AS avg_price FROM sale_listings sl JOIN dim_locality dl ON sl.locality_key = dl.locality_key JOIN source_manifest sm ON sl.source_id = sm.source_id GROUP BY dl.locality_name, sm.scope ORDER BY cnt DESC LIMIT 10;

-- [Q25] (Intermediate) JOIN rera_projects with dim_pincode for top 10 pincodes
SELECT dp.pincode, dp.postal_place_count, COUNT(r.rera_id) AS rera_cnt FROM dim_pincode dp JOIN rera_projects r ON dp.pincode = r.pincode GROUP BY dp.pincode, dp.postal_place_count ORDER BY rera_cnt DESC LIMIT 10;

-- [Q26] (Intermediate) Sale listings by transaction_type (Resale vs New Property)
SELECT transaction_type, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings WHERE transaction_type IS NOT NULL GROUP BY transaction_type ORDER BY cnt DESC;

-- [Q27] (Intermediate) Sale listings by ownership type
SELECT ownership, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings WHERE ownership IS NOT NULL GROUP BY ownership ORDER BY cnt DESC;

-- [Q28] (Intermediate) Historical rental_benchmark by tenant preference
SELECT tenant_preference, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_benchmark WHERE tenant_preference IS NOT NULL GROUP BY tenant_preference ORDER BY cnt DESC;

-- [Q29] (Intermediate) Historical rental_benchmark by property age
SELECT property_age, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_benchmark WHERE property_age IS NOT NULL GROUP BY property_age ORDER BY cnt DESC;

-- [Q30] (Intermediate) Sale benchmark average rating and price by BHK
SELECT bhk, COUNT(*) AS cnt, ROUND(AVG(rating), 2) AS avg_rating, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_benchmark WHERE rating IS NOT NULL GROUP BY bhk ORDER BY bhk;

-- [Q31] (Advanced) RANK localities by average asking sale price (2026, n>=10)
WITH loc_stats AS (SELECT locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr),0) AS avg_price FROM sale_listings WHERE asking_price_inr IS NOT NULL GROUP BY locality HAVING COUNT(*) >= 10) SELECT locality, cnt, avg_price, RANK() OVER (ORDER BY avg_price DESC) AS price_rank FROM loc_stats ORDER BY price_rank LIMIT 15;

-- [Q32] (Advanced) DENSE_RANK localities by average monthly rent (2025, n>=15)
WITH rent_stats AS (SELECT locality, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS avg_rent FROM rental_listings GROUP BY locality HAVING COUNT(*) >= 15) SELECT locality, cnt, avg_rent, DENSE_RANK() OVER (ORDER BY avg_rent DESC) AS rent_rank FROM rent_stats ORDER BY rent_rank LIMIT 15;

-- [Q33] (Advanced) Top 2 most expensive sale listings within each BHK using ROW_NUMBER
WITH ranked AS (SELECT bhk, locality, society, asking_price_inr, ROW_NUMBER() OVER (PARTITION BY bhk ORDER BY asking_price_inr DESC) AS rn FROM sale_listings WHERE bhk IN (1,2,3,4) AND asking_price_inr IS NOT NULL) SELECT bhk, locality, society, asking_price_inr FROM ranked WHERE rn <= 2 ORDER BY bhk, rn;

-- [Q34] (Advanced) Sale listings priced >50% above their own locality average (CTE)
WITH loc_avg AS (SELECT locality_key, AVG(asking_price_inr) AS avg_p FROM sale_listings GROUP BY locality_key HAVING COUNT(*) >= 5) SELECT sl.listing_id, sl.locality, sl.bhk, sl.asking_price_inr, ROUND(la.avg_p,0) AS loc_avg_price, ROUND(sl.asking_price_inr/la.avg_p, 2) AS ratio FROM sale_listings sl JOIN loc_avg la ON sl.locality_key = la.locality_key WHERE sl.asking_price_inr > 1.5 * la.avg_p ORDER BY ratio DESC LIMIT 10;

-- [Q35] (Advanced) Cumulative MahaRERA project registrations by year (Running Total)
WITH yr AS (SELECT SUBSTR(registration_date,1,4) AS reg_year, COUNT(*) AS cnt FROM rera_projects WHERE registration_date IS NOT NULL GROUP BY SUBSTR(registration_date,1,4)) SELECT reg_year, cnt, SUM(cnt) OVER (ORDER BY reg_year) AS cumulative_projects FROM yr ORDER BY reg_year;

-- [Q36] (Advanced) Year-over-year MahaRERA registration growth using LAG
WITH yr AS (SELECT SUBSTR(registration_date,1,4) AS reg_year, COUNT(*) AS cnt FROM rera_projects WHERE registration_date IS NOT NULL GROUP BY SUBSTR(registration_date,1,4)) SELECT reg_year, cnt, LAG(cnt) OVER (ORDER BY reg_year) AS prev_yr_cnt, ROUND(100.0*(cnt - LAG(cnt) OVER (ORDER BY reg_year))/NULLIF(LAG(cnt) OVER (ORDER BY reg_year),0), 1) AS yoy_pct FROM yr ORDER BY reg_year;

-- [Q37] (Advanced) Share of total Pune MahaRERA projects by taluka (Window SUM)
WITH t AS (SELECT taluka, COUNT(*) AS cnt FROM rera_projects WHERE taluka IS NOT NULL GROUP BY taluka) SELECT taluka, cnt, ROUND(100.0 * cnt / SUM(cnt) OVER (), 2) AS share_pct FROM t ORDER BY cnt DESC LIMIT 10;

-- [Q38] (Advanced) Top 10 localities by median monthly rent in 2025 (Window Median CTE)
WITH ordered AS (SELECT locality, monthly_asking_rent_inr, ROW_NUMBER() OVER (PARTITION BY locality ORDER BY monthly_asking_rent_inr) AS rn, COUNT(*) OVER (PARTITION BY locality) AS cnt FROM rental_listings WHERE monthly_asking_rent_inr IS NOT NULL) SELECT locality, cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS median_rent FROM ordered WHERE cnt >= 20 AND rn IN ((cnt + 1) / 2, (cnt + 2) / 2) GROUP BY locality, cnt ORDER BY median_rent DESC LIMIT 10;

-- [Q39] (Advanced) Top 10 localities by median asking sale price in 2025 benchmark (n>=20)
WITH ordered AS (SELECT locality, asking_price_inr, ROW_NUMBER() OVER (PARTITION BY locality ORDER BY asking_price_inr) AS rn, COUNT(*) OVER (PARTITION BY locality) AS cnt FROM sale_benchmark WHERE asking_price_inr IS NOT NULL) SELECT locality, cnt, ROUND(AVG(asking_price_inr), 0) AS median_price FROM ordered WHERE cnt >= 20 AND rn IN ((cnt + 1) / 2, (cnt + 2) / 2) GROUP BY locality, cnt ORDER BY median_price DESC LIMIT 10;

-- [Q40] (Advanced) Rental listings above overall 2025 average rent (Scalar Subquery)
SELECT COUNT(*) AS above_avg_cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_of_above FROM rental_listings WHERE monthly_asking_rent_inr > (SELECT AVG(monthly_asking_rent_inr) FROM rental_listings);

-- [Q41] (Advanced) Rent per sqft quartile buckets (NTILE 4) in rental_listings
WITH q AS (SELECT listing_id, rent_per_sqft, NTILE(4) OVER (ORDER BY rent_per_sqft) AS quartile FROM rental_listings WHERE rent_per_sqft IS NOT NULL) SELECT quartile, COUNT(*) AS cnt, ROUND(MIN(rent_per_sqft),2) AS min_rpsf, ROUND(MAX(rent_per_sqft),2) AS max_rpsf FROM q GROUP BY quartile ORDER BY quartile;

-- [Q42] (Advanced) Sale price per carpet sqft quartile buckets (NTILE 4) in sale_listings
WITH q AS (SELECT listing_id, asking_price_per_carpet_sqft AS psf, NTILE(4) OVER (ORDER BY asking_price_per_carpet_sqft) AS quartile FROM sale_listings WHERE asking_price_per_carpet_sqft IS NOT NULL) SELECT quartile, COUNT(*) AS cnt, ROUND(MIN(psf),0) AS min_psf, ROUND(MAX(psf),0) AS max_psf FROM q GROUP BY quartile ORDER BY quartile;

-- [Q43] (Advanced) Promoters ranked by completed project count using DENSE_RANK
WITH p AS (SELECT promoter_name, COUNT(*) AS total_proj, SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END) AS comp_proj FROM rera_projects WHERE promoter_name IS NOT NULL GROUP BY promoter_name HAVING COUNT(*) >= 10) SELECT promoter_name, total_proj, comp_proj, DENSE_RANK() OVER (ORDER BY comp_proj DESC) AS comp_rank FROM p ORDER BY comp_rank LIMIT 10;

-- [Q44] (Advanced) Compare each BHK's average rent vs overall average (Window AVG)
WITH b AS (SELECT bhk, COUNT(*) AS cnt, AVG(monthly_asking_rent_inr) AS avg_r FROM rental_listings WHERE bhk BETWEEN 1 AND 5 GROUP BY bhk) SELECT bhk, cnt, ROUND(avg_r,0) AS bhk_avg_rent, ROUND(AVG(avg_r) OVER (),0) AS mean_of_bhk_avgs FROM b ORDER BY bhk;

-- [Q45] (Advanced) Localities present in ALL 4 property listing datasets (INTERSECT)
SELECT locality_key FROM sale_listings WHERE locality_key IS NOT NULL INTERSECT SELECT locality_key FROM sale_benchmark WHERE locality_key IS NOT NULL INTERSECT SELECT locality_key FROM rental_listings WHERE locality_key IS NOT NULL INTERSECT SELECT locality_key FROM rental_benchmark WHERE locality_key IS NOT NULL ORDER BY locality_key LIMIT 20;

-- [Q46] (Property Analysis) [Roadmap Q1] Localities with highest average asking price (sale_2026, n>=5)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_asking_price_inr FROM sale_listings WHERE asking_price_inr IS NOT NULL GROUP BY locality HAVING COUNT(*) >= 5 ORDER BY avg_asking_price_inr DESC LIMIT 10;

-- [Q47] (Property Analysis) [Roadmap Q2] Localities with most observed sale listings (sale_2026)
SELECT locality, COUNT(*) AS listing_count, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings WHERE locality IS NOT NULL GROUP BY locality ORDER BY listing_count DESC LIMIT 10;

-- [Q48] (Property Analysis) [Roadmap Q3] Average asking price of 1, 2, and 3 BHK properties (sale_2026 & sale_2025)
SELECT 'sale_2026' AS src, bhk, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr),0) AS avg_price FROM sale_listings WHERE bhk IN (1,2,3) GROUP BY bhk UNION ALL SELECT 'sale_2025', bhk, COUNT(*), ROUND(AVG(asking_price_inr),0) FROM sale_benchmark WHERE bhk IN (1,2,3) GROUP BY bhk ORDER BY src, bhk;

-- [Q49] (Property Analysis) [Roadmap Q4] Properties with highest asking price per carpet sqft (sale_2026)
SELECT listing_id, locality, society, bhk, carpet_sqft, asking_price_inr, asking_price_per_carpet_sqft FROM sale_listings WHERE asking_price_per_carpet_sqft IS NOT NULL ORDER BY asking_price_per_carpet_sqft DESC LIMIT 10;

-- [Q50] (Property Analysis) [Roadmap Q5] Localities offering lowest average asking prices (sale_2026, n>=5)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_asking_price_inr FROM sale_listings WHERE asking_price_inr IS NOT NULL GROUP BY locality HAVING COUNT(*) >= 5 ORDER BY avg_asking_price_inr ASC LIMIT 10;

-- [Q51] (Property Analysis) Localities with most observed listings in sale_benchmark (2025)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_price, ROUND(AVG(asking_price_per_sqft), 0) AS avg_psf FROM sale_benchmark GROUP BY locality ORDER BY cnt DESC LIMIT 10;

-- [Q52] (Property Analysis) Localities with highest asking price per sqft in sale_benchmark (n>=15)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_per_sqft), 0) AS avg_psf FROM sale_benchmark GROUP BY locality HAVING COUNT(*) >= 15 ORDER BY avg_psf DESC LIMIT 10;

-- [Q53] (Property Analysis) Localities with lowest asking price per sqft in sale_benchmark (n>=15)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_per_sqft), 0) AS avg_psf FROM sale_benchmark GROUP BY locality HAVING COUNT(*) >= 15 ORDER BY avg_psf ASC LIMIT 10;

-- [Q54] (Property Analysis) Furnishing impact on sale asking price (sale_2026)
SELECT furnishing, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_price, ROUND(AVG(asking_price_per_carpet_sqft), 0) AS avg_psf FROM sale_listings GROUP BY furnishing ORDER BY avg_price DESC;

-- [Q55] (Property Analysis) Top 10 societies by listing volume in sale_2026
SELECT society, locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings WHERE society IS NOT NULL GROUP BY society, locality ORDER BY cnt DESC LIMIT 10;

-- [Q56] (Property Analysis) Average carpet vs super area comparison by BHK (sale_2026)
SELECT bhk, COUNT(carpet_sqft) AS carpet_n, ROUND(AVG(carpet_sqft),0) AS avg_carpet, COUNT(super_sqft) AS super_n, ROUND(AVG(super_sqft),0) AS avg_super FROM sale_listings WHERE bhk BETWEEN 1 AND 4 GROUP BY bhk ORDER BY bhk;

-- [Q57] (Property Analysis) Bathroom count vs average sale asking price (sale_2026)
SELECT bathrooms, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings WHERE bathrooms IS NOT NULL GROUP BY bathrooms ORDER BY bathrooms;

-- [Q58] (Property Analysis) Balcony count vs average sale asking price (sale_2026)
SELECT balconies, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr), 0) AS avg_price FROM sale_listings WHERE balconies IS NOT NULL GROUP BY balconies ORDER BY balconies;

-- [Q59] (Property Analysis) Top 10 highest-rated properties with >= 5 listings in sale_benchmark
SELECT property_name, locality, COUNT(*) AS cnt, ROUND(AVG(rating),2) AS avg_rating, ROUND(AVG(asking_price_inr),0) AS avg_price FROM sale_benchmark WHERE rating IS NOT NULL GROUP BY property_name, locality HAVING COUNT(*) >= 5 ORDER BY avg_rating DESC, cnt DESC LIMIT 10;

-- [Q60] (Property Analysis) 2 BHK affordability across top 10 localities (sale_2025 benchmark)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(asking_price_inr),0) AS avg_2bhk_price, ROUND(AVG(area_sqft_unspecified),0) AS avg_sqft FROM sale_benchmark WHERE bhk = 2 GROUP BY locality HAVING COUNT(*) >= 15 ORDER BY avg_2bhk_price ASC LIMIT 10;

-- [Q61] (Rental Analysis) [Roadmap Q1] Median monthly rent by top 15 localities (rent_2025)
WITH ord AS (SELECT locality, monthly_asking_rent_inr, ROW_NUMBER() OVER (PARTITION BY locality ORDER BY monthly_asking_rent_inr) AS rn, COUNT(*) OVER (PARTITION BY locality) AS cnt FROM rental_listings WHERE monthly_asking_rent_inr IS NOT NULL) SELECT locality, cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS median_rent FROM ord WHERE cnt >= 25 AND rn IN ((cnt+1)/2,(cnt+2)/2) GROUP BY locality, cnt ORDER BY cnt DESC LIMIT 15;

-- [Q62] (Rental Analysis) [Roadmap Q2] How furnishing affects observed rental prices (2025 vs 2021)
SELECT 'rent_2025' AS src, furnishing, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS avg_rent FROM rental_listings GROUP BY furnishing UNION ALL SELECT 'rent_2021', furnishing, COUNT(*), ROUND(AVG(monthly_asking_rent_inr),0) FROM rental_benchmark GROUP BY furnishing ORDER BY src, avg_rent DESC;

-- [Q63] (Rental Analysis) [Roadmap Q3] Average rent per square foot overall and by BHK (rent_2025)
SELECT bhk, COUNT(*) AS cnt, ROUND(AVG(rent_per_sqft), 2) AS avg_rent_psf, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_listings WHERE bhk BETWEEN 1 AND 5 AND rent_per_sqft IS NOT NULL GROUP BY bhk ORDER BY bhk;

-- [Q64] (Rental Analysis) [Roadmap Q4] Localities with most rental listings (rent_2025)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_listings GROUP BY locality ORDER BY cnt DESC LIMIT 15;

-- [Q65] (Rental Analysis) [Roadmap Q5] Configurations (BHK + Furnishing) with highest rental prices (rent_2025)
SELECT bhk, furnishing, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_listings WHERE bhk IS NOT NULL GROUP BY bhk, furnishing HAVING COUNT(*) >= 10 ORDER BY avg_rent DESC LIMIT 12;

-- [Q66] (Rental Analysis) Localities with most historical rental listings (rent_2021)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent_2021 FROM rental_benchmark WHERE locality IS NOT NULL GROUP BY locality ORDER BY cnt DESC LIMIT 15;

-- [Q67] (Rental Analysis) Top 10 highest rent-per-sqft localities (rent_2025, n>=15)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(rent_per_sqft), 2) AS avg_rent_psf FROM rental_listings GROUP BY locality HAVING COUNT(*) >= 15 ORDER BY avg_rent_psf DESC LIMIT 10;

-- [Q68] (Rental Analysis) Top 10 most affordable rent-per-sqft localities (rent_2025, n>=15)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(rent_per_sqft), 2) AS avg_rent_psf FROM rental_listings GROUP BY locality HAVING COUNT(*) >= 15 ORDER BY avg_rent_psf ASC LIMIT 10;

-- [Q69] (Rental Analysis) 2 BHK rental comparison by furnishing status (rent_2025)
SELECT furnishing, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS avg_2bhk_rent, ROUND(AVG(area_sqft_unspecified),0) AS avg_sqft FROM rental_listings WHERE bhk = 2 GROUP BY furnishing ORDER BY avg_2bhk_rent DESC;

-- [Q70] (Rental Analysis) Historical 2021 deposit-to-rent multiple by BHK
SELECT bhk, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS avg_rent, ROUND(AVG(CASE WHEN deposit_raw > 0 AND deposit_raw < 5000000 THEN deposit_raw / monthly_asking_rent_inr END), 2) AS avg_deposit_months FROM rental_benchmark WHERE bhk BETWEEN 1 AND 4 GROUP BY bhk ORDER BY bhk;

-- [Q71] (Rental Analysis) Parking availability vs average rent (rent_2021)
SELECT parking, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr), 0) AS avg_rent FROM rental_benchmark WHERE parking BETWEEN 0 AND 4 GROUP BY parking ORDER BY parking;

-- [Q72] (Rental Analysis) Floor level bands vs average rent (rent_2021)
SELECT CASE WHEN floor_number = 0 THEN 'Ground' WHEN floor_number BETWEEN 1 AND 3 THEN 'Low (1-3)' WHEN floor_number BETWEEN 4 AND 8 THEN 'Mid (4-8)' ELSE 'High (9+)' END AS floor_band, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS avg_rent FROM rental_benchmark WHERE floor_number IS NOT NULL GROUP BY floor_band ORDER BY avg_rent;

-- [Q73] (Rental Analysis) Balcony count vs average rent (rent_2025)
SELECT balconies, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS avg_rent FROM rental_listings WHERE balconies IS NOT NULL GROUP BY balconies ORDER BY balconies;

-- [Q74] (Rental Analysis) Compare 2021 vs 2025 average 2 BHK rent across top shared localities
WITH r25 AS (SELECT locality_key, locality, COUNT(*) AS n25, AVG(monthly_asking_rent_inr) AS avg25 FROM rental_listings WHERE bhk=2 GROUP BY locality_key HAVING COUNT(*)>=15), r21 AS (SELECT locality_key, COUNT(*) AS n21, AVG(monthly_asking_rent_inr) AS avg21 FROM rental_benchmark WHERE bhk=2 GROUP BY locality_key HAVING COUNT(*)>=30) SELECT r25.locality, r21.n21, ROUND(r21.avg21,0) AS avg_rent_2021, r25.n25, ROUND(r25.avg25,0) AS avg_rent_2025, ROUND(100.0*(r25.avg25-r21.avg21)/r21.avg21, 1) AS sample_diff_pct FROM r25 JOIN r21 ON r25.locality_key = r21.locality_key ORDER BY r25.n25 DESC LIMIT 12;

-- [Q75] (Rental Analysis) Budget 1 BHK options under ₹18,000/month by locality (rent_2025)
SELECT locality, COUNT(*) AS cnt, ROUND(AVG(monthly_asking_rent_inr),0) AS avg_rent FROM rental_listings WHERE bhk = 1 AND monthly_asking_rent_inr <= 18000 GROUP BY locality HAVING COUNT(*) >= 5 ORDER BY cnt DESC LIMIT 10;

-- [Q76] (MahaRERA Analysis) [Roadmap Q1] Talukas with most registered projects
SELECT taluka, COUNT(*) AS total_projects FROM rera_projects WHERE taluka IS NOT NULL GROUP BY taluka ORDER BY total_projects DESC;

-- [Q77] (MahaRERA Analysis) [Roadmap Q2] Count of projects by status (completed vs registered vs other)
SELECT status, COUNT(*) AS project_count, ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM rera_projects), 2) AS share_pct FROM rera_projects GROUP BY status ORDER BY project_count DESC;

-- [Q78] (MahaRERA Analysis) [Roadmap Q3] Top 15 promoters with most MahaRERA registrations
SELECT promoter_name, COUNT(*) AS total_projects, SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END) AS completed_projects FROM rera_projects WHERE promoter_name IS NOT NULL GROUP BY promoter_name ORDER BY total_projects DESC LIMIT 15;

-- [Q79] (MahaRERA Analysis) [Roadmap Q4] Project registrations by year
SELECT * FROM vw_rera_annual_registrations ORDER BY reg_year;

-- [Q80] (MahaRERA Analysis) [Roadmap Q5] Projects with extended proposed completion dates (count & top longest extensions)
SELECT rera_id, project_name, promoter_name, taluka, original_completion, proposed_completion, DATEDIFF(proposed_completion, original_completion) AS extension_days FROM rera_projects WHERE proposed_completion > original_completion ORDER BY extension_days DESC LIMIT 15;

-- [Q81] (MahaRERA Analysis) Overall extension rate across all MahaRERA projects with valid dates
SELECT COUNT(*) AS projects_with_dates, SUM(CASE WHEN proposed_completion > original_completion THEN 1 ELSE 0 END) AS extended_count, ROUND(100.0*SUM(CASE WHEN proposed_completion > original_completion THEN 1 ELSE 0 END)/COUNT(*), 2) AS extension_rate_pct FROM rera_projects WHERE original_completion IS NOT NULL AND proposed_completion IS NOT NULL;

-- [Q82] (MahaRERA Analysis) Project type breakdown across Pune district
SELECT project_type, COUNT(*) AS cnt, SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END) AS completed, ROUND(100.0*SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END)/COUNT(*),1) AS comp_pct FROM rera_projects GROUP BY project_type ORDER BY cnt DESC;

-- [Q83] (MahaRERA Analysis) Extension rate by project type
SELECT project_type, COUNT(*) AS cnt, SUM(CASE WHEN proposed_completion > original_completion THEN 1 ELSE 0 END) AS extended, ROUND(100.0*SUM(CASE WHEN proposed_completion > original_completion THEN 1 ELSE 0 END)/COUNT(*), 1) AS ext_rate_pct FROM rera_projects WHERE original_completion IS NOT NULL AND proposed_completion IS NOT NULL GROUP BY project_type ORDER BY ext_rate_pct DESC;

-- [Q84] (MahaRERA Analysis) Taluka-level pipeline & completion health (from analytical view)
SELECT * FROM vw_rera_taluka_pipeline ORDER BY total_projects DESC LIMIT 15;

-- [Q85] (MahaRERA Analysis) Average planned project duration (original_completion - registration_date) by project type
SELECT project_type, COUNT(*) AS cnt, ROUND(AVG(DATEDIFF(original_completion, registration_date))/365.25, 2) AS avg_planned_years FROM rera_projects WHERE registration_date IS NOT NULL AND original_completion IS NOT NULL AND original_completion > registration_date GROUP BY project_type ORDER BY avg_planned_years DESC;

-- [Q86] (MahaRERA Analysis) Average extension duration (days) among extended projects by taluka (n>=50)
SELECT taluka, COUNT(*) AS ext_cnt, ROUND(AVG(DATEDIFF(proposed_completion, original_completion)), 0) AS avg_ext_days FROM rera_projects WHERE proposed_completion > original_completion GROUP BY taluka HAVING COUNT(*) >= 50 ORDER BY avg_ext_days DESC;

-- [Q87] (MahaRERA Analysis) Top 10 Pune pincodes by active (registered) MahaRERA projects
SELECT pincode, COUNT(*) AS active_projects FROM rera_projects WHERE status = 'registered' AND pincode IS NOT NULL GROUP BY pincode ORDER BY active_projects DESC LIMIT 10;

-- [Q88] (MahaRERA Analysis) Projects with reported total_units: coverage and top largest projects
SELECT rera_id, project_name, promoter_name, taluka, total_units FROM rera_projects WHERE total_units IS NOT NULL ORDER BY total_units DESC LIMIT 10;

-- [Q89] (MahaRERA Analysis) Recent 2024–2026 registration surge by top 5 talukas
SELECT taluka, SUM(CASE WHEN SUBSTR(registration_date,1,4)='2024' THEN 1 ELSE 0 END) AS y2024, SUM(CASE WHEN SUBSTR(registration_date,1,4)='2025' THEN 1 ELSE 0 END) AS y2025, SUM(CASE WHEN SUBSTR(registration_date,1,4)='2026' THEN 1 ELSE 0 END) AS y2026 FROM rera_projects WHERE taluka IS NOT NULL GROUP BY taluka ORDER BY (y2024+y2025+y2026) DESC LIMIT 8;

-- [Q90] (MahaRERA Analysis) Completion rate by registration cohort year
SELECT SUBSTR(registration_date,1,4) AS reg_year, COUNT(*) AS total, SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END) AS completed, ROUND(100.0*SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END)/COUNT(*),1) AS comp_rate_pct FROM rera_projects WHERE registration_date IS NOT NULL GROUP BY reg_year ORDER BY reg_year;

-- [Q91] (Cross-Dataset & Geo) Indicative Gross Rental Yield by locality (from analytical view)
SELECT * FROM vw_locality_indicative_yield ORDER BY indicative_gross_yield_pct DESC LIMIT 15;

-- [Q92] (Cross-Dataset & Geo) Top 10 Pune pincodes combining MahaRERA density with GeoNames coordinates
SELECT * FROM vw_pincode_supply_coverage ORDER BY rera_project_count DESC LIMIT 10;

-- [Q93] (Cross-Dataset & Geo) Pune talukas by GeoNames postal place count and geographic centroid
SELECT taluka, COUNT(*) AS place_count, ROUND(AVG(latitude),4) AS centroid_lat, ROUND(AVG(longitude),4) AS centroid_lon FROM postal_places WHERE taluka IS NOT NULL GROUP BY taluka ORDER BY place_count DESC LIMIT 12;

-- [Q94] (Cross-Dataset & Geo) Compare sale_2026 vs sale_2025 average asking price on shared localities (n>=10 each)
WITH s26 AS (SELECT locality_key, locality, COUNT(*) AS n26, AVG(asking_price_inr) AS avg26 FROM sale_listings GROUP BY locality_key HAVING COUNT(*)>=10), s25 AS (SELECT locality_key, COUNT(*) AS n25, AVG(asking_price_inr) AS avg25 FROM sale_benchmark GROUP BY locality_key HAVING COUNT(*)>=10) SELECT s26.locality, s25.n25, ROUND(s25.avg25,0) AS avg_sale_2025, s26.n26, ROUND(s26.avg26,0) AS avg_sale_2026 FROM s26 JOIN s25 ON s26.locality_key = s25.locality_key ORDER BY s26.n26 DESC LIMIT 12;

-- [Q95] (Cross-Dataset & Geo) Pincodes in MahaRERA missing from GeoNames postal_places
SELECT r.pincode, COUNT(*) AS rera_cnt FROM rera_projects r LEFT JOIN postal_places p ON r.pincode = p.pincode WHERE r.pincode IS NOT NULL AND p.pincode IS NULL GROUP BY r.pincode ORDER BY rera_cnt DESC LIMIT 10;

-- [Q96] (Data Quality) Missingness audit on sale_listings key fields
SELECT COUNT(*) AS total_rows, SUM(CASE WHEN asking_price_inr IS NULL THEN 1 ELSE 0 END) AS miss_price, SUM(CASE WHEN carpet_sqft IS NULL THEN 1 ELSE 0 END) AS miss_carpet, SUM(CASE WHEN super_sqft IS NULL THEN 1 ELSE 0 END) AS miss_super, SUM(CASE WHEN locality_key IS NULL THEN 1 ELSE 0 END) AS miss_loc FROM sale_listings;

-- [Q97] (Data Quality) Missingness audit on rental_benchmark (2021) zero-area treatment
SELECT COUNT(*) AS total_rows, SUM(CASE WHEN area_sqft_unspecified IS NULL THEN 1 ELSE 0 END) AS null_area_rows, ROUND(100.0*SUM(CASE WHEN area_sqft_unspecified IS NULL THEN 1 ELSE 0 END)/COUNT(*),2) AS null_area_pct FROM rental_benchmark;

-- [Q98] (Data Quality) MahaRERA total_units and date completeness audit
SELECT COUNT(*) AS total_rows, SUM(CASE WHEN total_units IS NULL THEN 1 ELSE 0 END) AS miss_units, ROUND(100.0*SUM(CASE WHEN total_units IS NULL THEN 1 ELSE 0 END)/COUNT(*),2) AS miss_units_pct, SUM(CASE WHEN registration_date IS NULL THEN 1 ELSE 0 END) AS miss_reg_date FROM rera_projects;

-- [Q99] (Data Quality) Referential integrity check: orphan locality_keys across fact tables
SELECT 'sale_listings' AS tbl, COUNT(*) AS orphans FROM sale_listings s LEFT JOIN dim_locality d ON s.locality_key = d.locality_key WHERE s.locality_key IS NOT NULL AND d.locality_key IS NULL UNION ALL SELECT 'rental_listings', COUNT(*) FROM rental_listings r LEFT JOIN dim_locality d ON r.locality_key = d.locality_key WHERE r.locality_key IS NOT NULL AND d.locality_key IS NULL;

-- [Q100] (Data Quality) Extreme high-rent outliers (> ₹1,50,000/mo) in rental_listings
SELECT listing_id, locality, bhk, area_sqft_unspecified, monthly_asking_rent_inr, rent_per_sqft FROM rental_listings WHERE monthly_asking_rent_inr > 150000 ORDER BY monthly_asking_rent_inr DESC LIMIT 10;
