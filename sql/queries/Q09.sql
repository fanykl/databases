WITH Attendances AS (
  SELECT
    t.visitor_id,
    YEAR(e.event_date) AS event_year,
    COUNT(DISTINCT e.event_id) AS total_events
  FROM Ticket t
  JOIN Event e ON t.event_id = e.event_id
  WHERE t.ticket_state = 'used'
  GROUP BY t.visitor_id, event_year
  HAVING total_events >= 3
),
Duplicates AS (
  SELECT
    event_year,
    total_events,
    COUNT(*) AS visitor_count
  FROM Attendances
  GROUP BY event_year, total_events
  HAVING COUNT(*) > 1
)
SELECT a.*
FROM Attendances a
JOIN Duplicates d
  ON a.event_year = d.event_year AND a.total_events = d.total_events
ORDER BY a.event_year, a.total_events, a.visitor_id;
