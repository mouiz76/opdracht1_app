@props(['pagina'])

@if ($pagina->hasPages())
    <nav class="mt-5 flex flex-wrap items-center gap-4 px-4 pb-4" aria-label="Paginering">
        @if ($pagina->previousPageUrl())
            <a class="font-semibold text-indigo-700 hover:underline" href="{{ $pagina->previousPageUrl() }}" rel="prev">Vorige</a>
        @endif
        <span>Pagina {{ $pagina->currentPage() }} van {{ $pagina->lastPage() }}</span>
        @if ($pagina->nextPageUrl())
            <a class="font-semibold text-indigo-700 hover:underline" href="{{ $pagina->nextPageUrl() }}" rel="next">Volgende</a>
        @endif
    </nav>
@endif
