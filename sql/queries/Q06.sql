SET @target_visitor_id = 55; 

SELECT
  p.performance_id,
  COALESCE(a.artist_name, b.band_name) AS performer_name,
  AVG(r.interpretation_rating) AS avg_interpretation,
  AVG(r.sound_light_rating) AS avg_sound_light,
  AVG(r.stage_presence_rating) AS avg_stage_presence,
  AVG(r.organization_rating) AS avg_organization,
  AVG(r.overall_rating) AS avg_overall
FROM Review r
JOIN Ticket t ON r.ticket_id = t.ticket_id
JOIN Performance p ON r.performance_id = p.performance_id
LEFT JOIN Artist a ON p.artist_id = a.artist_id
LEFT JOIN Band b ON p.band_id = b.band_id
WHERE t.visitor_id = @target_visitor_id
GROUP BY p.performance_id, performer_name
ORDER BY avg_overall DESC;

