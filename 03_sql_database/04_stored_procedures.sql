-- HOMIGO Analytics 360: Stored Procedures & Query Optimization (MySQL 8.0)
DELIMITER //

CREATE PROCEDURE sp_get_locality_profile(IN p_locality_key VARCHAR(128))
BEGIN
    SELECT 'sale_2026' AS dataset, COUNT(*) AS listings, ROUND(AVG(asking_price_inr),0) AS avg_value
    FROM sale_listings WHERE locality_key = p_locality_key
    UNION ALL
    SELECT 'sale_2025', COUNT(*), ROUND(AVG(asking_price_inr),0)
    FROM sale_benchmark WHERE locality_key = p_locality_key
    UNION ALL
    SELECT 'rent_2025', COUNT(*), ROUND(AVG(monthly_asking_rent_inr),0)
    FROM rental_listings WHERE locality_key = p_locality_key
    UNION ALL
    SELECT 'rent_2021', COUNT(*), ROUND(AVG(monthly_asking_rent_inr),0)
    FROM rental_benchmark WHERE locality_key = p_locality_key;
END //

CREATE PROCEDURE sp_get_taluka_rera_health(IN p_taluka VARCHAR(128))
BEGIN
    SELECT
        taluka,
        COUNT(*) AS total_projects,
        SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed_projects,
        SUM(CASE WHEN proposed_completion > original_completion THEN 1 ELSE 0 END) AS extended_projects,
        ROUND(AVG(DATEDIFF(proposed_completion, original_completion)), 1) AS avg_extension_days
    FROM rera_projects
    WHERE taluka = p_taluka
    GROUP BY taluka;
END //

DELIMITER ;

-- Query Optimization Example using EXPLAIN
-- Verify composite index usage on rental_listings(bhk, furnishing):
EXPLAIN SELECT bhk, furnishing, COUNT(*) AS cnt, AVG(monthly_asking_rent_inr) AS avg_rent
FROM rental_listings
WHERE bhk = 2 AND furnishing = 'Furnished'
GROUP BY bhk, furnishing;
