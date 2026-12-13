<?php

use App\Http\Requests\UpdateLeverancierRequest;
use App\Models\LeverancierBeheer;
use App\Models\User;
use Illuminate\Support\Facades\DB;

afterEach(function () {
    DB::setDefaultConnection('sqlite');
});

function gebruikLeveranciersTestdatabase(): void
{
    $database = env('JAMIN_MYSQL_TEST_DATABASE');
    if (! is_string($database) || ! preg_match('/^jamin_[a-z0-9_]+_test$/D', $database)) {
        test()->markTestSkipped('Stel JAMIN_MYSQL_TEST_DATABASE in op een gemigreerde MySQL-testdatabase.');
    }

    config(['database.connections.mysql.database' => $database, 'database.connections.mysql.url' => null]);
    DB::setDefaultConnection('mysql');
}

function leveranciersFormulier(int $id): array
{
    return array_intersect_key((array) app(LeverancierBeheer::class)->details($id), UpdateLeverancierRequest::VELDEN);
}

test('beheer is afgeschermd en manager ziet de link op het dashboard', function () {
    $this->get(route('leverancier.beheer.index'))->assertRedirect(route('login'));
    $this->actingAs(User::factory()->make(['role' => 'magazijnmedewerker']))
        ->get(route('leverancier.beheer.index'))->assertForbidden();
    $this->actingAs(User::factory()->make(['role' => 'manager']))
        ->get(route('dashboard'))->assertOk()->assertSee('Wijzigen Leveranciers');
});

test('de rol manager wordt herkend ongeacht hoofdletters of spaties', function (string $rol) {
    $this->actingAs(User::factory()->make(['role' => $rol]))
        ->get(route('dashboard'))->assertOk()->assertSee('Wijzigen Leveranciers');
})->with(['Manager', 'MANAGER', ' manager ']);

test('een klant en een magazijnmedewerker zien de link wijzigen leveranciers niet', function (string $rol) {
    $this->actingAs(User::factory()->make(['role' => $rol]))
        ->get(route('dashboard'))->assertOk()->assertDontSee('Wijzigen Leveranciers');
})->with(['klant', 'magazijnmedewerker']);

test('mysql levert vier leveranciers op de eerste pagina en twee op de tweede', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make(['role' => 'manager']));

    $this->get(route('leverancier.beheer.index'))->assertOk()
        ->assertViewHas('leveranciers', fn ($pagina) => $pagina->count() === 4 && $pagina->total() === 6)
        ->assertSee('Volgende')->assertSee('Astra Sweets')->assertDontSee('De Bron');
    $this->get(route('leverancier.beheer.index', ['page' => 2]))->assertOk()
        ->assertViewHas('leveranciers', fn ($pagina) => $pagina->count() === 2)
        ->assertSee('Vorige')->assertSee('De Bron')->assertDontSee('Astra Sweets');
});

test('astra sweets slaat mobiel en straat op en toont de succesmelding', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make(['role' => 'manager']));

    $voor = leveranciersFormulier(2);
    $this->get(route('leverancier.beheer.edit', 2))->assertOk()->assertSee($voor['Straat']);

    try {
        $this->followingRedirects()->patch(route('leverancier.beheer.update', 2), array_replace($voor, [
            'Mobiel' => '06-39398825', 'Straat' => 'Den Dolderlaan',
        ]))->assertOk()->assertSee('De wijzigingen zijn doorgevoerd')->assertSee('3000');

        $this->assertDatabaseHas('Leverancier', ['Id' => 2, 'Mobiel' => '06-39398825'], 'mysql');
        $this->assertDatabaseHas('Contact', ['Id' => 2, 'Straat' => 'Den Dolderlaan'], 'mysql');
        $this->get(route('leverancier.beheer.show', 2))->assertOk()
            ->assertSee('Astra Sweets')->assertSee('06-39398825')->assertSee('Den Dolderlaan');
    } finally {
        app(LeverancierBeheer::class)->wijzig(2, $voor, false);
    }
});

test('de bron toont de foutmelding en mysql draait beide tabelwijzigingen terug', function (string $omgeving) {
    gebruikLeveranciersTestdatabase();
    app()->instance('env', $omgeving);
    $this->actingAs(User::factory()->make(['role' => 'manager']));

    $voor = leveranciersFormulier(5);
    $this->withSession(['_token' => 'test-token'])->followingRedirects()->patch(route('leverancier.beheer.update', ['leverancierId' => 5, 'page' => 2]), array_replace($voor, [
        '_token' => 'test-token', 'Mobiel' => '06-39398825', 'Straat' => 'Ongeldige opslagproef',
    ]))->assertOk()
        ->assertSee('Door een technische storing is het niet mogelijk de wijziging door te voeren. Probeer het op een later moment nog eens')
        ->assertSee('3000')->assertSee(route('leverancier.beheer.show', ['leverancierId' => 5, 'page' => 2]));

    expect(leveranciersFormulier(5))->toBe($voor);
    $this->get(route('leverancier.beheer.show', 5))->assertOk()->assertSee($voor['Mobiel']);
})->with(['testing', 'local', 'production']);

test('ongeldige invoer wordt geweigerd voordat mysql gegevens opslaat', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make(['role' => 'manager']));

    $voor = leveranciersFormulier(2);
    $this->from(route('leverancier.beheer.edit', 2))
        ->patch(route('leverancier.beheer.update', 2), array_replace($voor, ['Mobiel' => 'ongeldig', 'Huisnummer' => -1]))
        ->assertRedirect(route('leverancier.beheer.edit', 2))->assertSessionHasErrors(['Mobiel', 'Huisnummer']);

    expect(leveranciersFormulier(2))->toBe($voor);
});

test('bestaande leveranciersroutes en levering gebruiken hun eerdere procedures', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make());

    $this->get(route('leverancier.overzicht'))->assertOk()->assertSee('Volgende')->assertDontSee('Quality Street')
        ->assertViewHas('leveranciers', fn ($pagina) => $pagina->count() === 4 && $pagina->total() === 6);
    $this->get(route('leverancier.overzicht', ['page' => 2]))->assertOk()->assertSee('Vorige')->assertSee('Quality Street');
    $this->get(route('leverancier.geleverde-producten', 1))->assertOk()->assertSee('Mintnopjes');
    $this->get(route('leverancier.geleverde-producten', [1, 'page' => 2]))->assertOk()
        ->assertViewHas('geenProducten', false);
    $this->get(route('leverancier.geleverde-producten', 6))->assertOk()
        ->assertSee('Dit bedrijf heeft tot nu toe geen producten geleverd aan Jamin');
    $this->get(route('levering.formulier', [4, 10]))->assertOk()->assertSee('Winegums');
    $this->get(route('levering.formulier', [1, 10]))->assertNotFound();
    $this->post(route('levering.opslaan', [4, 10]), ['aantal' => 10, 'datum_eerstvolgende_levering' => '2026-12-01'])
        ->assertOk()->assertSee('Het product Winegums van de leverancier Basset wordt niet meer geproduceerd')->assertSee('4000');
});

test('een ontbrekende leverancier geeft een 404 bij lezen en geldig wijzigen', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make(['role' => 'manager']));

    $this->get(route('leverancier.beheer.show', 255))->assertNotFound();
    $this->get(route('leverancier.beheer.edit', 255))->assertNotFound();
    $this->patch(route('leverancier.beheer.update', 255), leveranciersFormulier(2))->assertNotFound();
});

test('de storing bij de bron werkt zonder extra instelling en andere leveranciers blijven werken', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make(['role' => 'manager']));
    $deBron = leveranciersFormulier(5);
    $venco = leveranciersFormulier(1);

    try {
        $this->followingRedirects()->patch(route('leverancier.beheer.update', 5), array_replace($deBron, ['Mobiel' => '06-39398825']))
            ->assertOk()->assertSee('Door een technische storing is het niet mogelijk de wijziging door te voeren');
        expect(leveranciersFormulier(5))->toBe($deBron);

        $this->followingRedirects()->patch(route('leverancier.beheer.update', 1), array_replace($venco, ['Mobiel' => '06-11111111']))
            ->assertOk()->assertSee('De wijzigingen zijn doorgevoerd');
        $this->assertDatabaseHas('Leverancier', ['Id' => 1, 'Mobiel' => '06-11111111'], 'mysql');
    } finally {
        app(LeverancierBeheer::class)->wijzig(1, $venco, false);
    }
});

test('een databasefout tijdens opslaan draait ook de eerdere contactwijziging terug', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make(['role' => 'manager']));
    $voor = leveranciersFormulier(2);
    DB::unprepared("CREATE TRIGGER test_weiger_leveranciersupdate BEFORE UPDATE ON Leverancier
        FOR EACH ROW SIGNAL SQLSTATE '23000' SET MESSAGE_TEXT = 'Test van databasefout'");

    try {
        $this->followingRedirects()->patch(route('leverancier.beheer.update', 2), array_replace($voor, [
            'Mobiel' => '06-39398825', 'Straat' => 'Tijdelijke straat',
        ]))->assertOk()
            ->assertSee('Door een technische storing is het niet mogelijk de wijziging door te voeren. Probeer het op een later moment nog eens');
        expect(leveranciersFormulier(2))->toBe($voor);
    } finally {
        DB::unprepared('DROP TRIGGER test_weiger_leveranciersupdate');
    }
});

test('een actieve levering verhoogt de voorraad en voegt een leveringsrecord toe', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make());
    $magazijn = DB::table('Magazijn')->where('ProductId', 1);
    $voorraad = (array) $magazijn->first();
    $leveringen = DB::table('ProductPerLeverancier')->where('ProductId', 1)->where('LeverancierId', 1);
    $nieuweLevering = (clone $leveringen)->whereNotIn('Id', $leveringen->pluck('Id'));

    try {
        $this->post(route('levering.opslaan', [1, 1]), ['aantal' => 10, 'datum_eerstvolgende_levering' => '2026-12-01'])
            ->assertRedirect(route('leverancier.geleverde-producten', 1));
        expect($nieuweLevering->count())->toBe(1)
            ->and((int) $magazijn->value('AantalAanwezig'))->toBe((int) $voorraad['AantalAanwezig'] + 10);
    } finally {
        $nieuweLevering->delete();
        $magazijn->update(['AantalAanwezig' => $voorraad['AantalAanwezig'], 'DatumGewijzigd' => $voorraad['DatumGewijzigd']]);
    }
});

test('geleverde producten tonen vier verschillende producten en een tweede pagina', function () {
    gebruikLeveranciersTestdatabase();
    $this->actingAs(User::factory()->make());

    DB::beginTransaction();
    try {
        $voorbeeld = (array) DB::table('ProductPerLeverancier')->find(1);
        DB::table('ProductPerLeverancier')->insert([
            array_replace($voorbeeld, ['Id' => 201, 'ProductId' => 4]),
            array_replace($voorbeeld, ['Id' => 202, 'ProductId' => 5]),
        ]);

        $eerstePagina = $this->get(route('leverancier.geleverde-producten', 1))->assertOk()
            ->assertSee('Volgende')->viewData('producten');
        $tweedePagina = $this->get($eerstePagina->nextPageUrl())->assertOk()->assertSee('Vorige')->viewData('producten');

        expect($eerstePagina->count())->toBe(4)
            ->and($eerstePagina->total())->toBe(5)
            ->and($tweedePagina->count())->toBe(1)
            ->and($tweedePagina->previousPageUrl())->toBe(route('leverancier.geleverde-producten', [1, 'page' => 1]));
    } finally {
        DB::rollBack();
    }
});
