SET @target_artist_id = NULL;
SET @target_band_id = 9;

SELECT
  a.artist_name AS performer_name,
  'Artist' AS performer_type,
  ROUND(AVG(r.interpretation_rating), 2) AS avg_interpretation,
  ROUND(AVG(r.overall_rating), 2) AS avg_overall
FROM Performance p
JOIN Artist a ON p.artist_id = a.artist_id
JOIN Review r ON r.performance_id = p.performance_id
WHERE a.artist_id = @target_artist_id
GROUP BY a.artist_name

UNION ALL

SELECT
  b.band_name AS performer_name,
  'Band' AS performer_type,
  ROUND(AVG(r.interpretation_rating), 2),
  ROUND(AVG(r.overall_rating), 2)
FROM Performance p
JOIN Band b ON p.band_id = b.band_id
JOIN Review r ON r.performance_id = p.performance_id
WHERE b.band_id = @target_band_id
GROUP BY b.band_name;

