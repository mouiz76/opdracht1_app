<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class AllergeenOverzichtRequest extends FormRequest
{
    /**
     * Stuur bij ongeldige invoer terug naar het overzicht zonder filter.
     */
    protected $redirectRoute = 'allergeen.overzicht';

    /**
     * @return array<string, array<int, string>>
     */
    public function rules(): array
    {
        return [
            'allergeen' => ['nullable', 'integer', 'between:1,255'],
            'page' => ['nullable', 'integer', 'between:1,100000'],
        ];
    }

    /**
     * @return array<string, string>
     */
    public function messages(): array
    {
        return [
            'allergeen.*' => 'Kies een geldig allergeen uit de lijst.',
            'page.*' => 'Deze pagina bestaat niet.',
        ];
    }

    public function allergeenId(): ?int
    {
        return $this->filled('allergeen') ? $this->integer('allergeen') : null;
    }

    public function pagina(): int
    {
        return $this->integer('page', 1) ?: 1;
    }
}
