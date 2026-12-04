// hooks/usePaginacion.ts
// Divide una lista en páginas (50 filas por defecto, como Gmail) y entrega los controles.

import { useMemo, useState } from 'react';

export const FILAS_POR_PAGINA = 50;

export interface Paginacion<T> {
    /** Filas de la página actual. */
    filas: T[];
    pagina: number;
    totalPaginas: number;
    total: number;
    desde: number;
    hasta: number;
    anterior: () => void;
    siguiente: () => void;
    hayAnterior: boolean;
    haySiguiente: boolean;
}

export function usePaginacion<T>(items: readonly T[] | null | undefined, porPagina = FILAS_POR_PAGINA): Paginacion<T> {
    const lista = useMemo(() => items ?? [], [items]);
    const total = lista.length;
    const totalPaginas = Math.max(1, Math.ceil(total / porPagina));
    const [pagina, setPagina] = useState(1);

    // Si cambia el filtro y la página queda fuera de rango, se muestra la última que existe.
    const actual = Math.min(pagina, totalPaginas);
    const inicio = (actual - 1) * porPagina;
    const filas = useMemo(() => lista.slice(inicio, inicio + porPagina), [lista, inicio, porPagina]);

    return {
        filas,
        pagina: actual,
        totalPaginas,
        total,
        desde: total === 0 ? 0 : inicio + 1,
        hasta: Math.min(inicio + porPagina, total),
        anterior: () => setPagina(Math.max(1, actual - 1)),
        siguiente: () => setPagina(Math.min(totalPaginas, actual + 1)),
        hayAnterior: actual > 1,
        haySiguiente: actual < totalPaginas,
    };
}
