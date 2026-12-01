USE pet_hotel;
GO

-- Validate reservation dates
CREATE OR ALTER TRIGGER reservation_date_check
ON reservation
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted
        WHERE check_out_date <= check_in_date
    )
    BEGIN
        THROW 50001, 'Check-out date must be after check-in date.', 1;
    END
END;
GO

-- Automatically create pet subtype records
CREATE OR ALTER TRIGGER create_pet_subtype
ON pet
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO cat (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 1;

    INSERT INTO dog (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 2;

    INSERT INTO bird (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 3;

    INSERT INTO rabbit (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 4;

    INSERT INTO hamster (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 5;

    INSERT INTO turtle (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 6;

    INSERT INTO guinea_pig (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 7;

    INSERT INTO ferret (pet_id)
    SELECT pet_id FROM inserted WHERE species_id = 8;
END;
GO

-- Prevent unsupported species and species changes
CREATE OR ALTER TRIGGER check_pet_species
ON pet
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted
        WHERE species_id NOT BETWEEN 1 AND 8
    )
    BEGIN
        THROW 50003, 'Unsupported pet species.', 1;
    END

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN deleted d ON i.pet_id = d.pet_id
        WHERE i.species_id <> d.species_id
    )
    BEGIN
        THROW 50004, 'Pet species cannot be changed.', 1;
    END
END;
GO

-- Protect cat specialization
CREATE OR ALTER TRIGGER protect_cat_subtype
ON cat
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM cat c
            WHERE c.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Protect dog specialization
CREATE OR ALTER TRIGGER protect_dog_subtype
ON dog
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM dog s
            WHERE s.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Protect bird specialization
CREATE OR ALTER TRIGGER protect_bird_subtype
ON bird
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM bird s
            WHERE s.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Protect rabbit specialization
CREATE OR ALTER TRIGGER protect_rabbit_subtype
ON rabbit
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM rabbit s
            WHERE s.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Protect hamster specialization
CREATE OR ALTER TRIGGER protect_hamster_subtype
ON hamster
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM hamster s
            WHERE s.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Protect turtle specialization
CREATE OR ALTER TRIGGER protect_turtle_subtype
ON turtle
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM turtle s
            WHERE s.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Protect guinea pig specialization
CREATE OR ALTER TRIGGER protect_guinea_pig_subtype
ON guinea_pig
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM guinea_pig s
            WHERE s.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Protect ferret specialization
CREATE OR ALTER TRIGGER protect_ferret_subtype
ON ferret
AFTER DELETE, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM deleted d
        JOIN pet p ON d.pet_id = p.pet_id
        WHERE NOT EXISTS (
            SELECT 1 FROM ferret s
            WHERE s.pet_id = d.pet_id
        )
    )
    BEGIN
        THROW 50002, 'Pet subtype record cannot be removed.', 1;
    END
END;
GO

-- Validate vaccination dates
CREATE OR ALTER TRIGGER vaccination_date_check
ON vaccination
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted
        WHERE next_dose_date <= vaccination_date
    )
    BEGIN
        THROW 50005, 'Next dose date must be after vaccination date.', 1;
    END
END;
GO
GO

CREATE OR ALTER TRIGGER check_cat_subtype
ON cat
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dog d ON i.pet_id = d.pet_id
    )
    BEGIN
        THROW 50003, 'A pet cannot be both a cat and a dog.', 1;
    END;
END;
GO

CREATE OR ALTER TRIGGER check_dog_subtype
ON dog
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN cat c ON i.pet_id = c.pet_id
    )
    BEGIN
        THROW 50004, 'A pet cannot be both a dog and a cat.', 1;
    END;
END;
GO