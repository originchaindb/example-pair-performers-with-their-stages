-- Pair performers with their stages
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.slots (id TEXT PRIMARY KEY, stage TEXT, minute BIGINT);

INSERT INTO unishop.slots VALUES ('Jazz', 'Lawn', 15), ('Folk', 'Lawn', 45), ('Solo', 'Loft', 15);

SELECT id, stage
FROM unishop.slots
ORDER BY stage, id;

SELECT a.id, b.id
FROM unishop.slots a
JOIN unishop.slots b ON a.minute = b.minute
WHERE a.id = 'Jazz'
AND a.id <> b.id;
