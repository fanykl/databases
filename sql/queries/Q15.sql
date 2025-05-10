SELECT 
  v.visitor_id,
  v.visitor_first_name,
  v.visitor_last_name,
  COALESCE(a.artist_name, b.band_name) AS performer_name,
  SUM(r.interpretation_rating + r.overall_rating) AS total_score
FROM Review r
JOIN Ticket t ON r.ticket_id = t.ticket_id
JOIN Visitor v ON t.visitor_id = v.visitor_id
JOIN Performance p ON r.performance_id = p.performance_id
LEFT JOIN Artist a ON p.artist_id = a.artist_id
LEFT JOIN Band b ON p.band_id = b.band_id
GROUP BY v.visitor_id, performer_name
ORDER BY total_score DESC
LIMIT 5;

UPDATE Ticket t
JOIN Event e ON t.event_id = e.event_id
SET t.ticket_purchase_date = DATE_SUB(e.event_date, INTERVAL FLOOR(1 + RAND()*5) DAY)
