SELECT 
  f.festival_id,
  f.name,
  f.festival_year,
  ROUND(AVG(s.employee_experience_level), 2) AS avg_experience
FROM Staff s
JOIN Event e ON s.event_id = e.event_id
JOIN Stage st ON e.stage_id = st.stage_id
JOIN Festival f ON st.festival_id = f.festival_id
WHERE s.employee_role = 'technical'
GROUP BY f.festival_id, f.name, f.festival_year
ORDER BY avg_experience ASC
LIMIT 1;
