-- Nieuwe testdata van opdracht 4. Het script kan veilig vaker worden uitgevoerd.

INSERT INTO Product (Naam, Barcode, DatumAangemaakt, DatumGewijzigd)
SELECT 'Drop ninja''s', '8719587323277', SYSDATE(6), SYSDATE(6)
WHERE NOT EXISTS (SELECT 1 FROM Product WHERE Barcode = '8719587323277');

-- ContactId blijft NULL: van deze leverancier zijn geen adresgegevens bekend.
INSERT INTO Leverancier (Naam, ContactPersoon, LeverancierNummer, Mobiel, DatumAangemaakt, DatumGewijzigd, ContactId)
SELECT 'Hom Ken Food', 'Hom Ken', 'L1029234599', '06-23458477', SYSDATE(6), SYSDATE(6), NULL
WHERE NOT EXISTS (SELECT 1 FROM Leverancier WHERE LeverancierNummer = 'L1029234599');

INSERT INTO ProductPerAllergeen (ProductId, AllergeenId, DatumAangemaakt, DatumGewijzigd)
SELECT p.Id, a.Id, SYSDATE(6), SYSDATE(6)
FROM Product p
INNER JOIN Allergeen a ON a.Naam = 'Soja'
WHERE p.Barcode = '8719587323277'
  AND NOT EXISTS (SELECT 1 FROM ProductPerAllergeen ppa WHERE ppa.ProductId = p.Id AND ppa.AllergeenId = a.Id);

INSERT INTO ProductPerLeverancier (LeverancierId, ProductId, DatumLevering, Aantal, DatumEerstVolgendeLevering, DatumAangemaakt, DatumGewijzigd)
SELECT l.Id, p.Id, '2023-04-14', 20, NULL, SYSDATE(6), SYSDATE(6)
FROM Product p
INNER JOIN Leverancier l ON l.LeverancierNummer = 'L1029234599'
WHERE p.Barcode = '8719587323277'
  AND NOT EXISTS (SELECT 1 FROM ProductPerLeverancier ppl WHERE ppl.ProductId = p.Id AND ppl.LeverancierId = l.Id);

-- Zet alleen de 17 oorspronkelijke leveringen op de datums uit de opdracht (april 2023).
UPDATE ProductPerLeverancier
SET DatumLevering = DATE_SUB(DatumLevering, INTERVAL 18 MONTH),
    DatumEerstVolgendeLevering = DATE_SUB(DatumEerstVolgendeLevering, INTERVAL 18 MONTH)
WHERE Id <= 17 AND DatumLevering BETWEEN '2024-10-09' AND '2024-10-21';
