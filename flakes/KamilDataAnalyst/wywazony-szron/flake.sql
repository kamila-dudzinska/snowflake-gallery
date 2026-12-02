WITH polaczone AS (
    SELECT
        b.position,
        b.length * 1.25 AS length,
        b.angle,
        c.thickness,
        c.size
    FROM branches b
    JOIN crystals c
      ON b.branch_id = c.branch_id

    UNION ALL

    SELECT
        c.position,
        c.length,
        c.angle,
        c.thickness,
        c.size
    FROM crystal c
    WHERE c.position > 20
      AND NOT (c.position BETWEEN 50 AND 80 AND c.length < 25)
)
SELECT
    position,
    length,
    angle,
    CASE
        WHEN length > 40 THEN thickness * 1.3
        ELSE thickness * 0.85
    END AS thickness,
    CASE
        WHEN position > 80 THEN size * 1.5
        ELSE size
    END AS size
FROM polaczone;
