// components/admin/CrudTable.tsx
// Tabla CRUD reutilizable del panel: buscar, paginar (50 por página), crear, editar y eliminar
// con confirmación. Cada sección solo define columnas, campos y las llamadas al servicio.

import React, { useMemo, useState } from 'react';
import type { ReactNode } from 'react';
import Loader from '../Loader';
import ErrorNotice from '../ErrorNotice';
import Paginador from '../Paginador';
import FormDialog from './FormDialog';
import type { CampoForm } from './FormDialog';
import ConfirmDialog from './ConfirmDialog';
import { usePaginacion } from '../../hooks/usePaginacion';
import { useToast } from '../../hooks/useToast';
import { mensajeError } from '../../services/apiClient';

export interface ColumnaCrud<T> {
    etiqueta: string;
    celda: (item: T) => ReactNode;
}

interface CrudTableProps<T> {
    id: string;
    titulo: string;
    /** En singular y con artículo, para los textos: "el cupón", "la zona". */
    nombre: { singular: string; articulo: 'el' | 'la' };
    descripcion?: string;
    datos: T[] | null;
    cargando: boolean;
    error?: string;
    recargar: () => Promise<void>;
    columnas: ColumnaCrud<T>[];
    campos: CampoForm[];
    /** Campos solo para editar (si difieren de los de crear). */
    camposEditar?: CampoForm[];
    nuevo: Record<string, string>;
    aFormulario: (item: T) => Record<string, string>;
    crear?: (valores: Record<string, string>) => Promise<unknown>;
    actualizar?: (item: T, valores: Record<string, string>) => Promise<unknown>;
    eliminar?: (item: T) => Promise<unknown>;
    /** Explica qué pasa al eliminar (o por qué podría no poder eliminarse). */
    avisoEliminar?: (item: T) => string;
    clave: (item: T) => string | number;
    etiqueta: (item: T) => string;
    textoBusqueda?: (item: T) => string;
    acciones?: (item: T) => ReactNode;
}

const Icono: React.FC<{ d: string }> = ({ d }) => (
    <svg viewBox="0 0 24 24" aria-hidden="true"><path d={d} /></svg>
);
const EDITAR = 'M4 20h4l10.5-10.5a2.1 2.1 0 0 0-4-4L4 16v4zM13.5 6.5l4 4';
const BORRAR = 'M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3';

function CrudTable<T>(p: CrudTableProps<T>) {
    const { mostrar } = useToast();
    const [busqueda, setBusqueda] = useState('');
    const [formulario, setFormulario] = useState<{ item: T | null } | null>(null);
    const [porEliminar, setPorEliminar] = useState<T | null>(null);
    const [eliminando, setEliminando] = useState(false);

    const filtrados = useMemo(() => {
        const t = busqueda.trim().toLowerCase();
        const lista = p.datos ?? [];
        if (!t || !p.textoBusqueda) return lista;
        return lista.filter((i) => p.textoBusqueda!(i).toLowerCase().includes(t));
    }, [busqueda, p]);
    const pag = usePaginacion(filtrados);
    const nombre = p.nombre.singular;
    const editando = formulario?.item ?? null;

    const guardar = async (valores: Record<string, string>) => {
        if (editando && p.actualizar) {
            await p.actualizar(editando, valores);
            mostrar(`Se guardaron los cambios de ${p.etiqueta(editando)}`);
        } else if (p.crear) {
            await p.crear(valores);
            mostrar(`${nombre.charAt(0).toUpperCase()}${nombre.slice(1)} creado${p.nombre.articulo === 'la' ? 'a' : ''}`);
        }
        setFormulario(null);
        void p.recargar();
    };

    const confirmarEliminar = async () => {
        if (!porEliminar || !p.eliminar) return;
        setEliminando(true);
        try {
            await p.eliminar(porEliminar);
            mostrar(`Se eliminó ${p.etiqueta(porEliminar)}`);
            setPorEliminar(null);
            void p.recargar();
        } catch (e) {
            mostrar(mensajeError(e), 'error');
            setPorEliminar(null);
        } finally {
            setEliminando(false);
        }
    };

    const conAcciones = Boolean(p.actualizar || p.eliminar || p.acciones);

    return (
        <section className="crud" aria-labelledby={`${p.id}-titulo`}>
            <div className="crud__head">
                <div>
                    <h2 id={`${p.id}-titulo`}>{p.titulo}</h2>
                    {p.descripcion && <p className="muted crud__desc">{p.descripcion}</p>}
                </div>
                <div className="crud__tools">
                    {p.textoBusqueda && (
                        <>
                            <label className="visually-hidden" htmlFor={`${p.id}-buscar`}>Buscar en {p.titulo}</label>
                            <input id={`${p.id}-buscar`} className="input small crud__search" type="search" placeholder="Buscar…" value={busqueda} onChange={(e) => setBusqueda(e.target.value)} />
                        </>
                    )}
                    {p.crear && (
                        <button type="button" className="btn small" onClick={() => setFormulario({ item: null })}>
                            <Icono d="M12 5v14M5 12h14" /> Nuevo
                        </button>
                    )}
                </div>
            </div>
            <ErrorNotice mensaje={p.error ?? ''} onReintentar={p.recargar} />
            {p.cargando ? <Loader /> : (
                <div className="table-wrap">
                    <Paginador paginacion={pag} nombre={p.titulo.toLowerCase()} />
                    <table>
                        <thead>
                            <tr>
                                {p.columnas.map((c) => <th key={c.etiqueta} scope="col">{c.etiqueta}</th>)}
                                {conAcciones && <th scope="col" className="crud__acciones-th"><span className="visually-hidden">Acciones</span></th>}
                            </tr>
                        </thead>
                        <tbody>
                            {pag.filas.map((item) => (
                                <tr key={p.clave(item)}>
                                    {p.columnas.map((c) => <td key={c.etiqueta}>{c.celda(item)}</td>)}
                                    {conAcciones && (
                                        <td className="crud__acciones">
                                            {p.acciones?.(item)}
                                            {p.actualizar && (
                                                <button type="button" className="icon-btn" title="Editar" aria-label={`Editar ${p.etiqueta(item)}`} onClick={() => setFormulario({ item })}>
                                                    <Icono d={EDITAR} />
                                                </button>
                                            )}
                                            {p.eliminar && (
                                                <button type="button" className="icon-btn danger" title="Eliminar" aria-label={`Eliminar ${p.etiqueta(item)}`} onClick={() => setPorEliminar(item)}>
                                                    <Icono d={BORRAR} />
                                                </button>
                                            )}
                                        </td>
                                    )}
                                </tr>
                            ))}
                            {pag.total === 0 && (
                                <tr><td className="empty" colSpan={p.columnas.length + (conAcciones ? 1 : 0)}>
                                    {busqueda ? 'No hay resultados para esa búsqueda.' : `Todavía no hay registros. Usa «Nuevo» para crear ${p.nombre.articulo === 'la' ? 'la primera' : 'el primero'}.`}
                                </td></tr>
                            )}
                        </tbody>
                    </table>
                </div>
            )}

            {formulario && (
                <FormDialog
                    titulo={editando ? `Editar ${p.etiqueta(editando)}` : `Nuevo${p.nombre.articulo === 'la' ? 'a' : ''} ${nombre}`}
                    campos={editando && p.camposEditar ? p.camposEditar : p.campos}
                    iniciales={editando ? p.aFormulario(editando) : p.nuevo}
                    textoGuardar={editando ? 'Guardar cambios' : 'Crear'}
                    editando={Boolean(editando)}
                    onGuardar={guardar}
                    onCerrar={() => setFormulario(null)}
                />
            )}
            {porEliminar && (
                <ConfirmDialog
                    titulo={`¿Eliminar ${p.etiqueta(porEliminar)}?`}
                    mensaje={p.avisoEliminar?.(porEliminar) ?? 'Esta acción no se puede deshacer.'}
                    textoConfirmar="Eliminar"
                    ocupado={eliminando}
                    onConfirmar={() => void confirmarEliminar()}
                    onCancelar={() => setPorEliminar(null)}
                />
            )}
        </section>
    );
}

export default CrudTable;
