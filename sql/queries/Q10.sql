WITH GenrePairs AS (
  -- Ζεύγη ειδών ανά Artist
  SELECT 
    ag1.artist_id,
    NULL AS band_id,
    LEAST(g1.genre_name, g2.genre_name) AS genre1,
    GREATEST(g1.genre_name, g2.genre_name) AS genre2
  FROM Artist_Genre ag1
  JOIN Genre g1 ON ag1.genre_id = g1.genre_id
  JOIN Artist_Genre ag2 ON ag1.artist_id = ag2.artist_id AND ag1.genre_id < ag2.genre_id
  JOIN Genre g2 ON ag2.genre_id = g2.genre_id

  UNION ALL

  -- Ζεύγη ειδών ανά Band
  SELECT 
    NULL AS artist_id,
    bg1.band_id,
    LEAST(g1.genre_name, g2.genre_name) AS genre1,
    GREATEST(g1.genre_name, g2.genre_name) AS genre2
  FROM Band_Genre bg1
  JOIN Genre g1 ON bg1.genre_id = g1.genre_id
  JOIN Band_Genre bg2 ON bg1.band_id = bg2.band_id AND bg1.genre_id < bg2.genre_id
  JOIN Genre g2 ON bg2.genre_id = g2.genre_id
),

PerformersInFestivals AS (
  SELECT DISTINCT p.artist_id, p.band_id
FROM Performance p
JOIN Event e ON p.event_id = e.event_id
JOIN Stage s ON e.stage_id = s.stage_id
JOIN Festival f ON s.festival_id = f.festival_id
),

JoinedData AS (
  SELECT gp.genre1, gp.genre2
  FROM GenrePairs gp
  JOIN PerformersInFestivals pf 
    ON (gp.artist_id = pf.artist_id AND gp.artist_id IS NOT NULL)
    OR (gp.band_id = pf.band_id AND gp.band_id IS NOT NULL)
)

SELECT genre1, genre2, COUNT(*) AS appearances
FROM JoinedData
GROUP BY genre1, genre2
ORDER BY appearances DESC
LIMIT 3;
