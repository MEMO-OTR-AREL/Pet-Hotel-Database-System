USE pet_hotel;
GO

-- Owners
INSERT INTO owner (
    owner_id, first_name, last_name, birth_date,
    gender, phone, email, city, district,
    neighborhood, address
)
VALUES
(1, 'Eyuphan', 'Gunduz', '2002-05-12',
 'Male', '05000000001', 'owner1@example.com',
 'Istanbul', 'Avcilar', 'Merkez', 'Sample Street No 10'),

(2, 'Arda', 'Bastibuyuk', '2003-08-20',
 'Male', '05000000002', 'owner2@example.com',
 'Istanbul', 'Beylikduzu', 'Adnan Kahveci', 'Sample Street No 15'),

(3, 'Mehmet', 'Oter', '2001-11-15',
 'Male', '05000000003', 'owner3@example.com',
 'Istanbul', 'Esenyurt', 'Mehtercesme', 'Sample Street No 20');

-- Animal species
INSERT INTO species (species_id, species_name)
VALUES
(1, 'Cat'),
(2, 'Dog'),
(3, 'Bird'),
(4, 'Rabbit'),
(5, 'Hamster'),
(6, 'Turtle'),
(7, 'Guinea Pig'),
(8, 'Ferret');

-- Animal breeds and classifications
INSERT INTO breed (breed_id, species_id, breed_name)
VALUES
(1, 1, 'British Shorthair'),
(2, 1, 'Siamese'),
(3, 1, 'Persian'),
(4, 1, 'Scottish Fold'),
(5, 1, 'Maine Coon'),
(6, 2, 'Golden Retriever'),
(7, 2, 'German Shepherd'),
(8, 2, 'Labrador'),
(9, 2, 'Poodle'),
(10, 2, 'Husky'),
(11, 3, 'Budgerigar'),
(12, 3, 'Canary'),
(13, 3, 'Cockatiel'),
(14, 4, 'Holland Lop'),
(15, 4, 'Netherland Dwarf'),
(16, 5, 'Syrian'),
(17, 5, 'Roborovski'),
(18, 6, 'Red-Eared Slider'),
(19, 6, 'Russian Tortoise'),
(20, 7, 'American'),
(21, 7, 'Abyssinian'),
(22, 8, 'Sable'),
(23, 8, 'Albino');

-- Pets
INSERT INTO pet (
    pet_id, owner_id, name, birth_date, gender,
    color, weight, registration_date, death_date,
    species_id, breed_id
)
VALUES
(1, 1, 'Mia', '2022-05-10', 'Female',
 'Gray', 4.50, '2025-01-10', NULL, 1, 1),

(2, 1, 'Max', '2021-08-15', 'Male',
 'Golden', 30.00, '2025-01-10', NULL, 2, 6),

(3, 2, 'Luna', '2023-02-20', 'Female',
 'Cream', 3.80, '2025-03-15', NULL, 1, 2),

(4, 3, 'Rocky', '2020-11-05', 'Male',
 'Black and Brown', 35.00, '2025-05-20', NULL, 2, 7);

-- Cat specialization
INSERT INTO cat (pet_id, cat_type, color)
VALUES
(1, 'Indoor', 'Gray'),
(3, 'Indoor', 'Cream');

-- Dog specialization
INSERT INTO dog (pet_id, size, fur_type)
VALUES
(2, 'Large', 'Long'),
(4, 'Large', 'Medium');

-- Vaccination records
INSERT INTO vaccination (
    vaccination_id, pet_id, vaccine_name,
    vaccination_date, next_dose_date
)
VALUES
(1, 1, 'Rabies', '2026-01-10', '2027-01-10'),
(2, 1, 'FVRCP', '2026-02-15', '2027-02-15'),
(3, 2, 'Rabies', '2026-03-20', '2027-03-20'),
(4, 2, 'DHPP', '2026-04-10', '2027-04-10'),
(5, 3, 'Rabies', '2026-05-15', '2027-05-15'),
(6, 4, 'Rabies', '2026-06-20', '2027-06-20');

-- Rooms
INSERT INTO room (
    room_id, room_number, room_type,
    price_per_night, capacity
)
VALUES
(1, 'R101', 'Standard', 500.00, 1),
(2, 'R102', 'Deluxe', 750.00, 2),
(3, 'R201', 'Premium', 1000.00, 2);

-- Services
INSERT INTO service (service_id, service_name, price)
VALUES
(1, 'Grooming', 300.00),
(2, 'Walking', 150.00),
(3, 'Bath', 200.00);

-- Reservations
INSERT INTO reservation (
    reservation_id, pet_id, room_id,
    check_in_date, check_out_date, status
)
VALUES
(1, 1, 1, '2026-11-01', '2026-11-04', 'Confirmed'),
(2, 2, 2, '2026-11-03', '2026-11-07', 'Confirmed'),
(3, 3, 1, '2026-11-10', '2026-11-12', 'Confirmed'),
(4, 4, 3, '2026-11-15', '2026-11-20', 'Confirmed');

-- Reservation services
INSERT INTO reservation_service (
    reservation_id, service_id, quantity
)
VALUES
(1, 1, 1),
(1, 3, 1),
(2, 2, 2),
(3, 3, 1),
(4, 1, 1),
(4, 2, 3);

-- Payments
INSERT INTO payment (
    payment_id, reservation_id, amount,
    payment_date, transaction_id, payment_method
)
VALUES
(1, 1, 2000.00, '2026-10-28', 'TRX001', 'Credit Card'),
(2, 2, 3300.00, '2026-10-30', 'TRX002', 'Credit Card'),
(3, 3, 1200.00, '2026-11-08', 'TRX003', 'Cash'),
(4, 4, 5750.00, '2026-11-13', 'TRX004', 'Debit Card');
GO