<?php

namespace App\Http\Controllers;

use Illuminate\Contracts\View\View;
use Illuminate\Http\Request;
use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\DB;

class LeverancierController extends Controller
{
    private const PER_PAGINA = 4;

    public function overzicht(Request $request): View
    {
        $pagina = $this->paginanummer($request);
        [$records, $totalen] = DB::selectResultSets('CALL sp_GetLeveranciersOverzichtPagina(?)', [
            ($pagina - 1) * self::PER_PAGINA,
        ]);
        $leveranciers = $this->paginator($request, $records, (int) $totalen[0]->Totaal, $pagina);

        return view('leverancier.overzicht', compact('leveranciers'));
    }

    public function geleverdeProducten(Request $request, string $leverancierId): View
    {
        $leverancier = DB::selectOne(
            'SELECT Id, Naam, ContactPersoon, LeverancierNummer, Mobiel FROM Leverancier WHERE Id = ?',
            [$leverancierId]
        );
        abort_if($leverancier === null, 404, 'Leverancier niet gevonden');

        $pagina = $this->paginanummer($request);
        [$records, $totalen] = DB::selectResultSets('CALL sp_GetGeleverdeProductenPagina(?, ?)', [
            $leverancierId, ($pagina - 1) * self::PER_PAGINA,
        ]);
        $producten = $this->paginator($request, $records, (int) $totalen[0]->Totaal, $pagina);
        $geenProducten = $producten->total() === 0;

        return view('leverancier.geleverde-producten', compact('leverancier', 'producten', 'geenProducten'));
    }

    private function paginanummer(Request $request): int
    {
        return min(max($request->integer('page', 1), 1), 1073741824);
    }

    private function paginator(Request $request, array $records, int $totaal, int $pagina): LengthAwarePaginator
    {
        return (new LengthAwarePaginator($records, $totaal, self::PER_PAGINA, $pagina, [
            'path' => $request->url(),
        ]))->withQueryString();
    }
}
