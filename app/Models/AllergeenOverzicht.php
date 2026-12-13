<?php

namespace App\Models;

use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\DB;

class AllergeenOverzicht
{
    public const PER_PAGINA = 4;

    /**
     * @return array<int, object{Id: int, Naam: string}>
     */
    public function allergenen(): array
    {
        return DB::select('CALL sp_GetAllergenen()');
    }

    /**
     * Haal de producten met een allergeen op, gesorteerd op productnaam. Zonder allergeen-id komen alle allergenen terug.
     */
    public function producten(?int $allergeenId, int $pagina): LengthAwarePaginator
    {
        [$producten, $totalen] = DB::selectResultSets('CALL sp_GetProductenMetAllergenenPagina(?, ?, ?)', [
            $allergeenId, self::PER_PAGINA, $this->offsetVoorPagina($pagina),
        ]);

        return $this->paginator($producten, (int) $totalen[0]->Totaal, $pagina, route('allergeen.overzicht'))
            ->appends(array_filter(['allergeen' => $allergeenId]));
    }

    /**
     * @return array{product: ?object, leveranciers: LengthAwarePaginator}
     */
    public function leverancierGegevens(int $productId, int $pagina): array
    {
        [$producten, $leveranciers, $totalen] = DB::selectResultSets('CALL sp_GetLeverancierGegevensVanProduct(?, ?, ?)', [
            $productId, self::PER_PAGINA, $this->offsetVoorPagina($pagina),
        ]);

        return [
            'product' => $producten[0] ?? null,
            'leveranciers' => $this->paginator(
                $leveranciers,
                (int) $totalen[0]->Totaal,
                $pagina,
                route('allergeen.leverancier', $productId),
            ),
        ];
    }

    /**
     * Bepaal of stad, straat en huisnummer van een leverancier bekend zijn (scenario_03).
     */
    public function heeftAdresgegevens(object $leverancier): bool
    {
        return filled($leverancier->Stad) && filled($leverancier->Straat) && filled($leverancier->Huisnummer);
    }

    /**
     * Geef de voorraad als tekst. Zonder magazijngegevens is het aantal onbekend.
     */
    public function voorraadTekst(?int $aantalAanwezig): string
    {
        return $aantalAanwezig === null ? 'Onbekend' : (string) $aantalAanwezig;
    }

    private function offsetVoorPagina(int $pagina): int
    {
        return ($pagina - 1) * self::PER_PAGINA;
    }

    /**
     * @param  array<int, object>  $records
     */
    private function paginator(array $records, int $totaal, int $pagina, string $pad): LengthAwarePaginator
    {
        return new LengthAwarePaginator($records, $totaal, self::PER_PAGINA, $pagina, ['path' => $pad]);
    }
}
