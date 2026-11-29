# Backend Opdracht 3 – Jamin

## Installatie en gebruik

1. Maak met `mysqldump --single-transaction --routines --no-tablespaces` een back-up van je bestaande MySQL-schema. Bewaar de back-up buiten de repository.
2. Start MySQL en voer in het Laravel-project `php artisan migrate` uit.
3. Bouw de frontend met `npm run build` en start Laravel met `php artisan serve`.
4. Log in als manager of met een bestaande beheerder. Open **Wijzigen Leveranciers** op het dashboard.

Gebruik [Create-script-Jamin.sql](Create-script-Jamin.sql) als afzonderlijke
database-export voor een leeg MySQL-schema. Het script bevat de zeven
domeintabellen, testgegevens, zes foreign keys en negen procedures.
Laravel maakt bij een volledige installatie ook de eigen frameworktabellen aan.
Het exportbestand bevat uitsluitend domeingegevens uit een vers gemigreerde
testdatabase. Voor de eerdere opdrachten gebruikt de export de bestaande
projectfixtures, waaronder de leveringshistorie, en voor opdracht 3 de zes
contactrecords uit de projectfixture. De dubbele bron-ID 14 is gecorrigeerd met
ID 14 voor de levering van 10 oktober 2024 en ID 15 voor de levering van
19 oktober 2024. Alle 17 leveringen zijn behouden.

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

Voor scenario 2 zet je lokaal `APP_ENV=local` en
`JAMIN_SIMULEER_LEVERANCIERSSTORING=true` in `.env`. Gebruik voor de demo een
apart schema met de testgegevens en een manageraccount. Voer `php artisan config:clear`
uit en herstart `php artisan serve`. Bij De Bron met mobielnummer `06-39398825`
veroorzaakt de procedure een SQL-fout vlak voor de commit en draait MySQL beide
tabelwijzigingen terug. De instelling werkt alleen in `local` en `testing`.
Zet de instelling na de demo terug op `false`.

Opdracht 1 leest via Eloquent, met joins en databasepaginering. De overzichten
van opdrachten 2 en 3 gebruiken PDO via Laravel en geparametriseerde
procedureaanroepen. Elk overzicht toont maximaal vier records per pagina.

De [demo](../vids/opdracht3-jamin.mp4) toont de browserstappen, paginering en een
weergave van de MySQL-gegevens en relaties.

## Eindcontrole van 29 november 2026

| Eis | Status | Bestand en bewijs |
|---|---|---|
| Paginering in alle zes overzichten | Voltooid | `MagazijnController`, `LeverancierController` en `LeverancierBeheer`. Pest bevestigde de limiet van vier en de volgende en vorige pagina. |
| Astra Sweets wijzigen | Voltooid | `LeverancierBeheerController` en `sp_WijzigLeverancier`. Chrome toonde de exacte succesmelding en keerde na circa 3,13 seconden terug. MySQL bevatte beide nieuwe waarden. |
| Storing bij De Bron en rollback | Voltooid | `LeverancierBeheerController` en `db/opdracht3-procedures.sql`. Chrome toonde de exacte foutmelding en keerde na circa 3,05 seconden terug. Pest bevestigde rollback van beide tabellen bij simulatie en bij een fout uit een MySQL-trigger. Productiemodus negeerde de simulatie. |
| MVC, OOP, PDO en MySQL | Voltooid | `routes/web.php`, controllers, modellen, Blade en de gebonden procedureaanroepen. De afzonderlijke SQL-import bevestigde negen procedures. |
| Database, kolommen en relaties | Voltooid | [Specificatie](Database-Specificatie-Tabellen.docx) en [export](Create-script-Jamin.sql). MySQL bevestigde zeven tabellen, vier systeemvelden per tabel, zes foreign keys, zes gekoppelde leveranciers en 17 unieke leveringen. |
| Vier schermen, acht velden en navigatie | Voltooid | `dashboard.blade.php` en de drie views in `leverancier/beheer`. Gecontroleerd via Blade, Chrome en de video. |
| Vergelijking met officiële wireframes en originele testdata | Niet gecontroleerd | Die bronnen waren niet beschikbaar in de projectmap. De aanwezige projectfixtures, schermen en de aangeleverde opdrachttekst zijn gecontroleerd. |
| Testen en Nederlandstalige documentatie | Voltooid | [Testplan](Testplan.docx), [testrapport](Testrapport.docx) en [klasse-diagram](Klasse-diagram.md). 45 Pest-tests met 183 asserties en 38 controles van opdracht 2 geslaagd. Een afzonderlijk docentenformat was niet beschikbaar. |
| SQL-create-script, procedures en export | Voltooid | [Volledige export](Create-script-Jamin.sql) en [losse procedures](../db/alle-procedures.sql) zijn succesvol geïmporteerd in afzonderlijke MySQL-schema's. |
| Video van maximaal 60 seconden | Voltooid | [Browserdemo](../vids/opdracht3-jamin.mp4). FFprobe mat 47,04 seconden. Beide meldingen en het overzicht van tabellen, relaties en waarden zijn zichtbaar. |
| Featurebranch en minimaal tien betekenisvolle commits | Voltooid | `feature_wijzigen_leverancier` bevat de implementatie, tests, migraties en inleverbestanden. |
| Nieuwe wijzigingen samenvoegen, publiceren en inleveren | Niet voltooid | De wijzigingen blijven op de featurebranch. Publicatie en Canvas-inlevering volgen afzonderlijk. |
