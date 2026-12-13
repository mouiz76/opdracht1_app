<?php

use App\Models\LeverancierBeheer;

test('offsetVoorPagina berekent het startrecord met maximaal 4 leveranciers per pagina', function (int $pagina, int $verwachteOffset) {
    $leveranciers = new LeverancierBeheer;

    expect($leveranciers->offsetVoorPagina($pagina))->toBe($verwachteOffset);
})->with([
    'pagina 1 begint bij record 0' => [1, 0],
    'pagina 2 begint bij record 4' => [2, 4],
    'pagina 3 begint bij record 8' => [3, 8],
    'pagina 0 telt als pagina 1' => [0, 0],
    'een negatieve pagina telt als pagina 1' => [-5, 0],
]);

test('heeftTechnischeStoring geeft alleen voor De Bron een storing', function () {
    $leveranciers = new LeverancierBeheer;

    expect($leveranciers->heeftTechnischeStoring('De Bron'))->toBeTrue()
        ->and($leveranciers->heeftTechnischeStoring(' De Bron '))->toBeTrue()
        ->and($leveranciers->heeftTechnischeStoring('Astra Sweets'))->toBeFalse()
        ->and($leveranciers->heeftTechnischeStoring('Venco'))->toBeFalse()
        ->and($leveranciers->heeftTechnischeStoring(''))->toBeFalse();
});
