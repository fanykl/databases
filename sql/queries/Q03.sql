SELECT 
  COALESCE(a.artist_name, b.band_name) AS performer_name,
  f.festival_year,
  COUNT(*) AS warmup_count
FROM Performance p
JOIN Event e ON p.event_id = e.event_id
JOIN Stage s ON e.stage_id = s.stage_id
JOIN Festival f ON s.festival_id = f.festival_id
LEFT JOIN Artist a ON p.artist_id = a.artist_id
LEFT JOIN Band b ON p.band_id = b.band_id
WHERE p.performance_type = 'warm-up'
GROUP BY performer_name, f.festival_year
HAVING COUNT(*) > 2
ORDER BY warmup_count DESC;
