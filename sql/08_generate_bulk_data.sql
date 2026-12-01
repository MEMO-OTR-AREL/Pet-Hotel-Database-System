USE pet_hotel;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRANSACTION;

-- =============================================
-- 1. GENERATE OWNER RECORDS
-- =============================================

DECLARE @i INT = 4;

WHILE @i <= 900
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM owner WHERE owner_id = @i
    )
    BEGIN
        INSERT INTO owner (
            owner_id, first_name, last_name,
            birth_date, gender, phone, email,
            city, district, neighborhood, address
        )
        VALUES (
            @i,
            CASE WHEN @i % 2 = 0
                THEN CHOOSE((@i / 2) % 5 + 1,
                    'Ahmet', 'Mehmet', 'Ali', 'Emre', 'Can')
                ELSE CHOOSE((@i / 2) % 5 + 1,
                    'Ayse', 'Zeynep', 'Elif', 'Ece', 'Deniz')
            END,
            CHOOSE((@i / 10) % 8 + 1,
                'Yilmaz', 'Kaya', 'Demir', 'Celik',
                'Sahin', 'Aydin', 'Arslan', 'Koc'),
            DATEADD(DAY, -((@i * 137) % 18000),
                '2006-01-01'),
            CASE WHEN @i % 2 = 0
                THEN 'Male' ELSE 'Female' END,
            CONCAT('0500', RIGHT(
                '0000000' + CAST(@i AS VARCHAR(7)), 7)),
            CONCAT('owner', @i, '@example.com'),
            CHOOSE(@i % 5 + 1,
                'Istanbul', 'Ankara', 'Izmir',
                'Bursa', 'Antalya'),
            CHOOSE(@i % 5 + 1,
                'Avcilar', 'Cankaya', 'Bornova',
                'Nilufer', 'Muratpasa'),
            CHOOSE((@i / 5) % 5 + 1,
                'Merkez', 'Cumhuriyet', 'Ataturk',
                'Yenisehir', 'Fatih'),
            CONCAT('Sample Street No ', @i)
        );
    END;

    SET @i = @i + 1;
END;

-- =============================================
-- 2. COMPLETE INITIAL OWNER RECORDS
-- =============================================

UPDATE owner
SET
    birth_date = COALESCE(birth_date, '2002-05-12'),
    gender = COALESCE(gender, 'Male'),
    city = COALESCE(city, 'Istanbul'),
    district = COALESCE(district, 'Avcilar'),
    neighborhood = COALESCE(neighborhood, 'Merkez'),
    address = COALESCE(address,
        CONCAT('Sample Street No ', owner_id * 10)),
    phone = CONCAT('0500', RIGHT(
        '0000000' + CAST(owner_id AS VARCHAR(7)), 7)),
    email = CONCAT('owner', owner_id, '@example.com')
WHERE owner_id BETWEEN 1 AND 3;

-- =============================================
-- 3. GENERATE PET RECORDS
-- =============================================

SET @i = 5;

DECLARE @species_id INT;
DECLARE @breed_id INT;
DECLARE @birth_date DATE;
DECLARE @registration_date DATE;
DECLARE @death_date DATE;

WHILE @i <= 1200
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pet WHERE pet_id = @i
    )
    BEGIN
        SET @species_id = ((@i - 1) % 8) + 1;

        SELECT TOP 1 @breed_id = breed_id
        FROM breed
        WHERE species_id = @species_id
        ORDER BY NEWID();

        SET @birth_date = DATEADD(
            DAY, -((@i * 137) % 1500), '2025-01-01');

        SET @registration_date =
            DATEADD(DAY, 90, @birth_date);

        SET @death_date = CASE
            WHEN @i % 25 = 0
            THEN DATEADD(DAY, 180, @registration_date)
            ELSE NULL
        END;

        INSERT INTO pet (
            pet_id, owner_id, name, birth_date,
            gender, color, weight, registration_date,
            death_date, species_id, breed_id
        )
        VALUES (
            @i,
            ((@i - 1) % 900) + 1,
            CHOOSE((@i / 8) % 12 + 1,
                'Mia', 'Max', 'Luna', 'Rocky',
                'Bella', 'Charlie', 'Leo', 'Lucy',
                'Coco', 'Oscar', 'Daisy', 'Milo'),
            @birth_date,
            CASE WHEN (@i / 8) % 2 = 0
                THEN 'Male' ELSE 'Female' END,
            CHOOSE((@i / 8) % 6 + 1,
                'White', 'Black', 'Brown',
                'Gray', 'Cream', 'Mixed'),
            CASE @species_id
                WHEN 1 THEN 2.50 + (@i % 50) / 10.0
                WHEN 2 THEN 5.00 + (@i % 350) / 10.0
                WHEN 3 THEN 0.03 + (@i % 10) / 100.0
                WHEN 4 THEN 1.00 + (@i % 30) / 10.0
                WHEN 5 THEN 0.03 + (@i % 15) / 100.0
                WHEN 6 THEN 0.20 + (@i % 20) / 10.0
                WHEN 7 THEN 0.70 + (@i % 8) / 10.0
                WHEN 8 THEN 0.60 + (@i % 15) / 10.0
            END,
            @registration_date,
            @death_date,
            @species_id,
            @breed_id
        );
    END;

    SET @i = @i + 1;
END;

-- =============================================
-- 4. COMPLETE INITIAL PET RECORDS
-- =============================================

UPDATE pet
SET gender = 'Female',
    color = 'Gray',
    weight = 4.50,
    registration_date = '2025-01-10'
WHERE pet_id = 1;

UPDATE pet
SET gender = 'Male',
    color = 'Golden',
    weight = 30.00,
    registration_date = '2025-01-10'
WHERE pet_id = 2;

UPDATE pet
SET gender = 'Female',
    color = 'Cream',
    weight = 3.80,
    registration_date = '2025-03-15'
WHERE pet_id = 3;

UPDATE pet
SET gender = 'Male',
    color = 'Black and Brown',
    weight = 35.00,
    registration_date = '2025-05-20'
WHERE pet_id = 4;

-- =============================================
-- 5. SPECIALIZATION PROPERTIES
-- =============================================

UPDATE c
SET
    cat_type = CHOOSE((c.pet_id / 8) % 3 + 1,
        'Indoor', 'Outdoor', 'Mixed'),
    color = p.color
FROM cat c
JOIN pet p ON c.pet_id = p.pet_id
WHERE c.pet_id > 4;

UPDATE dog
SET
    size = CHOOSE((pet_id / 8) % 3 + 1,
        'Small', 'Medium', 'Large'),
    fur_type = CHOOSE((pet_id / 8) % 3 + 1,
        'Short', 'Medium', 'Long')
WHERE pet_id > 4;

UPDATE bird
SET wing_span = 15.00 + (pet_id % 25),
    can_fly = 1;

UPDATE rabbit
SET ear_type = CHOOSE((pet_id / 8) % 2 + 1,
    'Upright', 'Lop');

UPDATE hamster
SET activity_period = 'Nocturnal';

UPDATE turtle
SET shell_length = 8.00 + (pet_id % 25);

UPDATE guinea_pig
SET fur_type = CHOOSE((pet_id / 8) % 3 + 1,
    'Short', 'Long', 'Rough');

UPDATE ferret
SET fur_type = CHOOSE((pet_id / 8) % 2 + 1,
    'Standard', 'Long');

-- =============================================
-- 6. GENERATE VACCINATION RECORDS
-- =============================================

INSERT INTO vaccination (
    vaccination_id, pet_id, vaccine_name,
    vaccination_date, next_dose_date
)
SELECT
    (p.pet_id - 1) * 2 + v.dose,
    p.pet_id,
    CASE p.species_id
        WHEN 1 THEN CHOOSE(v.dose, 'Rabies', 'FVRCP')
        WHEN 2 THEN CHOOSE(v.dose, 'Rabies', 'DHPP')
        WHEN 3 THEN 'Sample Avian Vaccine'
        WHEN 4 THEN 'Sample Rabbit Vaccine'
        WHEN 5 THEN 'Sample Hamster Vaccine'
        WHEN 6 THEN 'Sample Turtle Vaccine'
        WHEN 7 THEN 'Sample Guinea Pig Vaccine'
        WHEN 8 THEN CHOOSE(v.dose, 'Rabies', 'Distemper')
    END,
    DATEADD(DAY, v.dose * 30, p.birth_date),
    CASE
        WHEN p.death_date IS NOT NULL THEN NULL
        ELSE DATEADD(YEAR, 1,
            DATEADD(DAY, v.dose * 30, p.birth_date))
    END
FROM pet p
CROSS JOIN (VALUES (1), (2)) v(dose)
WHERE p.birth_date IS NOT NULL
AND (
    p.death_date IS NULL
    OR DATEADD(DAY, v.dose * 30, p.birth_date)
        < p.death_date
)
AND NOT EXISTS (
    SELECT 1 FROM vaccination x
    WHERE x.vaccination_id =
        (p.pet_id - 1) * 2 + v.dose
);

-- =============================================
-- 7. GENERATE ROOM RECORDS
-- =============================================

SET @i = 4;

DECLARE @room_type INT;

WHILE @i <= 100
BEGIN
    SET @room_type = (@i % 5) + 1;

    IF NOT EXISTS (
        SELECT 1 FROM room WHERE room_id = @i
    )
    BEGIN
        INSERT INTO room (
            room_id, room_number, room_type,
            price_per_night, capacity
        )
        VALUES (
            @i,
            CONCAT('R', 300 + @i),
            CHOOSE(@room_type,
                'Standard', 'Deluxe', 'Premium',
                'Small Animal', 'VIP'),
            CHOOSE(@room_type,
                500.00, 750.00, 1000.00,
                350.00, 1500.00),
            CHOOSE(@room_type, 1, 2, 2, 1, 3)
        );
    END;

    SET @i = @i + 1;
END;

-- =============================================
-- 8. GENERATE SERVICE RECORDS
-- =============================================

INSERT INTO service (
    service_id, service_name, price
)
SELECT v.service_id, v.service_name, v.price
FROM (VALUES
    (4, 'Veterinary Check', 600.00),
    (5, 'Nail Trimming', 150.00),
    (6, 'Ear Cleaning', 120.00),
    (7, 'Dental Cleaning', 450.00),
    (8, 'Pet Training', 500.00),
    (9, 'Special Feeding', 200.00),
    (10, 'Pet Transportation', 400.00),
    (11, 'Playtime', 100.00),
    (12, 'Fur Brushing', 150.00),
    (13, 'Medication Administration', 250.00),
    (14, 'Cage Cleaning', 100.00),
    (15, 'Health Monitoring', 300.00)
) v(service_id, service_name, price)
WHERE NOT EXISTS (
    SELECT 1 FROM service s
    WHERE s.service_id = v.service_id
);

-- =============================================
-- 9. GENERATE RESERVATION RECORDS
-- =============================================

SET @i = 5;

DECLARE @pet_id INT;
DECLARE @room_id INT;
DECLARE @check_in DATE;
DECLARE @check_out DATE;

WHILE @i <= 2000
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM reservation
        WHERE reservation_id = @i
    )
    BEGIN
        SET @check_in = DATEADD(
            DAY, ((@i - 5) / 100) * 10,
            '2026-01-01');

        SET @check_out = DATEADD(
            DAY, 1 + (@i % 7), @check_in);

        SET @pet_id = NULL;
        SET @room_id = NULL;

        SELECT TOP 1 @pet_id = p.pet_id
        FROM pet p
        WHERE p.death_date IS NULL
          AND p.birth_date <= @check_in
          AND p.registration_date <= @check_in
          AND NOT EXISTS (
              SELECT 1 FROM reservation r
              WHERE r.pet_id = p.pet_id
                AND r.check_in_date < @check_out
                AND r.check_out_date > @check_in
          )
        ORDER BY NEWID();

        SELECT TOP 1 @room_id = rm.room_id
        FROM room rm
        WHERE NOT EXISTS (
            SELECT 1 FROM reservation r
            WHERE r.room_id = rm.room_id
              AND r.check_in_date < @check_out
              AND r.check_out_date > @check_in
        )
        ORDER BY NEWID();

        IF @pet_id IS NULL OR @room_id IS NULL
        BEGIN
            THROW 50006, 'No available pet or room.', 1;
        END;

        INSERT INTO reservation (
            reservation_id, pet_id, room_id,
            check_in_date, check_out_date, status
        )
        VALUES (
            @i, @pet_id, @room_id,
            @check_in, @check_out, 'Completed'
        );
    END;

    SET @i = @i + 1;
END;

-- =============================================
-- 10. GENERATE RESERVATION SERVICE RECORDS
-- =============================================

INSERT INTO reservation_service (
    reservation_id, service_id, quantity
)
SELECT
    r.reservation_id,
    (r.reservation_id % 15) + 1,
    1 + (r.reservation_id % 3)
FROM reservation r
WHERE r.reservation_id BETWEEN 5 AND 2000
AND NOT EXISTS (
    SELECT 1 FROM reservation_service rs
    WHERE rs.reservation_id = r.reservation_id
      AND rs.service_id = (r.reservation_id % 15) + 1
);

INSERT INTO reservation_service (
    reservation_id, service_id, quantity
)
SELECT
    r.reservation_id,
    ((r.reservation_id + 5) % 15) + 1,
    1 + (r.reservation_id % 2)
FROM reservation r
WHERE r.reservation_id BETWEEN 5 AND 1002
AND NOT EXISTS (
    SELECT 1 FROM reservation_service rs
    WHERE rs.reservation_id = r.reservation_id
      AND rs.service_id =
          ((r.reservation_id + 5) % 15) + 1
);

-- =============================================
-- 11. GENERATE PAYMENT RECORDS
-- =============================================

INSERT INTO payment (
    payment_id, reservation_id, amount,
    payment_date, transaction_id, payment_method
)
SELECT
    r.reservation_id,
    r.reservation_id,
    DATEDIFF(DAY, r.check_in_date, r.check_out_date)
        * rm.price_per_night
        + COALESCE(sc.service_cost, 0),
    r.check_in_date,
    CONCAT('TRX', RIGHT(
        '000000' + CAST(r.reservation_id AS VARCHAR(6)), 6)),
    CHOOSE(r.reservation_id % 4 + 1,
        'Cash', 'Credit Card',
        'Debit Card', 'Bank Transfer')
FROM reservation r
JOIN room rm ON r.room_id = rm.room_id
OUTER APPLY (
    SELECT SUM(rs.quantity * s.price) AS service_cost
    FROM reservation_service rs
    JOIN service s ON rs.service_id = s.service_id
    WHERE rs.reservation_id = r.reservation_id
) sc
WHERE r.reservation_id BETWEEN 5 AND 2000
AND NOT EXISTS (
    SELECT 1 FROM payment p
    WHERE p.reservation_id = r.reservation_id
);

-- =============================================
-- 12. CORRECT PAYMENT INCONSISTENCIES
-- =============================================

UPDATE payment
SET payment_method = 'Credit Card'
WHERE payment_method = 'Credi Card';

UPDATE p
SET amount =
    DATEDIFF(DAY, r.check_in_date, r.check_out_date)
        * rm.price_per_night
        + COALESCE(sc.service_cost, 0)
FROM payment p
JOIN reservation r
    ON p.reservation_id = r.reservation_id
JOIN room rm ON r.room_id = rm.room_id
OUTER APPLY (
    SELECT SUM(rs.quantity * s.price) AS service_cost
    FROM reservation_service rs
    JOIN service s ON rs.service_id = s.service_id
    WHERE rs.reservation_id = r.reservation_id
) sc
WHERE p.amount <>
    DATEDIFF(DAY, r.check_in_date, r.check_out_date)
        * rm.price_per_night
        + COALESCE(sc.service_cost, 0);

COMMIT TRANSACTION;

-- =============================================
-- 13. VERIFY GENERATED DATA
-- =============================================

SELECT 'Owner' AS table_name, COUNT(*) AS total FROM owner
UNION ALL
SELECT 'Pet', COUNT(*) FROM pet
UNION ALL
SELECT 'Species', COUNT(*) FROM species
UNION ALL
SELECT 'Breed', COUNT(*) FROM breed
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
SELECT 'Vaccination', COUNT(*) FROM vaccination
UNION ALL
SELECT 'Room', COUNT(*) FROM room
UNION ALL
SELECT 'Service', COUNT(*) FROM service
UNION ALL
SELECT 'Reservation', COUNT(*) FROM reservation
UNION ALL
SELECT 'Reservation Service', COUNT(*) FROM reservation_service
UNION ALL
SELECT 'Payment', COUNT(*) FROM payment;

SELECT SUM(p.rows) AS total_database_records
FROM sys.partitions p
JOIN sys.tables t ON p.object_id = t.object_id
WHERE p.index_id IN (0, 1);

SELECT SUM(amount) AS total_revenue
FROM payment;

DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
GO