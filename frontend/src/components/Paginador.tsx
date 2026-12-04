// components/Paginador.tsx
// Controles de página al estilo Gmail: «1–50 de 128» con flechas anterior / siguiente.

import React from 'react';
import type { Paginacion } from '../hooks/usePaginacion';

interface PaginadorProps {
    paginacion: Paginacion<unknown>;
    /** Qué se cuenta, para lectores de pantalla (ej. "pedidos"). */
    nombre?: string;
}

const Flecha: React.FC<{ d: string }> = ({ d }) => (
    <svg viewBox="0 0 24 24" aria-hidden="true"><path d={d} /></svg>
);

const Paginador: React.FC<PaginadorProps> = ({ paginacion: p, nombre = 'filas' }) => {
    if (p.total === 0) return null;
    return (
        <div className="paginador" role="navigation" aria-label={`Páginas de ${nombre}`}>
            <span className="paginador__info" aria-live="polite">
                <strong>{p.desde.toLocaleString('es-CL')}–{p.hasta.toLocaleString('es-CL')}</strong> de {p.total.toLocaleString('es-CL')}
            </span>
            <button type="button" className="icon-btn" onClick={p.anterior} disabled={!p.hayAnterior} aria-label="Página anterior" title="Más recientes">
                <Flecha d="M15 18l-6-6 6-6" />
            </button>
            <button type="button" className="icon-btn" onClick={p.siguiente} disabled={!p.haySiguiente} aria-label="Página siguiente" title="Más antiguos">
                <Flecha d="M9 6l6 6-6 6" />
            </button>
        </div>
    );
};

export default Paginador;
