SELECT * FROM airlines;
SELECT * FROM airports WHERE airport_name LIKE 'S%';

SELECT airline_name, COUNT(*) AS total_flights
FROM flights
JOIN airlines USING (airline_code)
GROUP BY airline_name;
