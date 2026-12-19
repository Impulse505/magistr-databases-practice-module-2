-- Демонстрационная база demo-20250901-3m, схема bookings.
SET search_path = bookings, public;
SET TIME ZONE 'UTC';

-- 1. Аэропорты Москвы.
SELECT *
FROM airports_data
WHERE city ->> 'ru' = 'Москва';

-- 2. Модели Airbus по возрастанию дальности. В уроке Aerobus — опечатка.
SELECT *
FROM airplanes_data
WHERE model ->> 'en' LIKE 'Airbus%'
ORDER BY range;

-- 3. Выгрузка для автопроверки. Связь по route_no соответствует примеру курса.
SELECT r.route_no,
       r.departure_airport,
       r.arrival_airport,
       a.airport_name ->> 'ru' AS departure_airport_name,
       f.actual_arrival
FROM routes AS r
JOIN airports_data AS a ON a.airport_code = r.departure_airport
JOIN flights AS f ON f.route_no = r.route_no
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
