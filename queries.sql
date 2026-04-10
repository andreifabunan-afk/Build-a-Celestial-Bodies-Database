-- Example queries for the Universe database

-- List all galaxies
SELECT * FROM galaxy;

-- List all stars in the Milky Way
SELECT s.name, s.temperature, s.mass
FROM star s
JOIN galaxy g ON s.galaxy_id = g.galaxy_id
WHERE g.name = 'Milky Way';

-- List planets with life
SELECT p.name, s.name as star_name
FROM planet p
JOIN star s ON p.star_id = s.star_id
WHERE p.has_life = TRUE;

-- Count moons per planet
SELECT p.name as planet_name, COUNT(m.moon_id) as moon_count
FROM planet p
LEFT JOIN moon m ON p.planet_id = m.planet_id
GROUP BY p.planet_id, p.name
ORDER BY moon_count DESC;

-- List gas giant planets
SELECT p.name, pt.name as type
FROM planet p
JOIN planet_type pt ON p.planet_type_id = pt.planet_type_id
WHERE pt.name = 'Gas Giant';

-- Find the oldest galaxy
SELECT name, age_in_millions_of_years
FROM galaxy
ORDER BY age_in_millions_of_years DESC
LIMIT 1;

-- List moons with atmosphere
SELECT m.name, p.name as planet_name
FROM moon m
JOIN planet p ON m.planet_id = p.planet_id
WHERE m.has_atmosphere = TRUE;