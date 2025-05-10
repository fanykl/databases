-- Ορισμός ημερομηνίας
SET @target_date = '2023-08-15';

-- Ερώτημα
SELECT s.*
FROM Staff s
WHERE s.employee_role = 'support'
  AND s.employee_id NOT IN (
    SELECT sf.employee_id
    FROM Staff sf
    JOIN Event e ON sf.event_id = e.event_id
    WHERE e.event_date = @target_date
      AND sf.employee_role = 'support'
  );
