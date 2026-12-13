# Backend Opdracht 4 – Overzicht Allergenen

## Installatie en gebruik

1. Start MySQL en voer `php artisan migrate --seed` uit. Bestaande gegevens blijven staan. De 17 oorspronkelijke leveringen krijgen de datums uit de opdracht (april 2023).
2. Voer `npm run build` uit en start de applicatie met `php artisan serve`.
3. Log in met `manager@jamin.nl` en wachtwoord `password`.
4. Klik op de homepage op **Overzicht Allergenen**.

## Scenario's

| Scenario | Stappen | Resultaat |
|---|---|---|
| 01 | Kies Lactose en klik op **Maak selectie** | Honingdrop, Kruis Drop en Zoute Ruitjes |
| 02 | Klik daarna op **?** bij Kruis Drop | Alle gegevens van De Bron |
| 03 | Kies Soja en klik op **?** bij Drop ninja's | Hom Ken Food met "Er zijn geen adresgegevens bekent" |

## Producten

| Product | Bestand |
|---|---|
| Klasse-diagram | [Klasse-diagram-Opdracht-4.png](Klasse-diagram-Opdracht-4.png) |
| Create-script database | [Create-script-Jamin-Opdracht-4.sql](Create-script-Jamin-Opdracht-4.sql) |
| Stored procedures van opdracht 4 | [opdracht4-procedures.sql](../db/opdracht4-procedures.sql) |
| Alle stored procedures | [alle-procedures.sql](../db/alle-procedures.sql) |
| Database specificatie | [Database-Specificatie-Tabellen-Opdracht-4.docx](Database-Specificatie-Tabellen-Opdracht-4.docx) |
| Testplan | [Testplan-Opdracht-4.docx](Testplan-Opdracht-4.docx) |
| Testrapport | [Testrapport-Opdracht-4.docx](Testrapport-Opdracht-4.docx) |
| Unittests | [AllergeenOverzichtTest.php](../tests/Unit/AllergeenOverzichtTest.php) en [screenshot](Unittests-Opdracht-4.png) |

## Tests

Voer de unittests uit met `vendor/bin/pest tests/Unit`. De featuretests voor MySQL
gebruiken een apart, gemigreerd schema waarvan de naam begint met `jamin_` en
eindigt op `_test`. Zet die naam in `JAMIN_MYSQL_TEST_DATABASE` en voer
`php artisan test` uit. Zonder deze instelling worden de MySQL-tests overgeslagen.
