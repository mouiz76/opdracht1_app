# Klasse-diagram – User story 01 Wijzigen leverancier

![Klasse-diagram](Klasse-diagram.png)

Bronbestand: [Klasse-diagram.svg](Klasse-diagram.svg)

```mermaid
classDiagram
    direction TB

    class Controller {
        <<abstract>>
    }
    class FormRequest {
        <<Laravel>>
        +rules() array
        +validated() array
    }
    class AppServiceProvider {
        +register() void
        +boot() void
    }
    class LeverancierBeheerController {
        -LeverancierBeheer leveranciers
        +__construct(LeverancierBeheer leveranciers)
        +index(Request request) View
        +show(int leverancierId) View
        +edit(int leverancierId) View
        +update(UpdateLeverancierRequest request, int leverancierId) RedirectResponse
        -formulierView(string view, int leverancierId) View
    }
    class UpdateLeverancierRequest {
        +array VELDEN$
        +rules() array
        +attributes() array
        +messages() array
    }
    class User {
        +string name
        +string email
        -string password
        +string role
        +array ROLLEN$
        +isManager() bool
    }
    class LeverancierBeheer {
        <<model>>
        +int PER_PAGINA$ = 4
        +string LEVERANCIER_MET_STORING$ = 'De Bron'
        +pagina(int pagina) LengthAwarePaginator
        +offsetVoorPagina(int pagina) int
        +heeftTechnischeStoring(string leverancierNaam) bool
        +details(int id) object
        +wijzig(int id, array gegevens, bool simuleerStoring) void
    }
    class Leverancier {
        <<tabel>>
        +TINYINT Id PK
        +VARCHAR(50) Naam
        +VARCHAR(50) ContactPersoon
        +VARCHAR(15) LeverancierNummer
        +VARCHAR(12) Mobiel
        +INT ContactId FK
        +BIT IsActief
        +VARCHAR(250) Opmerking
        +DATETIME(6) DatumAangemaakt
        +DATETIME(6) DatumGewijzigd
    }
    class Contact {
        <<tabel>>
        +INT Id PK
        +VARCHAR(50) Straat
        +INT Huisnummer
        +VARCHAR(10) Postcode
        +VARCHAR(50) Stad
        +BIT IsActief
        +VARCHAR(250) Opmerking
        +DATETIME(6) DatumAangemaakt
        +DATETIME(6) DatumGewijzigd
    }

    Controller <|-- LeverancierBeheerController
    FormRequest <|-- UpdateLeverancierRequest
    LeverancierBeheerController ..> UpdateLeverancierRequest : valideert met
    LeverancierBeheerController "1" --> "1" LeverancierBeheer : gebruikt
    AppServiceProvider ..> User : Gate wijzig-leveranciers / isManager()
    LeverancierBeheer ..> Leverancier : CALL sp_* via PDO
    Leverancier "0..1" -- "1" Contact : ContactId
```

## Toelichting

- **LeverancierBeheerController** (controller) regelt de vier schermen: overzicht,
  details, wijzigformulier en opslaan.
- **UpdateLeverancierRequest** valideert de acht velden van het wijzigformulier.
- **LeverancierBeheer** (model) roept via PDO de stored procedures
  `sp_GetLeveranciersPagina`, `sp_GetLeverancierDetails` en `sp_WijzigLeverancier` aan.
  `offsetVoorPagina()` berekent de paginering (4 per pagina) en
  `heeftTechnischeStoring()` bepaalt het unhappy scenario voor De Bron.
- **User** en **AppServiceProvider**: alleen een gebruiker met de rol *manager*
  (`isManager()`) mag via de gate `wijzig-leveranciers` leveranciers wijzigen.
- **Leverancier** en **Contact** zijn de MySQL-tabellen. Een leverancier verwijst via
  `ContactId` naar precies één contactrecord.
