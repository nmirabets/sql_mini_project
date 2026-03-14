USE titanic_db;

-- =============================================================================
-- 1. Survival rate by ticket class
--    Which class had the highest survival rate?
-- =============================================================================
SELECT
    tc.class_name,
    COUNT(*) AS total_passengers,
    SUM(p.survived) AS survivors,
    ROUND(AVG(p.survived) * 100, 1) AS survival_rate_pct
FROM passengers p
JOIN ticket_class tc ON p.class_id = tc.class_id
GROUP BY tc.class_name
ORDER BY survival_rate_pct DESC;

-- =============================================================================
-- 2. Survival rate by embarkation port
--    Did the port of embarkation influence survival?
-- =============================================================================
SELECT
    pt.port_name,
    COUNT(*) AS total_passengers,
    SUM(p.survived) AS survivors,
    ROUND(AVG(p.survived) * 100, 1) AS survival_rate_pct
FROM passengers p
JOIN port pt ON p.port_id = pt.port_id
GROUP BY pt.port_name
ORDER BY survival_rate_pct DESC;

-- =============================================================================
-- 3. Survival rate by sex and ticket class
--    How did gender interact with class to affect survival?
-- =============================================================================
SELECT
    p.sex,
    tc.class_name,
    COUNT(*) AS total_passengers,
    SUM(p.survived) AS survivors,
    ROUND(AVG(p.survived) * 100, 1) AS survival_rate_pct
FROM passengers p
JOIN ticket_class tc ON p.class_id = tc.class_id
GROUP BY p.sex, tc.class_name
ORDER BY p.sex, survival_rate_pct DESC;

-- =============================================================================
-- 4. Age group survival analysis
--    Which age groups were most likely to survive?
-- =============================================================================
SELECT
    CASE
        WHEN p.age < 12 THEN 'Child (0-11)'
        WHEN p.age < 18 THEN 'Teen (12-17)'
        WHEN p.age < 35 THEN 'Young Adult (18-34)'
        WHEN p.age < 55 THEN 'Middle Aged (35-54)'
        ELSE 'Senior (55+)'
    END AS age_group,
    COUNT(*) AS total_passengers,
    SUM(p.survived) AS survivors,
    ROUND(AVG(p.survived) * 100, 1) AS survival_rate_pct,
    ROUND(AVG(p.age), 1) AS avg_age
FROM passengers p
GROUP BY age_group
ORDER BY survival_rate_pct DESC;

-- =============================================================================
-- 5. Family size vs. survival
--    Did traveling with family improve chances of survival?
-- =============================================================================
SELECT
    (p.sib_sp + p.parch) AS family_size,
    COUNT(*) AS total_passengers,
    SUM(p.survived) AS survivors,
    ROUND(AVG(p.survived) * 100, 1) AS survival_rate_pct
FROM passengers p
GROUP BY family_size
ORDER BY family_size;

-- =============================================================================
-- 6. Average fare by class and port
--    How did fares vary across classes and embarkation ports?
-- =============================================================================
SELECT
    tc.class_name,
    pt.port_name,
    COUNT(*) AS total_passengers,
    ROUND(AVG(p.fare), 2) AS avg_fare,
    ROUND(MIN(p.fare), 2) AS min_fare,
    ROUND(MAX(p.fare), 2) AS max_fare
FROM passengers p
JOIN ticket_class tc ON p.class_id = tc.class_id
JOIN port pt ON p.port_id = pt.port_id
GROUP BY tc.class_name, pt.port_name
ORDER BY tc.class_name, avg_fare DESC;

-- =============================================================================
-- 7. Top 10 highest-fare passengers
--    Who paid the most, and did wealth correlate with survival?
-- =============================================================================
SELECT
    p.passenger_id,
    p.name,
    tc.class_name,
    pt.port_name,
    p.fare,
    CASE WHEN p.survived = 1 THEN 'Yes' ELSE 'No' END AS survived
FROM passengers p
JOIN ticket_class tc ON p.class_id = tc.class_id
JOIN port pt ON p.port_id = pt.port_id
ORDER BY p.fare DESC
LIMIT 10;

-- =============================================================================
-- 8. Solo travelers vs. family travelers — survival comparison
--    Were solo passengers less likely to survive than those with family?
-- =============================================================================
SELECT
    CASE
        WHEN (p.sib_sp + p.parch) = 0 THEN 'Solo'
        ELSE 'With Family'
    END AS travel_type,
    COUNT(*) AS total_passengers,
    SUM(p.survived) AS survivors,
    ROUND(AVG(p.survived) * 100, 1) AS survival_rate_pct,
    ROUND(AVG(p.fare), 2) AS avg_fare
FROM passengers p
GROUP BY travel_type
ORDER BY survival_rate_pct DESC;
