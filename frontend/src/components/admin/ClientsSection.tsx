// components/admin/ClientsSection.tsx · Directorio CRM (ms-clientes): segmentos, editar datos del cliente,
// direcciones (agregar, editar, principal, eliminar) y notas de soporte (agregar, eliminar).

import React, { useMemo, useState } from 'react';
import Loader from '../Loader';
import ErrorNotice from '../ErrorNotice';
import { useApi } from '../../hooks/useApi';
import { useAuth } from '../../hooks/useAuth';
import { useToast } from '../../hooks/useToast';
import ClienteService from '../../services/clienteService';
import FormatService from '../../services/formatService';
import { mensajeError } from '../../services/apiClient';
import type { Direccion, NotaCliente, SegmentoCliente, TipoNota } from '../../types';
import FormDialog from './FormDialog';
import type { CampoForm } from './FormDialog';
import ConfirmDialog from './ConfirmDialog';
import ConfigService from '../../services/configService';
import ValidationService from '../../services/validationService';
import Paginador from '../Paginador';
import { usePaginacion } from '../../hooks/usePaginacion';

const V = ValidationService;
const CAMPOS_CLIENTE: CampoForm[] = [
    { nombre: 'nombre', etiqueta: 'Nombre', reglas: [V.requerido('El nombre'), V.largo(2, 60)], atributos: { maxLength: 60 } },
    { nombre: 'apellido', etiqueta: 'Apellido', reglas: [V.largo(0, 40)], atributos: { maxLength: 40 } },
    { nombre: 'email', etiqueta: 'Correo', reglas: [V.requerido('El correo'), V.email()], atributos: { maxLength: 120 }, completo: true },
    { nombre: 'telefono', etiqueta: 'Teléfono', reglas: [V.telefono()], ayuda: 'Formato: +56 9 1234 5678', atributos: { maxLength: 16 } },
    { nombre: 'rut', etiqueta: 'RUT', reglas: [V.rut()], formato: V.formatearRut.bind(V), atributos: { maxLength: 12 } },
];

type Dialogo =
    | { tipo: 'cliente' }
    | { tipo: 'direccion'; direccion: Direccion | null }
    | { tipo: 'borrarDireccion'; direccion: Direccion }
    | { tipo: 'borrarNota'; nota: NotaCliente };

const ClientsSection: React.FC = () => {
    const { usuario } = useAuth();
    const { mostrar } = useToast();
    const [segmento, setSegmento] = useState<SegmentoCliente | ''>('');
    const [q, setQ] = useState('');
    const [elegido, setElegido] = useState<number | null>(null);
    const [nota, setNota] = useState<{ tipo: TipoNota; texto: string }>({ tipo: 'CONSULTA', texto: '' });
    const clientes = useApi(() => ClienteService.listar({ segmento }), [segmento]);
    const zonas = useApi(() => ConfigService.zonas());
    const [dialogo, setDialogo] = useState<Dialogo | null>(null);

    const lista = useMemo(() => {
        const t = q.trim().toLowerCase();
        return (clientes.datos ?? []).filter((c) => !t || `${c.nombre} ${c.apellido ?? ''} ${c.email}`.toLowerCase().includes(t));
    }, [clientes.datos, q]);
    const cliente = lista.find((c) => c.id === elegido) ?? null;

    const guardarNota = async () => {
        if (!cliente) return;
        if (nota.texto.trim().length < 3) return mostrar('La nota debe tener al menos 3 caracteres.', 'error');
        try {
            await ClienteService.agregarNota(cliente.id, nota.tipo, nota.texto.trim(), usuario?.id);
            setNota({ tipo: 'CONSULTA', texto: '' });
            mostrar('Nota registrada');
            void clientes.recargar();
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const pag = usePaginacion(lista);

    const camposDireccion: CampoForm[] = [
        { nombre: 'alias', etiqueta: 'Nombre de la dirección', reglas: [V.requerido('El nombre'), V.largo(2, 30)], ayuda: 'Ej: Casa, Trabajo.', atributos: { maxLength: 30 } },
        {
            nombre: 'comuna', etiqueta: 'Comuna', tipo: 'select', reglas: [V.requerido('La comuna')],
            opciones: [{ valor: '', texto: 'Selecciona…' }, ...(zonas.datos ?? []).map((z) => ({ valor: z.comuna, texto: z.comuna }))],
        },
        { nombre: 'calle', etiqueta: 'Calle y número', reglas: [V.requerido('La calle'), V.direccion()], completo: true, atributos: { maxLength: 100 } },
        { nombre: 'referencia', etiqueta: 'Referencia', reglas: [V.largo(0, 120)], completo: true, atributos: { maxLength: 120 } },
        { nombre: 'principal', etiqueta: 'Usar como dirección principal', tipo: 'checkbox' },
    ];

    const ejecutar = async (fn: () => Promise<unknown>, exito: string) => {
        try {
            await fn();
            mostrar(exito);
            setDialogo(null);
            void clientes.recargar();
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const guardarCliente = async (v: Record<string, string>) => {
        if (!cliente) return;
        await ClienteService.actualizar(cliente, {
            nombre: v.nombre.trim(), apellido: v.apellido.trim(), email: v.email.trim().toLowerCase(), telefono: v.telefono.trim(), rut: v.rut ? V.rutParaApi(v.rut) : '',
        });
        mostrar('Datos del cliente actualizados');
        setDialogo(null);
        void clientes.recargar();
    };

    const guardarDireccion = async (v: Record<string, string>) => {
        if (!cliente || dialogo?.tipo !== 'direccion') return;
        const datos = { alias: v.alias.trim(), calle: v.calle.trim(), comuna: v.comuna, referencia: v.referencia.trim() || undefined, principal: v.principal === '1' };
        if (dialogo.direccion) await ClienteService.actualizarDireccion(cliente.id, dialogo.direccion.id, datos);
        else await ClienteService.agregarDireccion(cliente.id, datos);
        mostrar(dialogo.direccion ? 'Dirección actualizada' : 'Dirección agregada');
        setDialogo(null);
        void clientes.recargar();
    };

    return (
        <section aria-labelledby="crm-titulo">
            <div className="section-title"><h1 id="crm-titulo">Clientes (CRM)</h1><span className="tag">Segmentos VIP · Frecuente · Nuevo</span></div>
            <div className="toolbar">
                <div className="field">
                    <label htmlFor="c-seg">Segmento</label>
                    <select id="c-seg" className="select" value={segmento} onChange={(e) => setSegmento(e.target.value as SegmentoCliente | '')}>
                        <option value="">Todos</option>
                        <option value="VIP">VIP</option>
                        <option value="FRECUENTE">Frecuente</option>
                        <option value="NUEVO">Nuevo</option>
                    </select>
                </div>
                <div className="field">
                    <label htmlFor="c-q">Buscar</label>
                    <input id="c-q" className="input" type="search" placeholder="Nombre o correo" value={q} onChange={(e) => setQ(e.target.value)} />
                </div>
            </div>
            <ErrorNotice mensaje={clientes.error} onReintentar={clientes.recargar} />
            {clientes.cargando ? <Loader /> : (
                <div className="grid cart-layout">
                    <div className="table-wrap">
                        <Paginador paginacion={pag} nombre="clientes" />
                        <table>
                            <thead><tr><th scope="col">Cliente</th><th scope="col">Segmento</th><th scope="col">Pedidos</th><th scope="col">Gasto total</th></tr></thead>
                            <tbody>
                                {pag.filas.map((c) => (
                                    <tr key={c.id}>
                                        <td>
                                            <button type="button" className="link" onClick={() => setElegido(c.id)}>{c.nombre} {c.apellido}</button>
                                            <br /><small className="muted">{c.email}</small>
                                        </td>
                                        <td><span className={`tag${c.segmento === 'VIP' ? ' warning' : ''}`}>{FormatService.etiqueta(c.segmento)}</span></td>
                                        <td>{c.totalPedidos}</td>
                                        <td>{FormatService.dinero(c.gastoTotal)}</td>
                                    </tr>
                                ))}
                            </tbody>
                        </table>
                    </div>
                    <aside className="card" aria-label="Ficha del cliente">
                        {!cliente ? <p className="muted">Elige un cliente para ver su ficha.</p> : (
                            <>
                                <div className="ficha-head">
                                    <h2>{cliente.nombre} {cliente.apellido}</h2>
                                    <button type="button" className="btn secondary small" onClick={() => setDialogo({ tipo: 'cliente' })}>Editar datos</button>
                                </div>
                                <p>{cliente.email}<br />{cliente.telefono ?? 'Sin teléfono'}{cliente.rut && <><br />RUT {V.formatearRut(cliente.rut)}</>}</p>
                                <div className="ficha-head">
                                    <h3>Direcciones</h3>
                                    <button type="button" className="btn ghost small" onClick={() => setDialogo({ tipo: 'direccion', direccion: null })}>+ Agregar</button>
                                </div>
                                <ul className="list-clean ficha-list">
                                    {cliente.direcciones.map((d) => (
                                        <li key={d.id}>
                                            <span><strong>{d.alias}</strong>{d.principal && <span className="tag">Principal</span>}<br /><small className="muted">{d.calle}, {d.comuna}{d.referencia ? ` · ${d.referencia}` : ''}</small></span>
                                            <span className="crud__acciones">
                                                {!d.principal && (
                                                    <button type="button" className="icon-btn" title="Marcar como principal" aria-label={`Marcar ${d.alias} como principal`} onClick={() => void ejecutar(() => ClienteService.direccionPrincipal(cliente.id, d.id), `${d.alias} es ahora la dirección principal`)}>
                                                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3l2.7 5.6 6.1.9-4.4 4.3 1 6.1L12 17l-5.4 2.9 1-6.1-4.4-4.3 6.1-.9z" /></svg>
                                                    </button>
                                                )}
                                                <button type="button" className="icon-btn" title="Editar" aria-label={`Editar la dirección ${d.alias}`} onClick={() => setDialogo({ tipo: 'direccion', direccion: d })}>
                                                    <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20h4l10.5-10.5a2.1 2.1 0 0 0-4-4L4 16v4zM13.5 6.5l4 4" /></svg>
                                                </button>
                                                <button type="button" className="icon-btn danger" title="Eliminar" aria-label={`Eliminar la dirección ${d.alias}`} onClick={() => setDialogo({ tipo: 'borrarDireccion', direccion: d })}>
                                                    <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3" /></svg>
                                                </button>
                                            </span>
                                        </li>
                                    ))}
                                    {cliente.direcciones.length === 0 && <li className="muted">Sin direcciones.</li>}
                                </ul>
                                {cliente.preferencia?.alergias && <p className="notice warning">Alergias: {cliente.preferencia.alergias}</p>}
                                <h3>Notas</h3>
                                <ul className="list-clean ficha-list">
                                    {cliente.notas.map((n) => (
                                        <li key={n.id}>
                                            <span><strong>{FormatService.etiqueta(n.tipo)}</strong> <small className="muted">· {FormatService.fecha(n.fecha)}</small><br />{n.texto}</span>
                                            <button type="button" className="icon-btn danger" title="Eliminar" aria-label="Eliminar nota" onClick={() => setDialogo({ tipo: 'borrarNota', nota: n })}>
                                                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3" /></svg>
                                            </button>
                                        </li>
                                    ))}
                                    {cliente.notas.length === 0 && <li className="muted">Sin notas.</li>}
                                </ul>
                                <div className="form">
                                    <div className="field">
                                        <label htmlFor="n-tipo">Tipo de nota</label>
                                        <select id="n-tipo" className="select" value={nota.tipo} onChange={(e) => setNota({ ...nota, tipo: e.target.value as TipoNota })}>
                                            <option value="CONSULTA">Consulta</option>
                                            <option value="RECLAMO">Reclamo</option>
                                            <option value="DEVOLUCION">Devolución</option>
                                            <option value="INCIDENCIA">Incidencia</option>
                                        </select>
                                    </div>
                                    <div className="field">
                                        <label htmlFor="n-texto">Detalle</label>
                                        <textarea id="n-texto" className="input textarea" maxLength={500} value={nota.texto} onChange={(e) => setNota({ ...nota, texto: e.target.value })} />
                                    </div>
                                    <button type="button" className="btn" onClick={guardarNota}>Registrar nota</button>
                                </div>
                            </>
                        )}
                    </aside>
                </div>
            )}

            {cliente && dialogo?.tipo === 'cliente' && (
                <FormDialog
                    titulo={`Editar a ${cliente.nombre} ${cliente.apellido ?? ''}`}
                    campos={CAMPOS_CLIENTE}
                    iniciales={{ nombre: cliente.nombre, apellido: cliente.apellido ?? '', email: cliente.email, telefono: cliente.telefono ?? '', rut: cliente.rut ? V.formatearRut(cliente.rut) : '' }}
                    textoGuardar="Guardar cambios"
                    editando
                    onGuardar={guardarCliente}
                    onCerrar={() => setDialogo(null)}
                />
            )}
            {cliente && dialogo?.tipo === 'direccion' && (
                <FormDialog
                    titulo={dialogo.direccion ? `Editar dirección ${dialogo.direccion.alias}` : 'Nueva dirección'}
                    campos={camposDireccion}
                    iniciales={dialogo.direccion
                        ? { alias: dialogo.direccion.alias, comuna: dialogo.direccion.comuna, calle: dialogo.direccion.calle, referencia: dialogo.direccion.referencia ?? '', principal: dialogo.direccion.principal ? '1' : '' }
                        : { alias: '', comuna: '', calle: '', referencia: '', principal: cliente.direcciones.length === 0 ? '1' : '' }}
                    textoGuardar={dialogo.direccion ? 'Guardar cambios' : 'Agregar'}
                    editando={Boolean(dialogo.direccion)}
                    onGuardar={guardarDireccion}
                    onCerrar={() => setDialogo(null)}
                />
            )}
            {cliente && dialogo?.tipo === 'borrarDireccion' && (
                <ConfirmDialog
                    titulo={`¿Eliminar la dirección ${dialogo.direccion.alias}?`}
                    mensaje={`${dialogo.direccion.calle}, ${dialogo.direccion.comuna}. Los pedidos ya hechos a esta dirección no cambian.`}
                    textoConfirmar="Eliminar"
                    onConfirmar={() => void ejecutar(() => ClienteService.eliminarDireccion(cliente.id, dialogo.direccion.id), 'Dirección eliminada')}
                    onCancelar={() => setDialogo(null)}
                />
            )}
            {cliente && dialogo?.tipo === 'borrarNota' && (
                <ConfirmDialog
                    titulo="¿Eliminar esta nota?"
                    mensaje={`«${dialogo.nota.texto.slice(0, 120)}${dialogo.nota.texto.length > 120 ? '…' : ''}»`}
                    textoConfirmar="Eliminar"
                    onConfirmar={() => void ejecutar(() => ClienteService.eliminarNota(cliente.id, dialogo.nota.id), 'Nota eliminada')}
                    onCancelar={() => setDialogo(null)}
                />
            )}
        </section>
    );
};

export default ClientsSection;
