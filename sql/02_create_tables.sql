USE pet_hotel;
GO

CREATE TABLE owner (
    owner_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    gender VARCHAR(10),
    phone VARCHAR(20),
    email VARCHAR(100),
    city VARCHAR(50),
    district VARCHAR(50),
    neighborhood VARCHAR(100),
    address VARCHAR(250)
);

CREATE TABLE species (
    species_id INTEGER PRIMARY KEY,
    species_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE breed (
    breed_id INTEGER PRIMARY KEY,
    species_id INTEGER NOT NULL,
    breed_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (species_id) REFERENCES species(species_id),
    UNIQUE (species_id, breed_name),
    CONSTRAINT UQ_breed_species UNIQUE (species_id, breed_id)
);

CREATE TABLE pet (
    pet_id INTEGER PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    name VARCHAR(50) NOT NULL,
    birth_date DATE,
    gender VARCHAR(10),
    color VARCHAR(50),
    weight DECIMAL(5,2),
    registration_date DATE,
    death_date DATE,
    species_id INTEGER NOT NULL,
    breed_id INTEGER NOT NULL,
    FOREIGN KEY (owner_id) REFERENCES owner(owner_id),
    CONSTRAINT FK_pet_species
        FOREIGN KEY (species_id) REFERENCES species(species_id),
    CONSTRAINT FK_pet_breed
        FOREIGN KEY (species_id, breed_id)
        REFERENCES breed(species_id, breed_id),
    CONSTRAINT UQ_pet_species UNIQUE (pet_id, species_id)
);

CREATE TABLE vaccination (
    vaccination_id INTEGER PRIMARY KEY,
    pet_id INTEGER NOT NULL,
    vaccine_name VARCHAR(100) NOT NULL,
    vaccination_date DATE NOT NULL,
    next_dose_date DATE,
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id)
);

CREATE TABLE cat (
    pet_id INTEGER PRIMARY KEY,
    cat_type VARCHAR(50),
    color VARCHAR(50),
    species_id INTEGER NOT NULL DEFAULT 1,
    CHECK (species_id = 1),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE dog (
    pet_id INTEGER PRIMARY KEY,
    size VARCHAR(30),
    fur_type VARCHAR(50),
    species_id INTEGER NOT NULL DEFAULT 2,
    CHECK (species_id = 2),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE bird (
    pet_id INTEGER PRIMARY KEY,
    wing_span DECIMAL(5,2),
    can_fly BIT,
    species_id INTEGER NOT NULL DEFAULT 3,
    CHECK (species_id = 3),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE rabbit (
    pet_id INTEGER PRIMARY KEY,
    ear_type VARCHAR(30),
    species_id INTEGER NOT NULL DEFAULT 4,
    CHECK (species_id = 4),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE hamster (
    pet_id INTEGER PRIMARY KEY,
    activity_period VARCHAR(30),
    species_id INTEGER NOT NULL DEFAULT 5,
    CHECK (species_id = 5),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE turtle (
    pet_id INTEGER PRIMARY KEY,
    shell_length DECIMAL(5,2),
    species_id INTEGER NOT NULL DEFAULT 6,
    CHECK (species_id = 6),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE guinea_pig (
    pet_id INTEGER PRIMARY KEY,
    fur_type VARCHAR(50),
    species_id INTEGER NOT NULL DEFAULT 7,
    CHECK (species_id = 7),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE ferret (
    pet_id INTEGER PRIMARY KEY,
    fur_type VARCHAR(50),
    species_id INTEGER NOT NULL DEFAULT 8,
    CHECK (species_id = 8),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (pet_id, species_id)
        REFERENCES pet(pet_id, species_id)
);

CREATE TABLE room (
    room_id INTEGER PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INTEGER NOT NULL
);

CREATE TABLE reservation (
    reservation_id INTEGER PRIMARY KEY,
    pet_id INTEGER NOT NULL,
    room_id INTEGER NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);

CREATE TABLE service (
    service_id INTEGER PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE reservation_service (
    reservation_id INTEGER,
    service_id INTEGER,
    quantity INTEGER NOT NULL,
    PRIMARY KEY (reservation_id, service_id),
    FOREIGN KEY (reservation_id) REFERENCES reservation(reservation_id),
    FOREIGN KEY (service_id) REFERENCES service(service_id)
);

CREATE TABLE payment (
    payment_id INTEGER PRIMARY KEY,
    reservation_id INTEGER NOT NULL UNIQUE,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    transaction_id VARCHAR(100),
    payment_method VARCHAR(50),
    FOREIGN KEY (reservation_id) REFERENCES reservation(reservation_id)
);
GO

-- Additional data integrity constraints

ALTER TABLE pet WITH CHECK
ADD CONSTRAINT CK_pet_weight
CHECK (weight > 0);

ALTER TABLE room WITH CHECK
ADD CONSTRAINT CK_room_price
CHECK (price_per_night > 0);

ALTER TABLE room WITH CHECK
ADD CONSTRAINT CK_room_capacity
CHECK (capacity > 0);

ALTER TABLE service WITH CHECK
ADD CONSTRAINT CK_service_price
CHECK (price >= 0);

ALTER TABLE reservation_service WITH CHECK
ADD CONSTRAINT CK_service_quantity
CHECK (quantity > 0);

ALTER TABLE payment WITH CHECK
ADD CONSTRAINT CK_payment_amount
CHECK (amount > 0);

ALTER TABLE pet WITH CHECK
ADD CONSTRAINT CK_pet_death_date
CHECK (death_date IS NULL OR death_date >= birth_date);

ALTER TABLE pet WITH CHECK
ADD CONSTRAINT CK_pet_registration_date
CHECK (registration_date >= birth_date);

ALTER TABLE reservation WITH CHECK
ADD CONSTRAINT CK_reservation_dates
CHECK (check_out_date > check_in_date);

ALTER TABLE vaccination WITH CHECK
ADD CONSTRAINT CK_vaccination_dates
CHECK (
    next_dose_date IS NULL
    OR next_dose_date >= vaccination_date
);

ALTER TABLE room
ADD CONSTRAINT UQ_room_number UNIQUE (room_number);

CREATE UNIQUE INDEX UX_payment_transaction_id
ON payment(transaction_id)
WHERE transaction_id IS NOT NULL;
GO