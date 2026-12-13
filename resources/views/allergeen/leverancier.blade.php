<x-app-layout>
    <x-slot name="header">
        <h1 class="text-xl font-semibold">Overzicht Leverancier gegevens</h1>
    </x-slot>

    <div class="mx-auto max-w-6xl px-4 py-10">
        <div class="rounded-lg bg-white p-6 shadow-sm">
            <p class="mb-4">Product: <span class="font-semibold">{{ $product->Naam }}</span></p>

            <div class="overflow-x-auto">
                <table class="w-full text-left text-sm">
                    <thead class="bg-gray-50">
                        <tr>
                            @foreach (['Naam Leverancier', 'Contactpersoon', 'Mobiel', 'Stad', 'Straat', 'Huisnummer'] as $kop)
                                <th scope="col" class="px-4 py-3">{{ $kop }}</th>
                            @endforeach
                        </tr>
                    </thead>
                    <tbody>
                        @forelse ($leveranciers as $leverancier)
                            <tr class="border-b">
                                <td class="px-4 py-3">{{ $leverancier->Naam }}</td>
                                <td class="px-4 py-3">{{ $leverancier->ContactPersoon }}</td>
                                <td class="px-4 py-3">
                                    <a class="text-indigo-700 hover:underline" href="tel:{{ $leverancier->Mobiel }}">{{ $leverancier->Mobiel }}</a>
                                </td>
                                @if ($allergeenOverzicht->heeftAdresgegevens($leverancier))
                                    <td class="px-4 py-3">{{ $leverancier->Stad }}</td>
                                    <td class="px-4 py-3">{{ $leverancier->Straat }}</td>
                                    <td class="px-4 py-3">{{ $leverancier->Huisnummer }}</td>
                                @else
                                    <td colspan="3" class="px-4 py-3">Er zijn geen adresgegevens bekent</td>
                                @endif
                            </tr>
                        @empty
                            <tr><td colspan="6" class="px-4 py-4">Er zijn geen leveranciers gevonden.</td></tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <x-paginering :pagina="$leveranciers" />

            <div class="mt-6 flex justify-end gap-3">
                <a class="rounded-md border border-gray-400 bg-white px-4 py-2 font-semibold text-gray-800 hover:bg-gray-50" href="{{ route('allergeen.overzicht', array_filter(['allergeen' => $allergeenId])) }}">Terug</a>
                <a class="rounded-md border border-gray-400 bg-white px-4 py-2 font-semibold text-gray-800 hover:bg-gray-50" href="{{ route('dashboard') }}">Home</a>
            </div>
        </div>
    </div>
</x-app-layout>
