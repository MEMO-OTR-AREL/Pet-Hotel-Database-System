USE pet_hotel;
GO

-- 1. List all owners
SELECT * FROM owner;

-- 2. List pets of a specific owner
SELECT * FROM pet
WHERE owner_id = 1;

-- 3. Owner and pet details
SELECT
    o.first_name,
    o.last_name,
    p.name AS pet_name,
    s.species_name,
    b.breed_name
FROM owner o
JOIN pet p ON o.owner_id = p.owner_id
JOIN species s ON p.species_id = s.species_id
JOIN breed b ON p.breed_id = b.breed_id;

-- 4. Reservations by check-in date
SELECT *
FROM reservation
ORDER BY check_in_date ASC;

-- 5. Reservation count by room
SELECT
    room_id,
    COUNT(reservation_id) AS reservation_count
FROM reservation
GROUP BY room_id
ORDER BY room_id;

-- 6. Total payments
SELECT SUM(amount) AS total_payments
FROM payment;

-- 7. Average room price
SELECT AVG(price_per_night) AS average_room_price
FROM room;

-- 8. Most used services
SELECT
    s.service_name,
    SUM(rs.quantity) AS total_usage
FROM reservation_service rs
JOIN service s ON rs.service_id = s.service_id
GROUP BY s.service_id, s.service_name
ORDER BY total_usage DESC;

-- 9. Reservation details
SELECT
    r.reservation_id,
    p.name AS pet_name,
    rm.room_number,
    r.check_in_date,
    r.check_out_date,
    r.status
FROM reservation r
JOIN pet p ON r.pet_id = p.pet_id
JOIN room rm ON r.room_id = rm.room_id
ORDER BY r.check_in_date;

-- 10. Available rooms on a specific date
SELECT *
FROM room
WHERE room_id NOT IN (
    SELECT room_id
    FROM reservation
    WHERE '2026-11-08' >= check_in_date
      AND '2026-11-08' < check_out_date
      AND status IN ('Confirmed', 'Checked In')
);

-- 11. Owner count by city
SELECT
    city,
    COUNT(*) AS owner_count
FROM owner
WHERE city IS NOT NULL
GROUP BY city
ORDER BY owner_count DESC;

-- 12. Owner count by district
SELECT
    city,
    district,
    COUNT(*) AS owner_count
FROM owner
WHERE district IS NOT NULL
GROUP BY city, district
ORDER BY owner_count DESC;

-- 13. Owner count by neighborhood
SELECT
    city,
    district,
    neighborhood,
    COUNT(*) AS owner_count
FROM owner
WHERE neighborhood IS NOT NULL
GROUP BY city, district, neighborhood
ORDER BY owner_count DESC;

-- 14. Owner age groups
WITH owner_ages AS (
    SELECT
        DATEDIFF(YEAR, birth_date, GETDATE()) -
        CASE
            WHEN DATEADD(YEAR,
                DATEDIFF(YEAR, birth_date, GETDATE()),
                birth_date) > GETDATE()
            THEN 1 ELSE 0
        END AS age
    FROM owner
    WHERE birth_date IS NOT NULL
),
age_groups AS (
    SELECT
        CASE
            WHEN age < 18 THEN 'Under 18'
            WHEN age <= 25 THEN '18-25'
            WHEN age <= 35 THEN '26-35'
            WHEN age <= 50 THEN '36-50'
            ELSE '51+'
        END AS age_group
    FROM owner_ages
)
SELECT age_group, COUNT(*) AS owner_count
FROM age_groups
GROUP BY age_group
ORDER BY owner_count DESC;

-- 15. Pet count by species
SELECT
    s.species_name,
    COUNT(p.pet_id) AS pet_count
FROM species s
LEFT JOIN pet p ON s.species_id = p.species_id
GROUP BY s.species_name
ORDER BY pet_count DESC;

-- 16. Pet count by breed
SELECT
    s.species_name,
    b.breed_name,
    COUNT(p.pet_id) AS pet_count
FROM breed b
JOIN species s ON b.species_id = s.species_id
LEFT JOIN pet p ON b.breed_id = p.breed_id
GROUP BY s.species_name, b.breed_name
ORDER BY pet_count DESC;

-- 17. Pet count by gender
SELECT
    gender,
    COUNT(*) AS pet_count
FROM pet
GROUP BY gender;

-- 18. Average pet weight by species
SELECT
    s.species_name,
    AVG(p.weight) AS average_weight
FROM pet p
JOIN species s ON p.species_id = s.species_id
GROUP BY s.species_name;

-- 19. Average pet age by species
WITH pet_ages AS (
    SELECT
        species_id,
        DATEDIFF(YEAR, birth_date,
            COALESCE(death_date, CAST(GETDATE() AS DATE))) -
        CASE
            WHEN DATEADD(YEAR,
                DATEDIFF(YEAR, birth_date,
                    COALESCE(death_date, CAST(GETDATE() AS DATE))),
                birth_date)
                > COALESCE(death_date, CAST(GETDATE() AS DATE))
            THEN 1 ELSE 0
        END AS age
    FROM pet
    WHERE birth_date IS NOT NULL
)
SELECT
    s.species_name,
    AVG(CAST(p.age AS DECIMAL(10,2))) AS average_age
FROM pet_ages p
JOIN species s ON p.species_id = s.species_id
GROUP BY s.species_name;

-- 20. Living and deceased pets
SELECT
    CASE
        WHEN death_date IS NULL THEN 'Alive'
        ELSE 'Deceased'
    END AS life_status,
    COUNT(*) AS pet_count
FROM pet
GROUP BY
    CASE
        WHEN death_date IS NULL THEN 'Alive'
        ELSE 'Deceased'
    END;

-- 21. Vaccination count by vaccine
SELECT
    vaccine_name,
    COUNT(*) AS vaccination_count
FROM vaccination
GROUP BY vaccine_name
ORDER BY vaccination_count DESC;

-- 22. Overdue vaccinations
SELECT
    p.name AS pet_name,
    v.vaccine_name,
    v.next_dose_date
FROM vaccination v
JOIN pet p ON v.pet_id = p.pet_id
WHERE v.next_dose_date < CAST(GETDATE() AS DATE)
  AND p.death_date IS NULL
  AND NOT EXISTS (
      SELECT 1
      FROM vaccination newer
      WHERE newer.pet_id = v.pet_id
        AND newer.vaccine_name = v.vaccine_name
        AND newer.vaccination_date > v.vaccination_date
  )
ORDER BY v.next_dose_date;

-- 23. Monthly revenue
SELECT
    YEAR(payment_date) AS payment_year,
    MONTH(payment_date) AS payment_month,
    SUM(amount) AS total_revenue
FROM payment
WHERE payment_date IS NOT NULL
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY payment_year, payment_month;

-- 24. Revenue by payment method
SELECT
    payment_method,
    COUNT(*) AS payment_count,
    SUM(amount) AS total_revenue
FROM payment
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 25. Reservation count by species
SELECT
    s.species_name,
    COUNT(r.reservation_id) AS reservation_count
FROM reservation r
JOIN pet p ON r.pet_id = p.pet_id
JOIN species s ON p.species_id = s.species_id
GROUP BY s.species_name
ORDER BY reservation_count DESC;
GO