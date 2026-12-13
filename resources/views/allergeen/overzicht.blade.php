<x-app-layout>
    <x-slot name="header">
        <h1 class="text-xl font-semibold">Overzicht Allergenen</h1>
    </x-slot>

    <div class="mx-auto max-w-6xl px-4 py-10">
        <div class="rounded-lg bg-white p-6 shadow-sm">
            <form method="GET" action="{{ route('allergeen.overzicht') }}" class="mb-6 flex flex-wrap items-center gap-4">
                <label for="allergeen" class="font-semibold">Allergeen:</label>
                <select id="allergeen" name="allergeen"
                        class="w-56 rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500">
                    <option value="">Alle allergenen</option>
                    @foreach ($allergenen as $allergeen)
                        <option value="{{ $allergeen->Id }}" @selected($allergeen->Id === $allergeenId)>{{ $allergeen->Naam }}</option>
                    @endforeach
                </select>
                <button type="submit" class="rounded-md bg-indigo-700 px-4 py-2 font-semibold text-white">Maak selectie</button>
            </form>

            @if ($errors->any())
                <p role="alert" class="mb-4 rounded-md bg-red-100 p-4 text-red-900">{{ $errors->first() }}</p>
            @endif

            <div class="overflow-x-auto">
                <table class="w-full text-left text-sm">
                    <thead class="bg-gray-50">
                        <tr>
                            @foreach (['Naam Product', 'Naam Allergeen', 'Omschrijving', 'Aantal Aanwezig', 'Info'] as $kop)
                                <th scope="col" class="px-4 py-3">{{ $kop }}</th>
                            @endforeach
                        </tr>
                    </thead>
                    <tbody>
                        @forelse ($producten as $product)
                            <tr class="border-b">
                                <td class="px-4 py-3">{{ $product->ProductNaam }}</td>
                                <td class="px-4 py-3">{{ $product->AllergeenNaam }}</td>
                                <td class="px-4 py-3">{{ $product->Omschrijving }}</td>
                                <td class="px-4 py-3">{{ $allergeenOverzicht->voorraadTekst($product->AantalAanwezig) }}</td>
                                <td class="px-4 py-3">
                                    <a class="inline-flex p-2 text-xl font-bold text-indigo-700 hover:underline"
                                       href="{{ route('allergeen.leverancier', array_filter(['productId' => $product->ProductId, 'allergeen' => $allergeenId])) }}"
                                       aria-label="Leverancier gegevens van {{ $product->ProductNaam }}">?</a>
                                </td>
                            </tr>
                        @empty
                            <tr><td colspan="5" class="px-4 py-4">Er zijn geen producten gevonden.</td></tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <x-paginering :pagina="$producten" />

            <div class="mt-6 flex justify-end">
                <a class="rounded-md border border-gray-400 bg-white px-4 py-2 font-semibold text-gray-800 hover:bg-gray-50" href="{{ route('dashboard') }}">Home</a>
            </div>
        </div>
    </div>
</x-app-layout>
