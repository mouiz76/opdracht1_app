-- Importeer na het aanmaken van de zeven Jamin-tabellen, in een schema zonder procedures.
DELIMITER $$

CREATE PROCEDURE `sp_GetAllergenen`()
BEGIN
    SELECT Id, Naam
    FROM Allergeen
    WHERE IsActief = 1
    ORDER BY Naam;
END$$

CREATE PROCEDURE `sp_GetGeleverdeProducten`(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
                -- Haal de producten op van één leverancier
                -- Gebruik MAX(DatumLevering) zodat elk product maar één keer verschijnt
                -- Sorteer op AantalAanwezig aflopend
                SELECT
                    p.Id AS ProductId,
                    p.Naam AS ProductNaam,
                    p.Barcode,
                    p.IsActief,
                    m.VerpakkingsEenheidInKg,
                    m.AantalAanwezig,
                    MAX(ppl.DatumLevering) AS LaatsteLeverdatum,
                    MAX(ppl.DatumLevering) AS LaatsteLeverbatum
                FROM ProductPerLeverancier ppl
                INNER JOIN Product p ON p.Id = ppl.ProductId
                INNER JOIN Magazijn m ON m.ProductId = p.Id
                WHERE ppl.LeverancierId = p_LeverancierId
                GROUP BY p.Id, p.Naam, p.Barcode, p.IsActief, m.VerpakkingsEenheidInKg, m.AantalAanwezig
                ORDER BY m.AantalAanwezig DESC;
            END$$

CREATE PROCEDURE `sp_GetGeleverdeProductenPagina`(IN p_LeverancierId TINYINT UNSIGNED, IN p_Offset INT UNSIGNED)
BEGIN
    SELECT p.Id AS ProductId, p.Naam AS ProductNaam, p.Barcode, p.IsActief,
           m.VerpakkingsEenheidInKg, m.AantalAanwezig,
           MAX(ppl.DatumLevering) AS LaatsteLeverdatum
    FROM ProductPerLeverancier ppl
    INNER JOIN Product p ON p.Id = ppl.ProductId
    LEFT JOIN Magazijn m ON m.ProductId = p.Id
    WHERE ppl.LeverancierId = p_LeverancierId
    GROUP BY p.Id, p.Naam, p.Barcode, p.IsActief, m.VerpakkingsEenheidInKg, m.AantalAanwezig
    ORDER BY m.AantalAanwezig DESC, p.Id ASC, m.VerpakkingsEenheidInKg ASC
    LIMIT 4 OFFSET p_Offset;

    SELECT COUNT(*) AS Totaal
    FROM (
        SELECT DISTINCT p.Id, m.VerpakkingsEenheidInKg, m.AantalAanwezig
        FROM ProductPerLeverancier ppl
        INNER JOIN Product p ON p.Id = ppl.ProductId
        LEFT JOIN Magazijn m ON m.ProductId = p.Id
        WHERE ppl.LeverancierId = p_LeverancierId
    ) AS Producten;
END$$

CREATE PROCEDURE `sp_GetLeverancierDetails`(IN p_Id INT UNSIGNED)
BEGIN
    SELECT l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel,
           c.Straat, c.Huisnummer, c.Postcode, c.Stad
    FROM Leverancier l
    LEFT JOIN Contact c ON c.Id = l.ContactId
    WHERE l.Id = p_Id;
END$$

CREATE PROCEDURE `sp_GetLeverancierGegevensVanProduct`(
    IN p_ProductId INT UNSIGNED,
    IN p_Limiet INT UNSIGNED,
    IN p_Offset INT UNSIGNED
)
BEGIN
    SELECT Id, Naam FROM Product WHERE Id = p_ProductId;

    SELECT l.Id, l.Naam, l.ContactPersoon, l.Mobiel,
           c.Stad, c.Straat, c.Huisnummer
    FROM Leverancier l
    LEFT JOIN Contact c ON c.Id = l.ContactId
    WHERE EXISTS (
        SELECT 1 FROM ProductPerLeverancier ppl
        WHERE ppl.LeverancierId = l.Id AND ppl.ProductId = p_ProductId
    )
    ORDER BY l.Naam, l.Id
    LIMIT p_Limiet OFFSET p_Offset;

    SELECT COUNT(DISTINCT LeverancierId) AS Totaal
    FROM ProductPerLeverancier
    WHERE ProductId = p_ProductId;
END$$

CREATE PROCEDURE `sp_GetLeveranciersOverzicht`()
BEGIN
                -- Haal alle leveranciers op met het aantal VERSCHILLENDE producten
                -- Leveranciers worden gesorteerd op aantal producten (aflopend), daarna alfabetisch
                SELECT
                    l.Id,
                    l.Naam,
                    l.ContactPersoon,
                    l.LeverancierNummer,
                    l.Mobiel,
                    COUNT(DISTINCT ppl.ProductId) AS AantalProducten
                FROM Leverancier l
                LEFT JOIN ProductPerLeverancier ppl ON ppl.LeverancierId = l.Id
                GROUP BY l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel
                ORDER BY AantalProducten DESC, l.Naam ASC;
            END$$

CREATE PROCEDURE `sp_GetLeveranciersOverzichtPagina`(IN p_Offset INT UNSIGNED)
BEGIN
    SELECT l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel,
           COUNT(DISTINCT ppl.ProductId) AS AantalProducten
    FROM Leverancier l
    LEFT JOIN ProductPerLeverancier ppl ON ppl.LeverancierId = l.Id
    GROUP BY l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel
    ORDER BY AantalProducten DESC, l.Naam ASC, l.Id ASC
    LIMIT 4 OFFSET p_Offset;

    SELECT COUNT(*) AS Totaal FROM Leverancier;
END$$

CREATE PROCEDURE `sp_GetLeveranciersPagina`(IN p_Offset INT UNSIGNED)
BEGIN
    SELECT Id, Naam, ContactPersoon, LeverancierNummer, Mobiel
    FROM Leverancier ORDER BY Id LIMIT 4 OFFSET p_Offset;
    SELECT COUNT(*) AS Totaal FROM Leverancier;
END$$

CREATE PROCEDURE `sp_GetLeveringProduct`(
                IN p_ProductId TINYINT UNSIGNED,
                IN p_LeverancierId TINYINT UNSIGNED
            )
BEGIN
                -- Haal productgegevens op voor het leveringsformulier
                -- Controleer expliciet via ProductPerLeverancier of de leverancier dit product levert
                SELECT
                    p.Id AS ProductId,
                    p.Naam AS ProductNaam,
                    p.Barcode,
                    p.IsActief,
                    l.Id AS LeverancierId,
                    l.Naam AS LeverancierNaam,
                    l.ContactPersoon,
                    l.LeverancierNummer,
                    l.Mobiel,
                    m.VerpakkingsEenheidInKg,
                    m.AantalAanwezig
                FROM Product p
                INNER JOIN ProductPerLeverancier ppl ON ppl.ProductId = p.Id AND ppl.LeverancierId = p_LeverancierId
                INNER JOIN Leverancier l ON l.Id = ppl.LeverancierId
                INNER JOIN Magazijn m ON m.ProductId = p.Id
                WHERE p.Id = p_ProductId
                LIMIT 1;
            END$$

CREATE PROCEDURE `sp_GetProductenMetAllergenenPagina`(
    IN p_AllergeenId TINYINT UNSIGNED,
    IN p_Limiet INT UNSIGNED,
    IN p_Offset INT UNSIGNED
)
BEGIN
    SELECT p.Id AS ProductId, p.Naam AS ProductNaam,
           a.Naam AS AllergeenNaam, a.Omschrijving, m.AantalAanwezig
    FROM ProductPerAllergeen ppa
    INNER JOIN Product p ON p.Id = ppa.ProductId
    INNER JOIN Allergeen a ON a.Id = ppa.AllergeenId
    LEFT JOIN Magazijn m ON m.ProductId = p.Id
    WHERE ppa.IsActief = 1 AND a.IsActief = 1
      AND (p_AllergeenId IS NULL OR a.Id = p_AllergeenId)
    ORDER BY p.Naam, a.Naam, ppa.Id, m.Id
    LIMIT p_Limiet OFFSET p_Offset;

    SELECT COUNT(*) AS Totaal
    FROM ProductPerAllergeen ppa
    INNER JOIN Allergeen a ON a.Id = ppa.AllergeenId
    LEFT JOIN Magazijn m ON m.ProductId = ppa.ProductId
    WHERE ppa.IsActief = 1 AND a.IsActief = 1
      AND (p_AllergeenId IS NULL OR a.Id = p_AllergeenId);
END$$

CREATE PROCEDURE `sp_VoegProductLeveringToe`(
                IN p_LeverancierId TINYINT UNSIGNED,
                IN p_ProductId TINYINT UNSIGNED,
                IN p_Aantal SMALLINT UNSIGNED,
                IN p_DatumEerstVolgendeLevering DATE,
                OUT p_ResultCode TINYINT,
                OUT p_ResultMessage VARCHAR(255)
            )
BEGIN
                DECLARE v_IsActief BIT;
                DECLARE v_HeeftLeverancier INT;

                -- Foutafhandeling: rollback bij een fout
                DECLARE EXIT HANDLER FOR SQLEXCEPTION
                BEGIN
                    ROLLBACK;
                    SET p_ResultCode = -1;
                    SET p_ResultMessage = 'Er is een databasefout opgetreden';
                END;

                -- Stap 1: Valideer aantal
                IF p_Aantal IS NULL OR p_Aantal <= 0 THEN
                    SET p_ResultCode = 4;
                    SET p_ResultMessage = 'Aantal moet groter zijn dan 0';
                ELSE
                    -- Stap 2: Controleer of het product bestaat en actief is
                    SELECT IsActief INTO v_IsActief
                    FROM Product
                    WHERE Id = p_ProductId
                    LIMIT 1;

                    IF v_IsActief IS NULL THEN
                        SET p_ResultCode = 2;
                        SET p_ResultMessage = 'Product niet gevonden';
                    ELSEIF v_IsActief = 0 THEN
                        -- Product is inactief: levering mag NIET worden opgeslagen
                        SET p_ResultCode = 1;
                        SET p_ResultMessage = 'Product is inactief';
                    ELSE
                        -- Stap 3: Controleer of de leverancier dit product levert
                        SELECT COUNT(*) INTO v_HeeftLeverancier
                        FROM ProductPerLeverancier
                        WHERE LeverancierId = p_LeverancierId AND ProductId = p_ProductId;

                        IF v_HeeftLeverancier = 0 THEN
                            SET p_ResultCode = 3;
                            SET p_ResultMessage = 'Leverancier levert dit product niet';
                        ELSE
                            -- Stap 4: Alles klopt, voer de transactie uit
                            START TRANSACTION;

                            -- Voeg de nieuwe levering toe aan ProductPerLeverancier
                            INSERT INTO ProductPerLeverancier
                                (LeverancierId, ProductId, DatumLevering, Aantal, DatumEerstVolgendeLevering, IsActief, Opmerking, DatumAangemaakt, DatumGewijzigd)
                            VALUES
                                (p_LeverancierId, p_ProductId, CURDATE(), p_Aantal, p_DatumEerstVolgendeLevering, 1, NULL, SYSDATE(6), SYSDATE(6));

                            -- Verhoog de voorraad in het Magazijn
                            UPDATE Magazijn
                            SET AantalAanwezig = COALESCE(AantalAanwezig, 0) + p_Aantal,
                                DatumGewijzigd = SYSDATE(6)
                            WHERE ProductId = p_ProductId;

                            COMMIT;

                            SET p_ResultCode = 0;
                            SET p_ResultMessage = 'Levering succesvol toegevoegd';
                        END IF;
                    END IF;
                END IF;
            END$$

CREATE PROCEDURE `sp_WijzigLeverancier`(
    IN p_Id INT UNSIGNED, IN p_Naam VARCHAR(50), IN p_ContactPersoon VARCHAR(50),
    IN p_LeverancierNummer VARCHAR(15), IN p_Mobiel VARCHAR(12),
    IN p_Straat VARCHAR(50), IN p_Huisnummer INT UNSIGNED,
    IN p_Postcode VARCHAR(10), IN p_Stad VARCHAR(50), IN p_SimuleerStoring BOOLEAN
)
BEGIN
    DECLARE v_ContactId INT UNSIGNED;
    DECLARE v_Gevonden BOOLEAN DEFAULT TRUE;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_Gevonden = FALSE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT ContactId INTO v_ContactId FROM Leverancier WHERE Id = p_Id FOR UPDATE;
    IF NOT v_Gevonden THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Leverancier bestaat niet';
    END IF;

    IF v_ContactId IS NULL THEN
        INSERT INTO Contact (Straat, Huisnummer, Postcode, Stad)
        VALUES (p_Straat, p_Huisnummer, p_Postcode, p_Stad);
        SET v_ContactId = LAST_INSERT_ID();
    ELSE
        UPDATE Contact SET Straat = p_Straat, Huisnummer = p_Huisnummer,
            Postcode = p_Postcode, Stad = p_Stad, DatumGewijzigd = CURRENT_TIMESTAMP(6)
        WHERE Id = v_ContactId;
    END IF;

    UPDATE Leverancier SET Naam = p_Naam, ContactPersoon = p_ContactPersoon,
        LeverancierNummer = p_LeverancierNummer, Mobiel = p_Mobiel,
        ContactId = v_ContactId, DatumGewijzigd = CURRENT_TIMESTAMP(6)
    WHERE Id = p_Id;

    IF p_SimuleerStoring THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gesimuleerde opslagstoring';
    END IF;

    COMMIT;
END$$

DELIMITER ;
