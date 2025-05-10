-- Νέοι solo καλλιτέχνες
SELECT 
  a.artist_id AS performer_id,
  a.artist_name AS performer_name,
  'Artist' AS performer_type,
  COUNT(*) AS total_performances
FROM Artist a
JOIN Performance p ON p.artist_id = a.artist_id
WHERE a.artist_birthdate IS NOT NULL
  AND TIMESTAMPDIFF(YEAR, a.artist_birthdate, CURDATE()) < 30
GROUP BY performer_id, performer_name

UNION ALL

-- Νέα συγκροτήματα
SELECT 
  b.band_id AS performer_id,
  b.band_name AS performer_name,
  'Band' AS performer_type,
  COUNT(*) AS total_performances
FROM Band b
JOIN Performance p ON p.band_id = b.band_id
WHERE b.band_formation_date IS NOT NULL
  AND TIMESTAMPDIFF(YEAR, b.band_formation_date, CURDATE()) < 30
GROUP BY performer_id, performer_name

ORDER BY total_performances DESC
LIMIT 3;

