WITH GenreYearCounts AS (
  SELECT 
    g.genre_name,
    YEAR(e.event_date) AS year,
    COUNT(*) AS performance_count
  FROM Performance p
  JOIN Event e ON p.event_id = e.event_id
  LEFT JOIN Artist a ON p.artist_id = a.artist_id
  LEFT JOIN Artist_Genre ag ON a.artist_id = ag.artist_id
  LEFT JOIN Band b ON p.band_id = b.band_id
  LEFT JOIN Band_Genre bg ON b.band_id = bg.band_id
  LEFT JOIN Genre g ON g.genre_id = COALESCE(ag.genre_id, bg.genre_id)
  WHERE g.genre_name IS NOT NULL
  GROUP BY g.genre_name, YEAR(e.event_date)
  HAVING COUNT(*) >= 3
),

GenrePairs AS (
  SELECT 
    g1.genre_name,
    g1.year AS year1,
    g2.year AS year2,
    g1.performance_count
  FROM GenreYearCounts g1
  JOIN GenreYearCounts g2 
    ON g1.genre_name = g2.genre_name
    AND g2.year = g1.year + 1
    AND g1.performance_count = g2.performance_count
)

SELECT genre_name, year1, year2, performance_count
FROM GenrePairs
ORDER BY genre_name, year1;

