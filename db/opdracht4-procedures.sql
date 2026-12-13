DELIMITER $$

DROP PROCEDURE IF EXISTS sp_GetAllergenen$$

CREATE PROCEDURE sp_GetAllergenen()
BEGIN
    SELECT Id, Naam
    FROM Allergeen
    WHERE IsActief = 1
    ORDER BY Naam;
END$$

DROP PROCEDURE IF EXISTS sp_GetProductenMetAllergenenPagina$$

-- p_AllergeenId NULL betekent: alle allergenen.
CREATE PROCEDURE sp_GetProductenMetAllergenenPagina(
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

DROP PROCEDURE IF EXISTS sp_GetLeverancierGegevensVanProduct$$

CREATE PROCEDURE sp_GetLeverancierGegevensVanProduct(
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

-- Magazijn is een LEFT JOIN: Drop ninja's heeft wel een levering, maar geen magazijnregel.
DROP PROCEDURE IF EXISTS sp_GetGeleverdeProductenPagina$$

CREATE PROCEDURE sp_GetGeleverdeProductenPagina(IN p_LeverancierId TINYINT UNSIGNED, IN p_Offset INT UNSIGNED)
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

DELIMITER ;
