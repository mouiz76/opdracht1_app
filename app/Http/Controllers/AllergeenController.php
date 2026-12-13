<?php

namespace App\Http\Controllers;

use App\Http\Requests\AllergeenOverzichtRequest;
use App\Models\AllergeenOverzicht;
use Illuminate\Database\QueryException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Response;

class AllergeenController extends Controller
{
    public function __construct(private AllergeenOverzicht $allergeenOverzicht) {}

    public function overzicht(AllergeenOverzichtRequest $request): Response|RedirectResponse
    {
        $allergeenId = $request->allergeenId();

        try {
            $allergenen = $this->allergeenOverzicht->allergenen();

            if ($allergeenId !== null && ! in_array($allergeenId, array_column($allergenen, 'Id'), true)) {
                return to_route('allergeen.overzicht')
                    ->withErrors(['allergeen' => 'Kies een geldig allergeen uit de lijst.']);
            }

            $producten = $this->allergeenOverzicht->producten($allergeenId, $request->pagina());
        } catch (QueryException $exception) {
            return $this->storing($exception);
        }

        return response()->view('allergeen.overzicht', [
            'allergeenOverzicht' => $this->allergeenOverzicht,
            'allergenen' => $allergenen,
            'allergeenId' => $allergeenId,
            'producten' => $producten,
        ]);
    }

    public function leverancier(AllergeenOverzichtRequest $request, int $productId): Response
    {
        try {
            $gegevens = $this->allergeenOverzicht->leverancierGegevens($productId, $request->pagina());
        } catch (QueryException $exception) {
            return $this->storing($exception);
        }

        abort_if($gegevens['product'] === null, 404);

        return response()->view('allergeen.leverancier', [
            'allergeenOverzicht' => $this->allergeenOverzicht,
            'product' => $gegevens['product'],
            'leveranciers' => $gegevens['leveranciers']->appends(array_filter(['allergeen' => $request->allergeenId()])),
            'allergeenId' => $request->allergeenId(),
        ]);
    }

    private function storing(QueryException $exception): Response
    {
        report($exception);

        return response()->view('allergeen.storing', status: 503);
    }
}
