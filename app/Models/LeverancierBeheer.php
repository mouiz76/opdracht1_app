<?php

namespace App\Models;

use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\DB;

class LeverancierBeheer
{
    public const PER_PAGINA = 4;

    /**
     * Leverancier waarbij scenario_02 van user story 01 een technische storing laat zien.
     */
    public const LEVERANCIER_MET_STORING = 'De Bron';

    public function pagina(int $pagina): LengthAwarePaginator
    {
        $pagina = min(max($pagina, 1), 1073741824);
        [$leveranciers, $totalen] = DB::selectResultSets('CALL sp_GetLeveranciersPagina(?)', [
            $this->offsetVoorPagina($pagina),
        ]);

        return new LengthAwarePaginator($leveranciers, (int) $totalen[0]->Totaal, self::PER_PAGINA, $pagina, [
            'path' => route('leverancier.beheer.index'),
        ]);
    }

    /**
     * Bereken vanaf welk record de opgevraagde pagina begint. Een pagina kleiner dan 1 telt als pagina 1.
     */
    public function offsetVoorPagina(int $pagina): int
    {
        return (max($pagina, 1) - 1) * self::PER_PAGINA;
    }

    /**
     * Bepaal of het opslaan voor deze leverancier mislukt door een technische storing (scenario_02).
     */
    public function heeftTechnischeStoring(string $leverancierNaam): bool
    {
        return trim($leverancierNaam) === self::LEVERANCIER_MET_STORING;
    }

    public function details(int $id): ?object
    {
        return DB::selectOne('CALL sp_GetLeverancierDetails(?)', [$id]);
    }

    /**
     * @param  array{Naam: string, ContactPersoon: string, LeverancierNummer: string, Mobiel: string, Straat: string, Huisnummer: int|string, Postcode: string, Stad: string}  $gegevens
     */
    public function wijzig(int $id, array $gegevens, bool $simuleerStoring): void
    {
        DB::statement('CALL sp_WijzigLeverancier(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
            $id, $gegevens['Naam'], $gegevens['ContactPersoon'], $gegevens['LeverancierNummer'],
            $gegevens['Mobiel'], $gegevens['Straat'], $gegevens['Huisnummer'], $gegevens['Postcode'],
            $gegevens['Stad'], (int) $simuleerStoring,
        ]);
    }
}
