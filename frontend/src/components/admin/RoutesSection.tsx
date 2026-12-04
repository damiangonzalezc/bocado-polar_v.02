// components/admin/RoutesSection.tsx · Rutas de despacho (crear, editar, eliminar), paradas y vehículos (ms-rutas / ms-reparto)

import React, { useState } from 'react';
import Loader from '../Loader';
import ErrorNotice from '../ErrorNotice';
import FormField from '../FormField';
import FormSummary from '../FormSummary';
import { useApi } from '../../hooks/useApi';
import { useForm } from '../../hooks/useForm';
import { useToast } from '../../hooks/useToast';
import RutaService from '../../services/rutaService';
import type { AccionRuta } from '../../services/rutaService';
import RepartoService from '../../services/repartoService';
import ConfigService from '../../services/configService';
import ValidationService from '../../services/validationService';
import FormatService from '../../services/formatService';
import { erroresDeCampo, mensajeError } from '../../services/apiClient';
import type { EstadoRuta, Ruta, Vehiculo, VehiculoData } from '../../types';
import CrudTable from './CrudTable';
import ConfirmDialog from './ConfirmDialog';
import type { CampoForm } from './FormDialog';

const CLASE_RUTA: Record<EstadoRuta, string> = { PLANIFICADA: 'pending', EN_CURSO: 'pending', FINALIZADA: 'ok', CANCELADA: 'bad' };

const V = ValidationService;
const CAMPOS_VEHICULO: CampoForm[] = [
    { nombre: 'tipo', etiqueta: 'Tipo', reglas: [V.requerido('El tipo'), V.largo(2, 40)], ayuda: 'Ej: Furgón refrigerado, Moto con caja térmica.', atributos: { maxLength: 40 } },
    { nombre: 'patente', etiqueta: 'Patente', reglas: [V.requerido('La patente'), V.patente()], formato: (v) => v.trim().toUpperCase(), ayuda: 'Ej: KLTY-21', atributos: { maxLength: 9 } },
    { nombre: 'refrigerado', etiqueta: 'Tiene equipo de frío', tipo: 'checkbox' },
    { nombre: 'activo', etiqueta: 'Disponible para rutas', tipo: 'checkbox' },
];
const aVehiculo = (v: Record<string, string>): VehiculoData => ({
    tipo: v.tipo.trim(), patente: v.patente.trim().toUpperCase(), refrigerado: v.refrigerado === '1', activo: v.activo === '1',
});
const VACIA = { nombre: '', fecha: FormatService.fechaEnDias(0), horaSalida: '08:30', repartidorId: '', vehiculoId: '', notas: '' };

const RoutesSection: React.FC = () => {
    const { mostrar } = useToast();
    const [fecha, setFecha] = useState(FormatService.fechaEnDias(0));
    const [abierta, setAbierta] = useState<number | null>(null);
    const [crear, setCrear] = useState(false);
    const [editando, setEditando] = useState<Ruta | null>(null);
    const [confirmar, setConfirmar] = useState<{ ruta: Ruta; tipo: 'cancelar' | 'eliminar' } | null>(null);
    const [comunas, setComunas] = useState<string[]>([]);
    const rutas = useApi(() => RutaService.listar(fecha), [fecha]);
    const repartidores = useApi(() => RepartoService.repartidores());
    const vehiculos = useApi(() => RutaService.vehiculos());
    const zonas = useApi(() => ConfigService.zonas());
    const form = useForm(
        {
            nombre: { reglas: [V.requerido('El nombre'), V.largo(3, 80)] },
            fecha: { reglas: [V.requerido('La fecha'), V.fechaFutura()] },
            horaSalida: { reglas: [V.requerido('La hora de salida'), V.hora()] },
            repartidorId: { reglas: [V.requerido('El repartidor')] },
            vehiculoId: { reglas: [V.requerido('El vehículo')] },
            notas: { reglas: [V.largo(0, 300)] },
        },
        VACIA,
        'ruta-',
    );

    const abrirForm = (r: Ruta | null) => {
        setEditando(r);
        setCrear(true);
        setComunas(r ? r.comunas : []);
        form.reiniciar(r
            ? { nombre: r.nombre, fecha: r.fecha, horaSalida: r.horaSalida.slice(0, 5), repartidorId: r.repartidorId ? String(r.repartidorId) : '', vehiculoId: r.vehiculo ? String(r.vehiculo.id) : '', notas: r.notas ?? '' }
            : VACIA);
        window.scrollTo({ top: 0, behavior: 'smooth' });
    };

    const cerrarForm = () => {
        setCrear(false);
        setEditando(null);
        setComunas([]);
        form.reiniciar(VACIA);
    };

    const ejecutarConfirmacion = async () => {
        if (!confirmar) return;
        const { ruta, tipo } = confirmar;
        setConfirmar(null);
        if (tipo === 'cancelar') {
            await accion(ruta, 'cancelar');
            return;
        }
        try {
            await RutaService.eliminar(ruta.id);
            mostrar(`Ruta ${ruta.codigo} eliminada`);
            void rutas.recargar();
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const accion = async (r: Ruta, a: AccionRuta | 'generar') => {
        try {
            const nueva = a === 'generar' ? await RutaService.generarParadas(r.id) : await RutaService.accion(r.id, a);
            rutas.setDatos((rutas.datos ?? []).map((x) => (x.id === nueva.id ? nueva : x)));
            mostrar(a === 'generar' ? `${nueva.paradas.length} parada(s) en ${nueva.codigo}` : `Ruta ${nueva.codigo}: ${FormatService.etiqueta(nueva.estado)}`);
            if (a === 'generar') setAbierta(r.id);
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const guardar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!form.validarTodo()) return;
        if (comunas.length === 0) {
            form.setResumen('Elige al menos una comuna para la ruta.');
            return;
        }
        const v = form.valores;
        const rep = repartidores.datos?.find((r) => String(r.id) === v.repartidorId);
        const datos = {
            nombre: v.nombre.trim(),
            fecha: v.fecha,
            comunas,
            horaSalida: v.horaSalida,
            repartidorId: Number(v.repartidorId),
            repartidorNombre: rep?.nombre,
            vehiculoId: Number(v.vehiculoId),
            notas: v.notas.trim() || undefined,
        };
        try {
            const r = editando ? await RutaService.actualizar(editando.id, datos) : await RutaService.crear(datos);
            mostrar(editando ? `Ruta ${r.codigo} actualizada` : `Ruta ${r.codigo} creada`);
            cerrarForm();
            setFecha(r.fecha);
            void rutas.recargar();
        } catch (err) {
            form.erroresServidor(erroresDeCampo(err), mensajeError(err));
        }
    };

    return (
        <section aria-labelledby="rutas-titulo">
            <div className="section-title">
                <h1 id="rutas-titulo">Rutas</h1>
                <button type="button" className="btn" onClick={() => (crear ? cerrarForm() : abrirForm(null))}>Nueva ruta</button>
            </div>

            {crear && (
                <form className="card form" noValidate onSubmit={guardar} aria-label={editando ? `Editar ruta ${editando.codigo}` : 'Nueva ruta'}>
                    <h2>{editando ? `Editar ruta ${editando.codigo}` : 'Nueva ruta'}</h2>
                    <FormSummary mensaje={form.resumen} />
                    <div className="two">
                        <FormField id="ruta-nombre" label="Nombre" hint="Ej: Concepción → Chiguayante" error={form.errores.nombre}><input {...form.campo('nombre')} /></FormField>
                        <FormField id="ruta-fecha" label="Fecha" error={form.errores.fecha}><input {...form.campo('fecha')} type="date" min={FormatService.fechaEnDias(0)} /></FormField>
                        <FormField id="ruta-horaSalida" label="Hora de salida" hint="HH:MM" error={form.errores.horaSalida}><input {...form.campo('horaSalida')} type="time" /></FormField>
                        <FormField id="ruta-repartidorId" label="Repartidor a cargo" error={form.errores.repartidorId}>
                            <select {...form.campo('repartidorId', 'select')}>
                                <option value="">Selecciona…</option>
                                {(repartidores.datos ?? []).map((r) => <option key={r.id} value={r.id}>{r.nombre} · {FormatService.etiqueta(r.disponibilidad)}</option>)}
                            </select>
                        </FormField>
                        <FormField id="ruta-vehiculoId" label="Vehículo" error={form.errores.vehiculoId}>
                            <select {...form.campo('vehiculoId', 'select')}>
                                <option value="">Selecciona…</option>
                                {(vehiculos.datos ?? []).filter((v) => v.activo).map((v) => <option key={v.id} value={v.id}>{v.tipo} · {v.patente}</option>)}
                            </select>
                        </FormField>
                        <FormField id="ruta-notas" label="Notas" error={form.errores.notas}><input {...form.campo('notas')} /></FormField>
                    </div>
                    <fieldset>
                        <legend>Comunas</legend>
                        {(zonas.datos ?? []).map((z) => (
                            <label key={z.id} className="option">
                                <input
                                    type="checkbox"
                                    checked={comunas.includes(z.comuna)}
                                    onChange={(e) => setComunas(e.target.checked ? [...comunas, z.comuna] : comunas.filter((c) => c !== z.comuna))}
                                />{' '}
                                {z.comuna}
                            </label>
                        ))}
                    </fieldset>
                    <div className="btn-row">
                        <button className="btn">{editando ? 'Guardar cambios' : 'Crear ruta'}</button>
                        <button type="button" className="btn secondary" onClick={cerrarForm}>Cancelar</button>
                    </div>
                </form>
            )}

            <div className="toolbar">
                <div className="field">
                    <label htmlFor="r-fecha">Fecha</label>
                    <input id="r-fecha" className="input" type="date" value={fecha} onChange={(e) => setFecha(e.target.value)} />
                </div>
            </div>
            <ErrorNotice mensaje={rutas.error} onReintentar={rutas.recargar} />
            {rutas.cargando ? <Loader /> : (
                <div className="grid">
                    {(rutas.datos ?? []).map((r) => (
                        <article key={r.id} className="card">
                            <h3>Ruta {r.codigo}</h3>
                            <p>{r.nombre}<br /><small className="muted">{r.comunas.join(' · ')} · salida {FormatService.hora(r.horaSalida)}</small></p>
                            <p>{r.repartidorNombre ?? 'Sin repartidor'} · {r.vehiculo ? `${r.vehiculo.tipo} ${r.vehiculo.patente}` : 'sin vehículo'}</p>
                            <p className={`status ${CLASE_RUTA[r.estado]}`}>
                                {FormatService.etiqueta(r.estado)} · {r.paradasPendientes} parada{r.paradasPendientes === 1 ? '' : 's'} pendiente{r.paradasPendientes === 1 ? '' : 's'}
                            </p>
                            <div className="btn-row">
                                {(r.estado === 'PLANIFICADA' || r.estado === 'EN_CURSO') && (
                                    <>
                                        <button type="button" className="btn secondary small" onClick={() => accion(r, 'generar')}>Cargar pedidos</button>
                                        <button type="button" className="btn secondary small" onClick={() => accion(r, 'optimizar')}>Ordenar paradas</button>
                                    </>
                                )}
                                {r.estado === 'PLANIFICADA' && <button type="button" className="btn small" onClick={() => accion(r, 'iniciar')}>Iniciar</button>}
                                {r.estado === 'EN_CURSO' && <button type="button" className="btn small" onClick={() => accion(r, 'finalizar')}>Finalizar</button>}
                                {(r.estado === 'PLANIFICADA' || r.estado === 'EN_CURSO') && (
                                    <button type="button" className="btn danger small" onClick={() => setConfirmar({ ruta: r, tipo: 'cancelar' })}>Cancelar</button>
                                )}
                                {r.estado === 'PLANIFICADA' && (
                                    <button type="button" className="icon-btn" title="Editar" aria-label={`Editar la ruta ${r.codigo}`} onClick={() => abrirForm(r)}>
                                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20h4l10.5-10.5a2.1 2.1 0 0 0-4-4L4 16v4zM13.5 6.5l4 4" /></svg>
                                    </button>
                                )}
                                {r.estado !== 'EN_CURSO' && (
                                    <button type="button" className="icon-btn danger" title="Eliminar" aria-label={`Eliminar la ruta ${r.codigo}`} onClick={() => setConfirmar({ ruta: r, tipo: 'eliminar' })}>
                                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3" /></svg>
                                    </button>
                                )}
                                <button type="button" className="link" aria-expanded={abierta === r.id} onClick={() => setAbierta(abierta === r.id ? null : r.id)}>
                                    {abierta === r.id ? 'Ocultar paradas' : `Ver paradas (${r.paradas.length})`}
                                </button>
                            </div>
                            {abierta === r.id && (
                                <ol className="mini-list">
                                    {[...r.paradas].sort((a, b) => a.orden - b.orden).map((p) => (
                                        <li key={p.id}>
                                            <strong>{p.codigoPedido ?? `#${p.pedidoId}`}</strong> · {p.direccion}, {p.comuna} · {p.horario}{' '}
                                            <span className={`status ${p.estado === 'ENTREGADA' ? 'ok' : p.estado === 'FALLIDA' ? 'bad' : 'pending'}`}>{FormatService.etiqueta(p.estado)}</span>
                                            {p.cobrarAlEntregar && <span className="tag warning">Cobrar {FormatService.dinero(p.montoACobrar)}</span>}
                                        </li>
                                    ))}
                                    {r.paradas.length === 0 && <li className="muted">Sin paradas. Usa “Cargar pedidos”.</li>}
                                </ol>
                            )}
                        </article>
                    ))}
                    {rutas.datos?.length === 0 && <p className="card empty">No hay rutas para esta fecha.</p>}
                </div>
            )}

            <CrudTable<Vehiculo>
                id="vehiculos"
                titulo="Vehículos"
                descripcion="Flota disponible para las rutas. Solo los vehículos disponibles aparecen al crear una ruta."
                nombre={{ singular: 'vehículo', articulo: 'el' }}
                datos={vehiculos.datos}
                cargando={vehiculos.cargando}
                error={vehiculos.error}
                recargar={vehiculos.recargar}
                clave={(v) => v.id}
                etiqueta={(v) => `el vehículo ${v.patente}`}
                textoBusqueda={(v) => `${v.patente} ${v.tipo}`}
                columnas={[
                    { etiqueta: 'Patente', celda: (v) => <strong className="patente">{v.patente}</strong> },
                    { etiqueta: 'Tipo', celda: (v) => v.tipo },
                    { etiqueta: 'Frío', celda: (v) => (v.refrigerado ? <span className="tag">❄ Refrigerado</span> : <span className="tag warning">Sin frío</span>) },
                    { etiqueta: 'Estado', celda: (v) => (v.activo ? <span className="tag">Disponible</span> : <span className="tag danger">Fuera de servicio</span>) },
                ]}
                campos={CAMPOS_VEHICULO}
                nuevo={{ tipo: '', patente: '', refrigerado: '1', activo: '1' }}
                aFormulario={(v) => ({ tipo: v.tipo, patente: v.patente, refrigerado: v.refrigerado ? '1' : '', activo: v.activo ? '1' : '' })}
                crear={(v) => RutaService.crearVehiculo(aVehiculo(v))}
                actualizar={(x, v) => RutaService.actualizarVehiculo(x.id, aVehiculo(v))}
                eliminar={(v) => RutaService.eliminarVehiculo(v.id)}
                avisoEliminar={() => 'Si el vehículo está en una ruta planificada o en curso, el sistema no dejará borrarlo. Puedes marcarlo como fuera de servicio.'}
            />

            {confirmar && (
                <ConfirmDialog
                    titulo={confirmar.tipo === 'cancelar' ? `¿Cancelar la ruta ${confirmar.ruta.codigo}?` : `¿Eliminar la ruta ${confirmar.ruta.codigo}?`}
                    mensaje={confirmar.tipo === 'cancelar'
                        ? 'La ruta queda cancelada y sus paradas pendientes vuelven a quedar sin ruta.'
                        : 'La ruta y sus paradas se borran para siempre. Los pedidos no se eliminan.'}
                    textoConfirmar={confirmar.tipo === 'cancelar' ? 'Cancelar ruta' : 'Eliminar'}
                    onConfirmar={() => void ejecutarConfirmacion()}
                    onCancelar={() => setConfirmar(null)}
                />
            )}
        </section>
    );
};

export default RoutesSection;
