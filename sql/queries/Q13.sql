WITH ArtistContinents AS (
  SELECT 
    a.artist_id AS performer_id,
    a.artist_name AS performer_name,
    'Artist' AS performer_type,
    l.continent
  FROM Performance p
  JOIN Artist a ON p.artist_id = a.artist_id
  JOIN Event e ON p.event_id = e.event_id
  JOIN Stage s ON e.stage_id = s.stage_id
  JOIN Festival f ON s.festival_id = f.festival_id
  JOIN Location l ON f.location_id = l.location_id
  WHERE a.artist_id IS NOT NULL

  UNION ALL

  SELECT 
    b.band_id AS performer_id,
    b.band_name AS performer_name,
    'Band' AS performer_type,
    l.continent
  FROM Performance p
  JOIN Band b ON p.band_id = b.band_id
  JOIN Event e ON p.event_id = e.event_id
  JOIN Stage s ON e.stage_id = s.stage_id
  JOIN Festival f ON s.festival_id = f.festival_id
  JOIN Location l ON f.location_id = l.location_id
  WHERE b.band_id IS NOT NULL
)

SELECT 
  performer_id,
  performer_name,
  performer_type,
  COUNT(DISTINCT continent) AS continents_participated
FROM ArtistContinents
GROUP BY performer_id, performer_name, performer_type
HAVING COUNT(DISTINCT continent) >= 3
ORDER BY continents_participated DESC;
