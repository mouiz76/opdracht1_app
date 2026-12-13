<?php

use App\Models\User;
use Illuminate\Support\Facades\DB;

afterEach(function () {
    DB::setDefaultConnection('sqlite');
});

function gebruikAllergenenTestdatabase(): void
{
    $database = env('JAMIN_MYSQL_TEST_DATABASE');
    if (! is_string($database) || ! preg_match('/^jamin_[a-z0-9_]+_test$/D', $database)) {
        test()->markTestSkipped('Stel JAMIN_MYSQL_TEST_DATABASE in op een gemigreerde MySQL-testdatabase.');
    }

    config(['database.connections.mysql.database' => $database, 'database.connections.mysql.url' => null]);
    DB::setDefaultConnection('mysql');
}

function allergeenManager(): User
{
    return User::factory()->make(['role' => 'manager']);
}

/**
 * @return array<int, string>
 */
function productnamen(mixed $response): array
{
    return array_column($response->viewData('producten')->items(), 'ProductNaam');
}

test('alleen de manager ziet de link en het overzicht allergenen', function () {
    $this->get(route('allergeen.overzicht'))->assertRedirect(route('login'));

    $this->actingAs(User::factory()->make(['role' => 'klant']));
    $this->get(route('dashboard'))->assertOk()->assertDontSee('Overzicht Allergenen');
    $this->get(route('allergeen.overzicht'))->assertForbidden();
    $this->get(route('allergeen.leverancier', 12))->assertForbidden();

    $this->actingAs(allergeenManager())->get(route('dashboard'))->assertOk()->assertSee('Overzicht Allergenen');
});

test('het overzicht toont alle allergenen op productnaam met vier records per pagina', function () {
    gebruikAllergenenTestdatabase();
    $this->actingAs(allergeenManager());

    $namen = [];
    foreach ([1 => 4, 2 => 4, 3 => 4, 4 => 1] as $pagina => $aantal) {
        $response = $this->get(route('allergeen.overzicht', ['page' => $pagina]))->assertOk()
            ->assertSee("Pagina {$pagina} van 4");
        expect(productnamen($response))->toHaveCount($aantal);
        array_push($namen, ...productnamen($response));
    }

    $gesorteerd = $namen;
    sort($gesorteerd);
    expect($namen)->toHaveCount(13)->toBe($gesorteerd);
});

test('scenario 01: de selectie lactose toont alleen producten met lactose', function () {
    gebruikAllergenenTestdatabase();

    $response = $this->actingAs(allergeenManager())->get(route('allergeen.overzicht', ['allergeen' => 4]))->assertOk()
        ->assertSee('<option value="4" selected>Lactose</option>', false);

    expect(productnamen($response))->toBe(['Honingdrop', 'Kruis Drop', 'Zoute Ruitjes'])
        ->and(array_unique(array_column($response->viewData('producten')->items(), 'AllergeenNaam')))->toBe(['Lactose']);
});

test('het gekozen allergeen blijft behouden in de paginering', function () {
    gebruikAllergenenTestdatabase();
    $this->actingAs(allergeenManager());

    DB::beginTransaction();
    try {
        DB::table('ProductPerAllergeen')->insert([
            'ProductId' => 1, 'AllergeenId' => 5, 'DatumAangemaakt' => now(), 'DatumGewijzigd' => now(),
        ]);
        $eerstePagina = $this->get(route('allergeen.overzicht', ['allergeen' => 5]))->assertOk()->viewData('producten');
        expect($eerstePagina->count())->toBe(4)->and($eerstePagina->total())->toBe(5);

        $tweedePagina = $this->get($eerstePagina->nextPageUrl())->assertOk();
        expect(productnamen($tweedePagina))->toBe(['Zoute Ruitjes'])
            ->and($tweedePagina->viewData('allergeenId'))->toBe(5);
    } finally {
        DB::rollBack();
    }
});

test('scenario 02: kruis drop toont alle gegevens van leverancier de bron', function () {
    gebruikAllergenenTestdatabase();

    $this->actingAs(allergeenManager())->get(route('allergeen.leverancier', ['productId' => 12, 'allergeen' => 4]))->assertOk()
        ->assertSeeInOrder(['Kruis Drop', 'De Bron', 'Remco Veenstra', '06-34291234', 'Lunteren', 'Leon van Bonstraat', '213'])
        ->assertDontSee('Er zijn geen adresgegevens bekent')
        ->assertSee(route('allergeen.overzicht', ['allergeen' => 4]));
});

test('scenario 03: drop ninjas toont de leverancier zonder adresgegevens', function () {
    gebruikAllergenenTestdatabase();
    $this->actingAs(allergeenManager());

    $overzicht = $this->get(route('allergeen.overzicht', ['allergeen' => 5]))->assertOk()->assertSee('Onbekend');
    expect(productnamen($overzicht))->toBe(["Drop ninja's", 'Turtles', 'Zoute Rijen', 'Zoute Ruitjes']);

    $this->get(route('allergeen.leverancier', $overzicht->viewData('producten')->items()[0]->ProductId))->assertOk()
        ->assertSeeInOrder(['Hom Ken Food', 'Hom Ken', '06-23458477', 'Er zijn geen adresgegevens bekent']);
});

test('ongeldige invoer gaat terug naar het overzicht met een melding', function (array $invoer, string $melding) {
    gebruikAllergenenTestdatabase();

    $this->actingAs(allergeenManager())->followingRedirects()->get(route('allergeen.overzicht', $invoer))
        ->assertOk()->assertSee($melding);
})->with([
    'tekst als allergeen' => [['allergeen' => 'lactose'], 'Kies een geldig allergeen uit de lijst.'],
    'onbekend allergeen' => [['allergeen' => 99], 'Kies een geldig allergeen uit de lijst.'],
    'negatieve pagina' => [['page' => -1], 'Deze pagina bestaat niet.'],
]);

test('een onbekend product geeft een 404', function () {
    gebruikAllergenenTestdatabase();

    $this->actingAs(allergeenManager())->get(route('allergeen.leverancier', 999))->assertNotFound();
});

test('een databasefout toont een nette storingsmelding', function (string $route, array $parameters) {
    config(['database.connections.mysql.port' => 1, 'database.connections.mysql.url' => null]);
    DB::purge('mysql');
    DB::setDefaultConnection('mysql');

    $this->actingAs(allergeenManager())->get(route($route, $parameters))
        ->assertServiceUnavailable()->assertSee('Door een technische storing kunnen de gegevens niet worden getoond');
})->with([
    'overzicht' => ['allergeen.overzicht', []],
    'leverancier' => ['allergeen.leverancier', ['productId' => 12]],
]);

test('hom ken food toont drop ninjas bij de geleverde producten', function () {
    gebruikAllergenenTestdatabase();

    $leverancierId = DB::table('Leverancier')->where('LeverancierNummer', 'L1029234599')->value('Id');
    $this->actingAs(allergeenManager())->get(route('leverancier.geleverde-producten', $leverancierId))->assertOk()
        ->assertViewHas('geenProducten', false)->assertSee("Drop ninja's");
});
