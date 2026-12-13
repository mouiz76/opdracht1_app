# Backend Opdracht 3 – Jamin

## Installatie en gebruik

1. Maak met `mysqldump --single-transaction --routines --no-tablespaces` een back-up van je bestaande MySQL-schema. Bewaar de back-up buiten de repository.
2. Start MySQL en voer in het Laravel-project `php artisan migrate --seed` uit.
3. Bouw de frontend met `npm run build` en start Laravel met `php artisan serve`.
4. Log in met het manageraccount `manager@jamin.nl` (wachtwoord `password`) of
   registreer een nieuw account en kies bij **Rol** de optie **Manager**.
   Open daarna **Wijzigen Leveranciers** op de homepage.

Gebruik [Create-script-Jamin.sql](Create-script-Jamin.sql) als afzonderlijke
database-export voor een leeg MySQL-schema. Het script bevat de zeven
domeintabellen, testgegevens, zes foreign keys en negen procedures.
Laravel maakt bij een volledige installatie ook de eigen frameworktabellen aan.
Het exportbestand bevat de testgegevens uit opdracht 3, inclusief de
leveringsdatums uit april 2023. De dubbele bron-ID 14 is gecorrigeerd met
ID 14 voor de levering van 10 april 2023 en ID 15 voor de levering van
19 april 2023. Alle 17 leveringen zijn behouden.

De bestaande lokale database had 21 leveringen en zes gekoppelde leveranciers.
Na een lokale back-up is alleen de migratie voor de twee nieuwe procedures
uitgevoerd. Het aantal leveringen en koppelingen bleef gelijk.

Gebruik [alle-procedures.sql](../db/alle-procedures.sql) voor een schema waarin de
zeven tabellen al bestaan en de procedures nog moeten worden aangemaakt.
`db/db_jamin.sql` en `database/migrations/createscript.sql` zijn historische
scripts van opdracht 1. Gebruik voor een nieuwe installatie de Laravel-migraties
of de volledige domeinexport.

De bronbestanden voor de migratie staan in
[opdracht3-contact.sql](../db/opdracht3-contact.sql) en
[opdracht3-procedures.sql](../db/opdracht3-procedures.sql). De paginering voor
opdracht 2 staat in [leveranciers-paginering.sql](../db/leveranciers-paginering.sql).
Een nieuw
leveranciersrecord zonder contact kan bij de eerste adresopslag een contactrecord
krijgen. De unieke foreign key zorgt dat elk contact aan maximaal één
leverancier gekoppeld is.

## Tests en simulatie

Maak in MySQL een apart schema aan met de naam `jamin_opdracht3_test`. Draai
daarop de migraties, bijvoorbeeld in PowerShell:

```powershell
$env:DB_DATABASE = 'jamin_opdracht3_test'
php artisan migrate
Remove-Item Env:DB_DATABASE
$env:JAMIN_MYSQL_TEST_DATABASE = 'jamin_opdracht3_test'
php artisan test
```

De standaardtests gebruiken SQLite in het geheugen. De MySQL-featuretests slaan zichzelf over
als `JAMIN_MYSQL_TEST_DATABASE` ontbreekt. Ze gebruiken de MySQL-host en
inloggegevens uit de lokale Laravel-configuratie.

Scenario 2 werkt zonder extra instelling. `LeverancierBeheer::heeftTechnischeStoring()`
geeft voor De Bron `true`. De procedure `sp_WijzigLeverancier` voert dan beide
updates uit, geeft vlak voor de commit een SQL-fout en MySQL draait beide
tabelwijzigingen terug. De gebruiker ziet de storingsmelding en gaat na
3 seconden terug naar Leverancier Details.

Opdracht 1 leest via Eloquent, met joins en databasepaginering. De overzichten
van opdrachten 2 en 3 gebruiken PDO via Laravel en geparametriseerde
procedureaanroepen. Elk overzicht toont maximaal vier records per pagina.

De [demo](../vids/opdracht3-jamin.mp4) toont de browserstappen, paginering en een
weergave van de MySQL-gegevens en relaties.

## Verwerking feedback van 2 december 2026

| Feedback | Aanpassing |
|---|---|
| Niet de juiste gebruikersrol | Bij registratie kies je de rol uit een lijst (Manager, Magazijnmedewerker of Klant). De link **Wijzigen Leveranciers** is alleen zichtbaar voor de rol manager, ook als die met hoofdletters is opgeslagen. De seeder maakt het account `manager@jamin.nl` aan. |
| Geen happy en geen unhappy scenario | Scenario 1 (Astra Sweets) slaat Mobiel en Straatnaam op. Scenario 2 (De Bron) geeft altijd de storingsmelding en hoeft niet meer via `.env` aangezet te worden. Beide keren na 3 seconden terug naar Leverancier Details. |
| Tabel Contact ontbrak in de specificatie | [Database-Specificatie-Tabellen.docx](Database-Specificatie-Tabellen.docx) volgt het sjabloon en bevat alle zeven tabellen, ook Contact. |
| Klassendiagram niet compleet | [Klasse-diagram.md](Klasse-diagram.md) bevat de controller, het request, het model, de gebruiker, de entiteiten Leverancier en Contact en alle relaties. |
| Testplan en testrapport niet conform format | [Testplan.docx](Testplan.docx) en [Testrapport.docx](Testrapport.docx) volgen het format, met de kolommen TestId, Ik doe, Ik zie en Ik verwacht. |
| Geen unittests | `tests/Unit/LeverancierBeheerTest.php` test de methodes `offsetVoorPagina()` en `heeftTechnischeStoring()`. |
