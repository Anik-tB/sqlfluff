-- Skip the first two rows.
SELECT name, age FROM person ORDER BY name OFFSET 2;

-- Skip the first two rows and returns the next three rows.
SELECT name, age FROM person ORDER BY name LIMIT 3 OFFSET 2;

-- A function expression as an input to OFFSET.
SELECT name, age FROM person ORDER BY name OFFSET length('SPARK');

SELECT name FROM person LIMIT ALL OFFSET 2;

-- OFFSET after each of the other clauses
SELECT name FROM person OFFSET 2;

SELECT name FROM person AS p OFFSET 2;

SELECT name FROM person WHERE age > 18 OFFSET 2;

SELECT age FROM person GROUP BY age OFFSET 2;

SELECT age FROM person GROUP BY age HAVING count(*) > 1 OFFSET 2;

SELECT name FROM person WHERE EXISTS (SELECT * FROM visit LIMIT 1 OFFSET 2);

SELECT name FROM person UNION ALL SELECT name FROM visitor LIMIT 3 OFFSET 2;

SELECT name FROM person UNION ALL SELECT name FROM visitor ORDER BY name OFFSET 2;

FROM person |> ORDER BY name |> LIMIT 3 OFFSET 2;

FROM person |> OFFSET 2;

-- OFFSET is not reserved, so it can be the name of a column
SELECT partition, offset FROM events WHERE offset > 5 ORDER BY partition, offset;

SELECT offset FROM events WHERE offset - 1 > 5 AND offset IN (7, 8);

SELECT max(value) FROM events GROUP BY offset HAVING offset BETWEEN 1 AND 5;

SELECT events.offset FROM events WHERE offset IS NOT NULL ORDER BY offset DESC LIMIT 5;
