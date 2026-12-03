SELECT 
b.position,
b.length,
CASE 
    WHEN b.length < 15 THEN 50
    WHEN b.length < 20 THEN 30
    WHEN b.length < 25 THEN 20 
    ELSE 50 END AS angle,
CASE 
    WHEN c.size = 1 THEN 1
    WHEN c.size = 2 THEN 3 
    ELSE 5 END AS size,
c.thickness,
COALESCE(LAG(b.position) OVER (ORDER BY c.thickness), 0) AS position
FROM branches b
JOIN crystals c ON b.branch_id = c.branch_id
ORDER BY position, b.length DESC;
