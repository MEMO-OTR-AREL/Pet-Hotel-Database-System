USE pet_hotel;
GO

-- List all tables
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- Total number of tables
SELECT COUNT(*) AS total_tables
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- List all views
SELECT name
FROM sys.views
ORDER BY name;

-- List all triggers
SELECT name, is_disabled
FROM sys.triggers
ORDER BY name;

-- List all foreign keys
SELECT
    name AS constraint_name,
    OBJECT_NAME(parent_object_id) AS table_name,
    OBJECT_NAME(referenced_object_id) AS referenced_table
FROM sys.foreign_keys
ORDER BY table_name;

-- Record counts
SELECT 'Owner' AS table_name, COUNT(*) AS total_records FROM owner
UNION ALL
SELECT 'Pet', COUNT(*) FROM pet
UNION ALL
SELECT 'Species', COUNT(*) FROM species
UNION ALL
SELECT 'Breed', COUNT(*) FROM breed
UNION ALL
SELECT 'Vaccination', COUNT(*) FROM vaccination
UNION ALL
SELECT 'Cat', COUNT(*) FROM cat
UNION ALL
SELECT 'Dog', COUNT(*) FROM dog
UNION ALL
SELECT 'Bird', COUNT(*) FROM bird
UNION ALL
SELECT 'Rabbit', COUNT(*) FROM rabbit
UNION ALL
SELECT 'Hamster', COUNT(*) FROM hamster
UNION ALL
SELECT 'Turtle', COUNT(*) FROM turtle
UNION ALL
SELECT 'Guinea Pig', COUNT(*) FROM guinea_pig
UNION ALL
SELECT 'Ferret', COUNT(*) FROM ferret
UNION ALL
SELECT 'Room', COUNT(*) FROM room
UNION ALL
SELECT 'Reservation', COUNT(*) FROM reservation
UNION ALL
SELECT 'Service', COUNT(*) FROM service
UNION ALL
SELECT 'Reservation Service', COUNT(*) FROM reservation_service
UNION ALL
SELECT 'Payment', COUNT(*) FROM payment;

-- Check total specialization
WITH subtypes AS (
    SELECT pet_id FROM cat
    UNION ALL
    SELECT pet_id FROM dog
    UNION ALL
    SELECT pet_id FROM bird
    UNION ALL
    SELECT pet_id FROM rabbit
    UNION ALL
    SELECT pet_id FROM hamster
    UNION ALL
    SELECT pet_id FROM turtle
    UNION ALL
    SELECT pet_id FROM guinea_pig
    UNION ALL
    SELECT pet_id FROM ferret
)
SELECT
    p.pet_id,
    p.name,
    COUNT(s.pet_id) AS subtype_count
FROM pet p
LEFT JOIN subtypes s ON p.pet_id = s.pet_id
GROUP BY p.pet_id, p.name
HAVING COUNT(s.pet_id) <> 1;
GO