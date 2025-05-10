SELECT 
  e.event_date,
  SUM(CASE WHEN sf.employee_role = 'security' THEN 1 ELSE 0 END) AS security_staff,
  SUM(CASE WHEN sf.employee_role = 'support' THEN 1 ELSE 0 END) AS support_staff,
  SUM(CASE WHEN sf.employee_role = 'technical' THEN 1 ELSE 0 END) AS technical_staff
FROM Staff sf
JOIN Event e ON sf.event_id = e.event_id
GROUP BY e.event_date
ORDER BY e.event_date;

