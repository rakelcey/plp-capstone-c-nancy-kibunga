
-- Query 1: Join agricultural and climate data
-- Purpose: Combine crop productivity records with climate observations
-- using country code and year.

SELECT
    a.country,
    a.crop,
    a.year,
    a.production_tonnes,
    a.yield_kg_per_ha,
    c.temperature,
    c.rainfall
FROM agriculture AS a
INNER JOIN climate AS c
    ON a.country_code = c.country_code
    AND a.year = c.year
LIMIT 10;


-- Query 2: Average crop yield by country
-- Purpose: Identify countries with at least 100 yield observations.

SELECT
    country,
    COUNT(yield_kg_per_ha) AS observation_count,
    ROUND(AVG(yield_kg_per_ha), 2) AS average_yield
FROM agriculture
WHERE yield_kg_per_ha IS NOT NULL
GROUP BY country
HAVING COUNT(yield_kg_per_ha) >= 100
ORDER BY average_yield DESC;


-- Query 3: Rank crops by average yield within each country
-- Purpose: Use a window function to rank crops within each country.

WITH crop_averages AS (
    SELECT
        country,
        crop,
        ROUND(AVG(yield_kg_per_ha), 2) AS average_yield
    FROM agriculture
    WHERE yield_kg_per_ha IS NOT NULL
    GROUP BY country, crop
)
SELECT
    country,
    crop,
    average_yield,
    RANK() OVER (
        PARTITION BY country
        ORDER BY average_yield DESC
    ) AS yield_rank
FROM crop_averages
ORDER BY country, yield_rank;


-- Query 4: Annual agricultural productivity trends
-- Purpose: Examine recorded production, harvested area and average yield
-- across the study period.

SELECT
    year,
    ROUND(SUM(production_tonnes), 2) AS recorded_production_tonnes,
    ROUND(SUM(area_harvested_ha), 2) AS recorded_area_ha,
    ROUND(AVG(yield_kg_per_ha), 2) AS average_yield_kg_per_ha
FROM agriculture
GROUP BY year
ORDER BY year;


-- Query 5: Top 10 crops by average yield
-- Purpose: Identify crops with the highest average yield,
-- considering only crops with at least 100 observations.

SELECT
    crop,
    COUNT(yield_kg_per_ha) AS observations,
    ROUND(AVG(yield_kg_per_ha), 2) AS average_yield
FROM agriculture
WHERE yield_kg_per_ha IS NOT NULL
GROUP BY crop
HAVING COUNT(yield_kg_per_ha) >= 100
ORDER BY average_yield DESC
LIMIT 10;

