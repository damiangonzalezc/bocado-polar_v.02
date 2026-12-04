// pages/Repartidor.tsx · Ruta del día del repartidor
// Turno con temperatura de salida, cuenta regresiva de la cadena de frío (ms-frio), próxima parada
// destacada con llamar / navegar, entregas con evidencia (foto o firma) y cobro contra entrega,
// entregas fallidas y cierre de caja (ms-reparto).

import React, { useCallback, useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import FormField from '../components/FormField';
import FormSummary from '../components/FormSummary';
import ProfileMenu from '../components/ProfileMenu';
import Loader from '../components/Loader';
import SignaturePad from '../components/SignaturePad';
import { useAuth } from '../hooks/useAuth';
import { useForm } from '../hooks/useForm';
import { useToast } from '../hooks/useToast';
import RepartoService from '../services/repartoService';
import RutaService from '../services/rutaService';
import FrioService from '../services/frioService';
import ValidationService from '../services/validationService';
import FormatService from '../services/formatService';
import { estadoHttp, mensajeError } from '../services/apiClient';
import type { CierreCaja, CuentaRegresiva, Parada, Ruta, TipoCobro, TipoIncidencia, Turno } from '../types';
import '../styles/repartidor.css';

const MAX_FOTO_BYTES = 2 * 1024 * 1024;
type Pestana = 'pendientes' | 'hechas' | 'proximas';

const mapa = (p: Parada) => `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(`${p.direccion}, ${p.comuna}, Chile`)}`;
const telefono = (t: string) => `tel:${t.replace(/[^\d+]/g, '')}`;

const Ico: React.FC<{ d: string }> = ({ d }) => <svg viewBox="0 0 24 24" aria-hidden="true"><path d={d} /></svg>;
const I_TEL = 'M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2';
const I_MAPA = 'M12 21s-7-6.2-7-12a7 7 0 0 1 14 0c0 5.8-7 12-7 12zM12 11.5a2.5 2.5 0 1 0 0-5 2.5 2.5 0 0 0 0 5z';
const I_FRIO = 'M12 2v20M4 6l16 12M20 6L4 18M9 3l3 3 3-3M9 21l3-3 3 3';
const I_CAMION = 'M3 6h11v10H3zM14 9h4l3 3v4h-7M7 19a2 2 0 1 0 0-4 2 2 0 0 0 0 4zM17 19a2 2 0 1 0 0-4 2 2 0 0 0 0 4z';

const saludo = (ahora: Date) => {
    const h = ahora.getHours();
    return h < 12 ? 'Buenos días' : h < 20 ? 'Buenas tardes' : 'Buenas noches';
};

const Repartidor: React.FC = () => {
    const { usuario } = useAuth();
    const { mostrar } = useToast();
    const [turno, setTurno] = useState<Turno | null>(null);
    const [ruta, setRuta] = useState<Ruta | null>(null);
    const [proximas, setProximas] = useState<Ruta[]>([]);
    // Turno que quedó abierto de un día anterior: no tiene sentido mostrar la cuenta regresiva.
    const [turnoViejo, setTurnoViejo] = useState(false);
    const [cuenta, setCuenta] = useState<CuentaRegresiva | null>(null);
    const [cierre, setCierre] = useState<CierreCaja | null>(null);
    const [cargando, setCargando] = useState(true);
    const [error, setError] = useState('');
    const [abierta, setAbierta] = useState<{ id: number; modo: 'entregar' | 'fallida' } | null>(null);
    const [pestana, setPestana] = useState<Pestana>('pendientes');
    const [ahora] = useState(() => new Date());
    const repartidorId = usuario?.id ?? 0;

    const cargar = useCallback(async () => {
        try {
            const t = await RepartoService.turnoActivo(repartidorId).catch((e) => (estadoHttp(e) === 404 ? null : Promise.reject(e)));
            setTurno(t);
            setTurnoViejo(!!t && new Date(t.inicio).toDateString() !== new Date().toDateString());
            const r = await RutaService.rutaDelDia(repartidorId).catch((e) => (estadoHttp(e) === 404 ? null : Promise.reject(e)));
            setRuta(r);
            setProximas(await RutaService.proximas(repartidorId).catch(() => []));
            setCuenta(t ? await FrioService.cuentaRegresiva(t.id).catch(() => null) : null);
            setError('');
        } catch (e) {
            setError(mensajeError(e));
        } finally {
            setCargando(false);
        }
    }, [repartidorId]);

    useEffect(() => {
        // Carga asíncrona: el estado se actualiza después de responder el backend.
        // oxlint-disable-next-line react/set-state-in-effect
        void cargar();
    }, [cargar]);

    // La cuenta regresiva se actualiza cada minuto mientras haya turno.
    useEffect(() => {
        if (!turno) return;
        const t = setInterval(() => {
            FrioService.cuentaRegresiva(turno.id).then(setCuenta).catch(() => undefined);
        }, 60000);
        return () => clearInterval(t);
    }, [turno]);

    if (cargando) return <Shell><Loader texto="Cargando tu ruta…" /></Shell>;

    const paradas = [...(ruta?.paradas ?? [])].sort((a, b) => a.orden - b.orden);
    const pendientes = paradas.filter((p) => p.estado === 'PENDIENTE');
    const hechas = paradas.filter((p) => p.estado !== 'PENDIENTE');
    const entregadas = paradas.filter((p) => p.estado === 'ENTREGADA').length;
    const fallidas = paradas.length - pendientes.length - entregadas;
    const avance = paradas.length ? Math.round((hechas.length / paradas.length) * 100) : 0;
    const porCobrar = pendientes.filter((p) => p.cobrarAlEntregar).reduce((s, p) => s + (p.montoACobrar ?? 0), 0);
    const siguiente = pendientes[0];

    const listo = (texto: string, tipo?: 'ok' | 'error') => {
        setAbierta(null);
        mostrar(texto, tipo);
        void cargar();
    };

    const acciones = (p: Parada, destacada = false) => {
        if (!turno) return <p className="muted driver-hint">Inicia tu turno para registrar esta entrega.</p>;
        if (abierta?.id === p.id) {
            return abierta.modo === 'entregar'
                ? <FormEntrega parada={p} turno={turno} repartidorId={repartidorId} onCancelar={() => setAbierta(null)} onListo={() => listo('Entrega registrada')} />
                : <FormFallida parada={p} turno={turno} repartidorId={repartidorId} onCancelar={() => setAbierta(null)} onListo={() => listo('Incidencia registrada', 'error')} />;
        }
        return (
            <div className={`stop-actions${destacada ? ' big' : ''}`}>
                <button type="button" className="btn driver-ok" onClick={() => setAbierta({ id: p.id, modo: 'entregar' })}>✓ Entregar</button>
                <button type="button" className="btn secondary" onClick={() => setAbierta({ id: p.id, modo: 'fallida' })}>No se pudo</button>
            </div>
        );
    };

    return (
        <Shell>
            <section className="driver-hero" aria-labelledby="ruta-titulo">
                <p className="driver-hero__hola">{saludo(ahora)}, {usuario?.nombre ?? 'repartidor'}</p>
                <h1 id="ruta-titulo">{ruta ? `Ruta ${ruta.codigo}` : 'Ruta del día'}</h1>
                <p className="driver-hero__sub">
                    {ahora.toLocaleDateString('es-CL', { weekday: 'long', day: 'numeric', month: 'long' })}
                    {ruta?.horaSalida && ` · salida ${ruta.horaSalida.slice(0, 5)}`}
                </p>
                <div className="driver-chips">
                    <span className="d-chip"><Ico d={I_CAMION} />{ruta?.vehiculo ? `${ruta.vehiculo.tipo} · ${ruta.vehiculo.patente}` : 'Sin vehículo'}</span>
                    {turno && <span className={`d-chip${turno.alertaTemperatura ? ' bad' : ''}`}><Ico d={I_FRIO} />Caja {turno.tempCajaInicial}°C</span>}
                    {turno ? <span className="d-chip ok">● En turno</span> : <span className="d-chip">Turno sin iniciar</span>}
                </div>
                {paradas.length > 0 && (
                    <div className="driver-progress">
                        <div className="driver-progress__txt"><strong>{hechas.length} de {paradas.length}</strong> paradas · {avance}%</div>
                        <div className="progress" role="progressbar" aria-valuemin={0} aria-valuemax={100} aria-valuenow={avance} aria-label="Avance de la ruta">
                            <div style={{ width: `${avance}%` }} />
                        </div>
                    </div>
                )}
            </section>

            {error && <p className="notice error" role="alert">{error} <button type="button" className="link" onClick={cargar}>Reintentar</button></p>}
            {cierre && <ResumenCierre cierre={cierre} />}
            {!turno && !cierre && <IniciarTurno repartidorId={repartidorId} ruta={ruta} onIniciado={(t) => { setTurno(t); void cargar(); }} />}

            {turno?.alertaTemperatura && <p className="notice error" role="alert">La caja salió sobre el máximo permitido (-15 °C). Revisa el equipo de frío antes de seguir.</p>}
            {turnoViejo && turno && (
                <p className="notice warning" role="status">
                    Tienes un turno abierto desde el {FormatService.fechaHora(turno.inicio)}. Ciérralo abajo con «Cerrar turno» y luego inicia el de hoy.
                </p>
            )}
            {cuenta && !turnoViejo && <PanelFrio cuenta={cuenta} />}

            <div className="driver-stats" aria-label="Resumen de entregas">
                <div><span className="metric">{pendientes.length}</span><small>Pendientes</small></div>
                <div className="ok"><span className="metric">{entregadas}</span><small>Entregadas</small></div>
                <div className="bad"><span className="metric">{fallidas}</span><small>Fallidas</small></div>
                <div className="cash"><span className="metric">{FormatService.dinero(porCobrar)}</span><small>Por cobrar</small></div>
            </div>

            <nav className="driver-tabs" aria-label="Paradas">
                {([
                    ['pendientes', `Pendientes (${pendientes.length})`],
                    ['hechas', `Hechas (${hechas.length})`],
                    ['proximas', `Próximos días (${proximas.length})`],
                ] as const).map(([id, texto]) => (
                    <button key={id} type="button" className={pestana === id ? 'on' : ''} aria-pressed={pestana === id} onClick={() => setPestana(id)}>{texto}</button>
                ))}
            </nav>

            {pestana === 'pendientes' && (
                <section aria-label="Entregas pendientes">
                    {paradas.length === 0 && <p className="empty">No hay entregas asignadas para hoy.</p>}
                    {paradas.length > 0 && !siguiente && <p className="notice success">¡Ruta completa! Ya puedes cerrar tu turno y rendir la caja.</p>}
                    {siguiente && (
                        <article className="next-stop" aria-labelledby={`stop-${siguiente.id}`}>
                            <p className="next-stop__label">Próxima parada · {siguiente.orden} de {paradas.length}</p>
                            <ParadaInfo p={siguiente} titulo={`stop-${siguiente.id}`} />
                            <div className="contact-row">
                                {siguiente.telefono && <a className="btn secondary" href={telefono(siguiente.telefono)}><Ico d={I_TEL} />Llamar</a>}
                                <a className="btn secondary" href={mapa(siguiente)} target="_blank" rel="noreferrer"><Ico d={I_MAPA} />Cómo llegar</a>
                            </div>
                            {acciones(siguiente, true)}
                        </article>
                    )}
                    {pendientes.slice(1).length > 0 && <h2 className="driver-sub">Después</h2>}
                    {pendientes.slice(1).map((p) => (
                        <article key={p.id} className="route-item" aria-labelledby={`stop-${p.id}`}>
                            <span className="stop-num" aria-hidden="true">{p.orden}</span>
                            <div className="route-item__body">
                                <ParadaInfo p={p} titulo={`stop-${p.id}`} />
                                <div className="contact-row small">
                                    {p.telefono && <a className="icon-link" href={telefono(p.telefono)} aria-label={`Llamar a ${p.cliente ?? 'cliente'}`}><Ico d={I_TEL} /></a>}
                                    <a className="icon-link" href={mapa(p)} target="_blank" rel="noreferrer" aria-label={`Cómo llegar a ${p.direccion}`}><Ico d={I_MAPA} /></a>
                                </div>
                                {acciones(p)}
                            </div>
                        </article>
                    ))}
                </section>
            )}

            {pestana === 'hechas' && (
                <section aria-label="Entregas realizadas">
                    {hechas.length === 0 && <p className="empty">Todavía no registras entregas.</p>}
                    {hechas.map((p) => (
                        <article key={p.id} className={`route-item done ${p.estado === 'ENTREGADA' ? 'ok' : 'bad'}`}>
                            <span className="stop-num" aria-hidden="true">{p.estado === 'ENTREGADA' ? '✓' : '✕'}</span>
                            <div className="route-item__body">
                                <h3>{p.codigoPedido ?? `Pedido ${p.pedidoId}`}</h3>
                                <p className="muted">{p.cliente ? `${p.cliente} · ` : ''}{p.direccion}, {p.comuna}</p>
                                {p.estado === 'ENTREGADA'
                                    ? <span className="status ok">Entregado{p.cobrarAlEntregar ? ` · cobrado ${FormatService.dinero(p.montoACobrar)}` : ''}</span>
                                    : <span className="status bad">No entregado: {p.motivoFalla}</span>}
                            </div>
                        </article>
                    ))}
                </section>
            )}

            {pestana === 'proximas' && (
                <section aria-label="Próximas rutas">
                    {proximas.length === 0 && <p className="empty">No tienes rutas asignadas para los próximos días.</p>}
                    {proximas.length > 0 && <p className="muted">Podrás registrar estas entregas el día de la ruta.</p>}
                    {proximas.map((r) => (
                        <details key={r.id} className="card future-route">
                            <summary>
                                <strong>{FormatService.fecha(r.fecha)} · Ruta {r.codigo}</strong>
                                <small className="muted">Salida {r.horaSalida?.slice(0, 5)} · {r.vehiculo ? `${r.vehiculo.tipo} ${r.vehiculo.patente}` : 'vehículo por asignar'} · {r.paradas.length} parada{r.paradas.length === 1 ? '' : 's'}</small>
                            </summary>
                            {[...r.paradas].sort((a, b) => a.orden - b.orden).map((p) => (
                                <div key={p.id} className="route-item compact">
                                    <span className="stop-num" aria-hidden="true">{p.orden}</span>
                                    <div className="route-item__body"><ParadaInfo p={p} /></div>
                                </div>
                            ))}
                        </details>
                    ))}
                </section>
            )}

            {turno && <CerrarTurno turno={turno} pendientes={pendientes.length} onCerrado={(c) => { setCierre(c); setTurno(null); void cargar(); }} />}
            <Link className="btn ghost driver-btn" to="/">Volver al portal</Link>
        </Shell>
    );
};

/* ---------------- Piezas de la vista ---------------- */

const ParadaInfo: React.FC<{ p: Parada; titulo?: string }> = ({ p, titulo }) => (
    <div className="stop-info">
        <h3 id={titulo}>{p.cliente ?? p.codigoPedido ?? `Pedido ${p.pedidoId}`}</h3>
        <p className="stop-info__dir">{p.direccion}, {p.comuna}</p>
        {p.referencia && <p className="muted stop-info__ref">{p.referencia}</p>}
        <div className="driver-chips">
            {p.codigoPedido && p.cliente && <span className="d-chip">{p.codigoPedido}</span>}
            {p.horario && <span className="d-chip">🕑 {p.horario}</span>}
            {p.cobrarAlEntregar
                ? <span className="d-chip warn">Cobrar {FormatService.dinero(p.montoACobrar)}</span>
                : <span className="d-chip ok">Pagado</span>}
        </div>
    </div>
);

const PanelFrio: React.FC<{ cuenta: CuentaRegresiva }> = ({ cuenta }) => {
    const restante = Math.max(0, cuenta.minutosRestantes);
    const pct = cuenta.limiteMin ? Math.min(100, Math.round((restante / cuenta.limiteMin) * 100)) : 0;
    const nivel = cuenta.excedida ? 'bad' : cuenta.debeAvisar ? 'warn' : '';
    const hh = Math.floor(restante / 60);
    const mm = String(restante % 60).padStart(2, '0');
    return (
        <section className={`card cold-panel ${nivel}`} aria-label="Cadena de frío" role="status">
            <div className="cold-panel__top">
                <div>
                    <small className="muted">Cadena de frío</small>
                    <div className={`timer ${nivel}`}>{cuenta.excedida ? '00:00' : `${hh}:${mm}`}</div>
                </div>
                <p className="cold-panel__msg">
                    {cuenta.excedida
                        ? `Se superaron los ${cuenta.limiteMin} min en ruta: prioriza las entregas que quedan.`
                        : cuenta.debeAvisar
                            ? `Quedan menos de ${cuenta.umbralAvisoMin} min: apura las últimas paradas.`
                            : `de ${cuenta.limiteMin} min permitidos fuera de la cámara.`}
                </p>
            </div>
            <div className="progress"><div style={{ width: `${pct}%` }} /></div>
        </section>
    );
};

const Shell: React.FC<{ children: React.ReactNode }> = ({ children }) => (
    <>
        <a className="skip-link" href="#contenido">Saltar al contenido</a>
        <header className="driver-header">
            <Link className="brand" to="/"><img src="/img/logo.svg" alt="" width={32} height={32} /> BOCADO_Polar <span className="driver-header__rol">Repartidor</span></Link>
            <div className="auth-slot">
                <ProfileMenu />
            </div>
        </header>
        <main id="contenido" className="container">
            <div className="mobile-card">{children}</div>
        </main>
    </>
);

const IniciarTurno: React.FC<{ repartidorId: number; ruta: Ruta | null; onIniciado: (t: Turno) => void }> = ({ repartidorId, ruta, onIniciado }) => {
    const { mostrar } = useToast();
    const [enviando, setEnviando] = useState(false);
    const form = useForm(
        { temp: { reglas: [ValidationService.requerido('La temperatura de la caja'), ValidationService.rango(-40, 15, '°C')] } },
        { temp: '-18' },
        'turno-',
    );

    const enviar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!form.validarTodo()) return;
        setEnviando(true);
        try {
            const t = await RepartoService.iniciarTurno(repartidorId, ValidationService.numero(form.valores.temp));
            mostrar(t.alertaTemperatura ? 'Turno iniciado con alerta de temperatura' : 'Turno iniciado: ¡buen viaje!', t.alertaTemperatura ? 'error' : 'ok');
            onIniciado(t);
        } catch (err) {
            form.setResumen(mensajeError(err));
        } finally {
            setEnviando(false);
        }
    };

    return (
        <form className="form card" noValidate onSubmit={enviar} aria-label="Iniciar turno">
            <h2>Iniciar turno</h2>
            <p className="muted">{ruta ? `Ruta asignada: ${ruta.codigo} · ${ruta.nombre} (${ruta.paradas.length} paradas)` : 'No tienes ruta asignada hoy.'}</p>
            <FormSummary mensaje={form.resumen} />
            <FormField id="turno-temp" label="Temperatura de la caja al salir (°C)" hint="RN-01: debe estar a -15 °C o menos." error={form.errores.temp}>
                <input {...form.campo('temp')} type="number" step={0.5} />
            </FormField>
            <button className="btn driver-btn" disabled={enviando}>{enviando ? 'Iniciando…' : 'Iniciar ruta'}</button>
        </form>
    );
};

interface FormParadaProps {
    parada: Parada;
    turno: Turno;
    repartidorId: number;
    onCancelar: () => void;
    onListo: () => void;
}

const FormEntrega: React.FC<FormParadaProps> = ({ parada, turno, repartidorId, onCancelar, onListo }) => {
    const [foto, setFoto] = useState('');
    const [firma, setFirma] = useState('');
    const [enviando, setEnviando] = useState(false);
    const V = ValidationService;
    const monto = parada.montoACobrar ?? 0;
    const pre = `ent-${parada.id}-`;

    const form = useForm(
        {
            recibidoPor: { reglas: [V.requerido('Quién recibe'), V.texto(2, 80)] },
            temp: { reglas: [V.rango(-40, 15, '°C')] },
            tipoCobro: { reglas: [] },
            pagaCon: {
                reglas: parada.cobrarAlEntregar
                    ? [(v, vals) => {
                        if (vals.tipoCobro !== 'EFECTIVO') return '';
                        if (!v.trim()) return 'Indica con cuánto paga el cliente.';
                        const n = V.numero(v);
                        return Number.isNaN(n) || n < monto ? `Debe ser igual o mayor a ${FormatService.dinero(monto)}.` : '';
                    }]
                    : [],
            },
        },
        { recibidoPor: parada.cliente ?? '', temp: '-18', tipoCobro: 'EFECTIVO', pagaCon: '' },
        pre,
    );

    const leerFoto = (e: React.ChangeEvent<HTMLInputElement>) => {
        const archivo = e.target.files?.[0];
        if (!archivo) return setFoto('');
        if (!archivo.type.startsWith('image/')) return form.setResumen('La evidencia debe ser una imagen.');
        if (archivo.size > MAX_FOTO_BYTES) return form.setResumen('La foto supera los 2 MB. Usa una de menor tamaño.');
        const lector = new FileReader();
        lector.onload = () => setFoto(String(lector.result));
        lector.readAsDataURL(archivo);
    };

    const vuelto = form.valores.tipoCobro === 'EFECTIVO' && form.valores.pagaCon ? V.numero(form.valores.pagaCon) - monto : 0;

    const enviar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!form.validarTodo()) return;
        if (!foto && !firma) {
            form.setResumen('La entrega necesita evidencia: toma una foto o pide la firma del cliente.');
            return;
        }
        setEnviando(true);
        try {
            await RepartoService.registrarEntrega({
                repartidorId,
                turnoId: turno.id,
                pedidoId: parada.pedidoId,
                paradaId: parada.id,
                recibidoPor: form.valores.recibidoPor.trim(),
                tempEntrega: form.valores.temp ? V.numero(form.valores.temp) : undefined,
                fotoUrl: foto || undefined,
                firmaUrl: firma || undefined,
                cobro: parada.cobrarAlEntregar
                    ? {
                        tipo: form.valores.tipoCobro as TipoCobro,
                        pagaCon: form.valores.tipoCobro === 'EFECTIVO' ? V.numero(form.valores.pagaCon) : undefined,
                    }
                    : undefined,
            });
            onListo();
        } catch (err) {
            form.setResumen(mensajeError(err));
        } finally {
            setEnviando(false);
        }
    };

    return (
        <form className="form stop-form" noValidate onSubmit={enviar} aria-label={`Registrar entrega de ${parada.codigoPedido}`}>
            <FormSummary mensaje={form.resumen} />
            <FormField id={`${pre}recibidoPor`} label="Recibido por" error={form.errores.recibidoPor}>
                <input {...form.campo('recibidoPor')} type="text" />
            </FormField>
            <FormField id={`${pre}temp`} label="Temperatura al entregar (°C)" error={form.errores.temp}>
                <input {...form.campo('temp')} type="number" step={0.5} />
            </FormField>
            {parada.cobrarAlEntregar && (
                <fieldset>
                    <legend>Cobro: {FormatService.dinero(monto)}</legend>
                    <FormField id={`${pre}tipoCobro`} label="Medio de pago">
                        <select {...form.campo('tipoCobro', 'select')}>
                            <option value="EFECTIVO">Efectivo</option>
                            <option value="POS_MOVIL">POS móvil</option>
                            <option value="TRANSFERENCIA">Transferencia</option>
                        </select>
                    </FormField>
                    {form.valores.tipoCobro === 'EFECTIVO' && (
                        <FormField id={`${pre}pagaCon`} label="Paga con" error={form.errores.pagaCon}>
                            <input {...form.campo('pagaCon')} type="number" min={0} step={1000} />
                        </FormField>
                    )}
                    {vuelto > 0 && <p className="status ok">Vuelto: {FormatService.dinero(vuelto)}</p>}
                </fieldset>
            )}
            <div className="field">
                <label htmlFor={`${pre}foto`}>Foto de la entrega</label>
                <input id={`${pre}foto`} className="input" type="file" accept="image/*" capture="environment" onChange={leerFoto} />
                {foto && <img className="preview-img" src={foto} alt="Vista previa de la evidencia" />}
            </div>
            <div className="field">
                <label htmlFor={`${pre}firma`}>Firma del cliente</label>
                <SignaturePad id={`${pre}firma`} onCambio={setFirma} />
            </div>
            <button className="btn warning driver-btn" disabled={enviando}>{enviando ? 'Registrando…' : 'Confirmar entrega'}</button>
            <button type="button" className="btn secondary driver-btn" onClick={onCancelar}>Cancelar</button>
        </form>
    );
};

const FormFallida: React.FC<FormParadaProps> = ({ parada, turno, repartidorId, onCancelar, onListo }) => {
    const [enviando, setEnviando] = useState(false);
    const pre = `fal-${parada.id}-`;
    const form = useForm(
        {
            tipo: { reglas: [ValidationService.requerido('El motivo')] },
            nota: { reglas: [ValidationService.requerido('El detalle'), ValidationService.largo(5, 300)] },
        },
        { tipo: 'CLIENTE_AUSENTE', nota: '' },
        pre,
    );

    const enviar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!form.validarTodo()) return;
        setEnviando(true);
        try {
            await RepartoService.registrarFallida({
                repartidorId,
                turnoId: turno.id,
                pedidoId: parada.pedidoId,
                paradaId: parada.id,
                tipo: form.valores.tipo as TipoIncidencia,
                nota: form.valores.nota.trim(),
            });
            onListo();
        } catch (err) {
            form.setResumen(mensajeError(err));
        } finally {
            setEnviando(false);
        }
    };

    return (
        <form className="form stop-form" noValidate onSubmit={enviar} aria-label={`Entrega fallida de ${parada.codigoPedido}`}>
            <FormSummary mensaje={form.resumen} />
            <FormField id={`${pre}tipo`} label="Motivo">
                <select {...form.campo('tipo', 'select')}>
                    <option value="CLIENTE_AUSENTE">Cliente ausente</option>
                    <option value="DIRECCION_INCORRECTA">Dirección incorrecta</option>
                    <option value="RECHAZO_PRODUCTO">Rechazó el producto</option>
                    <option value="OTRO">Otro</option>
                </select>
            </FormField>
            <FormField id={`${pre}nota`} label="Detalle" hint="Entre 5 y 300 caracteres." error={form.errores.nota}>
                <textarea {...form.campo('nota')} className={`${form.clase('nota')} textarea`} maxLength={300} />
            </FormField>
            <button className="btn danger driver-btn" disabled={enviando}>{enviando ? 'Registrando…' : 'Registrar incidencia'}</button>
            <button type="button" className="btn secondary driver-btn" onClick={onCancelar}>Cancelar</button>
        </form>
    );
};

const CerrarTurno: React.FC<{ turno: Turno; pendientes: number; onCerrado: (c: CierreCaja) => void }> = ({ turno, pendientes, onCerrado }) => {
    const [abierto, setAbierto] = useState(false);
    const [enviando, setEnviando] = useState(false);
    const form = useForm(
        { efectivo: { reglas: [ValidationService.requerido('El efectivo rendido'), ValidationService.rango(0, 100000000, 'CLP')] } },
        { efectivo: '0' },
        'cierre-',
    );

    if (!abierto) {
        return <button type="button" className="btn secondary driver-btn" onClick={() => setAbierto(true)}>Cerrar turno y rendir caja</button>;
    }

    const enviar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!form.validarTodo()) return;
        setEnviando(true);
        try {
            onCerrado(await RepartoService.cerrarTurno(turno.id, ValidationService.numero(form.valores.efectivo)));
        } catch (err) {
            form.setResumen(mensajeError(err));
        } finally {
            setEnviando(false);
        }
    };

    return (
        <form className="form card" noValidate onSubmit={enviar} aria-label="Cerrar turno">
            <h2>Cierre de caja</h2>
            {pendientes > 0 && <p className="notice warning">Aún tienes {pendientes} parada{pendientes === 1 ? '' : 's'} sin registrar. Márcalas como entregadas o fallidas antes de cerrar.</p>}
            <FormSummary mensaje={form.resumen} />
            <FormField id="cierre-efectivo" label="Efectivo que entregas (CLP)" hint="Suma de los cobros en efectivo del día." error={form.errores.efectivo}>
                <input {...form.campo('efectivo')} type="number" min={0} step={100} />
            </FormField>
            <button className="btn driver-btn" disabled={enviando}>{enviando ? 'Cerrando…' : 'Confirmar cierre'}</button>
            <button type="button" className="btn secondary driver-btn" onClick={() => setAbierto(false)}>Cancelar</button>
        </form>
    );
};

const ResumenCierre: React.FC<{ cierre: CierreCaja }> = ({ cierre }) => (
    <div className={`notice ${cierre.diferencia === 0 ? 'success' : 'warning'}`} role="status">
        <h2>Turno cerrado</h2>
        <dl className="specs">
            <dt>Entregas</dt><dd>{cierre.entregas} ({cierre.fallidas} fallidas)</dd>
            <dt>Efectivo esperado</dt><dd>{FormatService.dinero(cierre.efectivoEsperado)}</dd>
            <dt>Efectivo rendido</dt><dd>{FormatService.dinero(cierre.efectivoRendido)}</dd>
            <dt>Diferencia</dt><dd className={cierre.diferencia === 0 ? 'status ok' : 'status bad'}>{FormatService.dinero(cierre.diferencia)}</dd>
            <dt>POS / Transferencias</dt><dd>{FormatService.dinero(cierre.pos)} / {FormatService.dinero(cierre.transferencia)}</dd>
        </dl>
    </div>
);

export default Repartidor;
