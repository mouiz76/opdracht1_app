DELIMITER $$

CREATE PROCEDURE IF NOT EXISTS sp_GetLeveranciersOverzichtPagina(IN p_Offset INT UNSIGNED)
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

CREATE PROCEDURE IF NOT EXISTS sp_GetGeleverdeProductenPagina(IN p_LeverancierId TINYINT UNSIGNED, IN p_Offset INT UNSIGNED)
BEGIN
    SELECT p.Id AS ProductId, p.Naam AS ProductNaam, p.Barcode, p.IsActief,
           m.VerpakkingsEenheidInKg, m.AantalAanwezig,
           MAX(ppl.DatumLevering) AS LaatsteLeverdatum
    FROM ProductPerLeverancier ppl
    INNER JOIN Product p ON p.Id = ppl.ProductId
    INNER JOIN Magazijn m ON m.ProductId = p.Id
    WHERE ppl.LeverancierId = p_LeverancierId
    GROUP BY p.Id, p.Naam, p.Barcode, p.IsActief, m.VerpakkingsEenheidInKg, m.AantalAanwezig
    ORDER BY m.AantalAanwezig DESC, p.Id ASC, m.VerpakkingsEenheidInKg ASC
    LIMIT 4 OFFSET p_Offset;

    SELECT COUNT(*) AS Totaal
    FROM (
        SELECT DISTINCT p.Id, m.VerpakkingsEenheidInKg, m.AantalAanwezig
        FROM ProductPerLeverancier ppl
        INNER JOIN Product p ON p.Id = ppl.ProductId
        INNER JOIN Magazijn m ON m.ProductId = p.Id
        WHERE ppl.LeverancierId = p_LeverancierId
    ) AS Producten;
END$$

DELIMITER ;
