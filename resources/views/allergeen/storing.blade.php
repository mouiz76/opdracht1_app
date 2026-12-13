<x-app-layout>
    <x-slot name="header">
        <h1 class="text-xl font-semibold">Overzicht Allergenen</h1>
    </x-slot>

    <div class="mx-auto max-w-2xl px-4 py-10">
        <div class="rounded-lg bg-white p-6 shadow-sm">
            <p role="alert" class="mb-6 rounded-md bg-red-100 p-4 text-red-900">
                Door een technische storing kunnen de gegevens niet worden getoond. Probeer het op een later moment nog eens.
            </p>
            <a class="rounded-md border border-gray-400 bg-white px-4 py-2 font-semibold text-gray-800 hover:bg-gray-50" href="{{ route('dashboard') }}">Home</a>
        </div>
    </div>
</x-app-layout>
