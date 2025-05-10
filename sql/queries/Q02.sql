-- Ορισμός παραμέτρων
SET @target_genre = 'Rock';
SET @target_year = 2023;

-- Q02: Εμφάνιση συμμετοχής καλλιτεχνών (solo και συγκροτημάτων) σε φεστιβάλ συγκεκριμένου έτους

-- Solo καλλιτέχνες
SELECT
  a.artist_id AS performer_id,
  a.artist_name AS performer_name,
  g.genre_name,
  'Artist' AS performer_type,
  IF(
    COUNT(DISTINCT CASE WHEN f.festival_year = @target_year THEN p.performance_id END) > 0,
    'Yes', 'No'
  ) AS participated_in_festival
FROM Artist a
JOIN Artist_Genre ag ON a.artist_id = ag.artist_id
JOIN Genre g ON ag.genre_id = g.genre_id
LEFT JOIN Performance p ON p.artist_id = a.artist_id
LEFT JOIN Event e ON p.event_id = e.event_id
LEFT JOIN Stage s ON e.stage_id = s.stage_id
LEFT JOIN Festival f ON s.festival_id = f.festival_id
WHERE g.genre_name = @target_genre
GROUP BY performer_id, performer_name, g.genre_name

UNION ALL

-- Συγκροτήματα
SELECT
  b.band_id AS performer_id,
  b.band_name AS performer_name,
  g.genre_name,
  'Band' AS performer_type,
  IF(
    COUNT(DISTINCT CASE WHEN f.festival_year = @target_year THEN p.performance_id END) > 0,
    'Yes', 'No'
  ) AS participated_in_festival
FROM Band b
JOIN Band_Genre bg ON b.band_id = bg.band_id
JOIN Genre g ON bg.genre_id = g.genre_id
LEFT JOIN Performance p ON p.band_id = b.band_id
LEFT JOIN Event e ON p.event_id = e.event_id
LEFT JOIN Stage s ON e.stage_id = s.stage_id
LEFT JOIN Festival f ON s.festival_id = f.festival_id
WHERE g.genre_name = @target_genre
GROUP BY performer_id, performer_name, g.genre_name

ORDER BY performer_type, performer_name;
