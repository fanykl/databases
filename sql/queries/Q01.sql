
SELECT 
  f.festival_year,
  t.ticket_payment_method,
  SUM(t.ticket_price) AS total_revenue
FROM Ticket t
JOIN Event e ON t.event_id = e.event_id
JOIN Stage s ON e.stage_id = s.stage_id
JOIN Festival f ON s.festival_id = f.festival_id
GROUP BY f.festival_year, t.ticket_payment_method
ORDER BY f.festival_year, t.ticket_payment_method;
