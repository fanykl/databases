WITH ArtistPerformances AS (
  SELECT a.artist_id AS performer_id, a.artist_name AS performer_name, 'Artist' AS performer_type,
         COUNT(p.performance_id) AS total_performances
  FROM Artist a
  JOIN Performance p ON p.artist_id = a.artist_id
  GROUP BY a.artist_id, a.artist_name

  UNION ALL

  SELECT b.band_id AS performer_id, b.band_name AS performer_name, 'Band' AS performer_type,
         COUNT(p.performance_id) AS total_performances
  FROM Band b
  JOIN Performance p ON p.band_id = b.band_id
  GROUP BY b.band_id, b.band_name
),

MaxPerf AS (
  SELECT MAX(total_performances) AS max_perf
  FROM ArtistPerformances
)

SELECT ap.*, mp.max_perf
FROM ArtistPerformances ap
JOIN MaxPerf mp ON 1=1
WHERE ap.total_performances <= mp.max_perf - 5
ORDER BY ap.total_performances DESC;
