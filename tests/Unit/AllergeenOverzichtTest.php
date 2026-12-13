<?php

use App\Models\AllergeenOverzicht;

test('heeftAdresgegevens is alleen waar als stad, straat en huisnummer bekend zijn', function (?string $stad, ?string $straat, ?int $huisnummer, bool $verwacht) {
    $leverancier = (object) ['Stad' => $stad, 'Straat' => $straat, 'Huisnummer' => $huisnummer];

    expect((new AllergeenOverzicht)->heeftAdresgegevens($leverancier))->toBe($verwacht);
})->with([
    'De Bron heeft een adres' => ['Lunteren', 'Leon van Bonstraat', 213, true],
    'Hom Ken Food heeft geen adres' => [null, null, null, false],
    'een adres zonder huisnummer is niet compleet' => ['Lunteren', 'Leon van Bonstraat', null, false],
]);

test('voorraadTekst toont het aantal of onbekend', function (?int $aantal, string $verwacht) {
    expect((new AllergeenOverzicht)->voorraadTekst($aantal))->toBe($verwacht);
})->with([
    'voorraad van Kruis Drop' => [467, '467'],
    'een lege voorraad is nul' => [0, '0'],
    'geen magazijngegevens' => [null, 'Onbekend'],
]);
