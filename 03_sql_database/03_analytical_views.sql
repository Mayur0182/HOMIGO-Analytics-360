-- HOMIGO Analytics 360: Analytical Views (MySQL 8.0 & SQLite compatible)

CREATE VIEW vw_locality_sale_summary AS
SELECT
    dl.locality_key,
    dl.locality_name,
    COUNT(sl.listing_id) AS sale_2026_count,
    ROUND(AVG(sl.asking_price_inr), 0) AS avg_sale_price_2026,
    ROUND(AVG(sl.asking_price_per_carpet_sqft), 0) AS avg_price_per_carpet_sqft
FROM dim_locality dl
JOIN sale_listings sl ON dl.locality_key = sl.locality_key
WHERE sl.asking_price_inr IS NOT NULL
GROUP BY dl.locality_key, dl.locality_name;

CREATE VIEW vw_locality_rental_summary AS
SELECT
    dl.locality_key,
    dl.locality_name,
    COUNT(rl.listing_id) AS rent_2025_count,
    ROUND(AVG(rl.monthly_asking_rent_inr), 0) AS avg_monthly_rent_2025,
    ROUND(AVG(rl.rent_per_sqft), 2) AS avg_rent_per_sqft_2025
FROM dim_locality dl
JOIN rental_listings rl ON dl.locality_key = rl.locality_key
WHERE rl.monthly_asking_rent_inr IS NOT NULL
GROUP BY dl.locality_key, dl.locality_name;

CREATE VIEW vw_locality_indicative_yield AS
SELECT
    s.locality_key,
    s.locality_name,
    s.sale_2026_count,
    r.rent_2025_count,
    s.avg_sale_price_2026,
    r.avg_monthly_rent_2025,
    ROUND((r.avg_monthly_rent_2025 * 12.0 / s.avg_sale_price_2026) * 100.0, 2) AS indicative_gross_yield_pct
FROM vw_locality_sale_summary s
JOIN vw_locality_rental_summary r ON s.locality_key = r.locality_key
WHERE s.sale_2026_count >= 5 AND r.rent_2025_count >= 5 AND s.avg_sale_price_2026 > 0;

CREATE VIEW vw_rera_taluka_pipeline AS
SELECT
    taluka,
    COUNT(*) AS total_projects,
    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed_projects,
    SUM(CASE WHEN status = 'registered' THEN 1 ELSE 0 END) AS registered_projects,
    ROUND(100.0 * SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) / COUNT(*), 2) AS completion_rate_pct,
    SUM(CASE WHEN proposed_completion > original_completion THEN 1 ELSE 0 END) AS extended_projects
FROM rera_projects
WHERE taluka IS NOT NULL
GROUP BY taluka;

CREATE VIEW vw_rera_annual_registrations AS
SELECT
    SUBSTR(registration_date, 1, 4) AS reg_year,
    COUNT(*) AS project_count,
    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed_count,
    SUM(CASE WHEN proposed_completion > original_completion THEN 1 ELSE 0 END) AS extended_count
FROM rera_projects
WHERE registration_date IS NOT NULL AND LENGTH(registration_date) >= 4
GROUP BY SUBSTR(registration_date, 1, 4);

CREATE VIEW vw_pincode_supply_coverage AS
SELECT
    dp.pincode,
    dp.postal_place_count,
    dp.rera_project_count,
    ROUND(AVG(pp.latitude), 4) AS avg_lat,
    ROUND(AVG(pp.longitude), 4) AS avg_lon
FROM dim_pincode dp
LEFT JOIN postal_places pp ON dp.pincode = pp.pincode
GROUP BY dp.pincode, dp.postal_place_count, dp.rera_project_count;
