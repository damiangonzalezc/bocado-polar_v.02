// components/admin/MarketingSection.tsx · Cupones, canales y rescate de carritos abandonados (ms-marketing)

import React, { useState } from 'react';
import Loader from '../Loader';
import Paginador from '../Paginador';
import CrudTable from './CrudTable';
import type { CampoForm } from './FormDialog';
import { useApi } from '../../hooks/useApi';
import { usePaginacion } from '../../hooks/usePaginacion';
import { useToast } from '../../hooks/useToast';
import MarketingService from '../../services/marketingService';
import ValidationService from '../../services/validationService';
import FormatService from '../../services/formatService';
import { mensajeError } from '../../services/apiClient';
import type { CanalData, Cupon, CuponData, TipoDescuento } from '../../types';

const V = ValidationService;

const CAMPOS_CUPON: CampoForm[] = [
    { nombre: 'codigo', etiqueta: 'Código', reglas: [V.requerido('El código'), V.codigoCupon()], formato: (v) => v.trim().toUpperCase(), ayuda: '4 a 16 letras o números, sin espacios.', atributos: { maxLength: 16 } },
    {
        nombre: 'tipo', etiqueta: 'Tipo de descuento', tipo: 'select', reglas: [V.requerido('El tipo')],
        opciones: [{ valor: 'PORCENTAJE', texto: 'Porcentaje (%)' }, { valor: 'MONTO_FIJO', texto: 'Monto fijo (CLP)' }],
    },
    {
        nombre: 'valor', etiqueta: 'Descuento', tipo: 'number', atributos: { min: 1 },
        reglas: [V.requerido('El descuento'), (v, vals) => (vals.tipo === 'PORCENTAJE' ? V.rango(1, 100, '%')(v, vals) : V.rango(1, 1000000, 'CLP')(v, vals))],
        ayuda: 'Porcentaje: 1 a 100. Monto fijo: en pesos.',
    },
    { nombre: 'compraMinima', etiqueta: 'Compra mínima (CLP)', tipo: 'number', reglas: [V.rango(0, 10000000, 'CLP')], atributos: { min: 0 } },
    { nombre: 'limiteUsos', etiqueta: 'Límite de usos', tipo: 'number', reglas: [V.requerido('El límite de usos'), V.entero(1, 100000)], atributos: { min: 1 } },
    { nombre: 'limitePorCliente', etiqueta: 'Usos por cliente', tipo: 'number', reglas: [V.requerido('Los usos por cliente'), V.entero(1, 100)], atributos: { min: 1 } },
    { nombre: 'vence', etiqueta: 'Vence', tipo: 'date', reglas: [V.requerido('El vencimiento'), V.fechaFutura()], atributos: { min: FormatService.fechaEnDias(0) } },
    { nombre: 'activo', etiqueta: 'Cupón activo (se puede usar en el checkout)', tipo: 'checkbox' },
];

const CAMPOS_CANAL: CampoForm[] = [
    { nombre: 'canal', etiqueta: 'Canal', reglas: [V.requerido('El canal'), V.largo(2, 40)], ayuda: 'Ej: Instagram, Google, Correo.', atributos: { maxLength: 40 } },
    { nombre: 'visitas', etiqueta: 'Visitas', tipo: 'number', reglas: [V.entero(0, 100000000)], atributos: { min: 0 } },
    { nombre: 'pedidos', etiqueta: 'Pedidos', tipo: 'number', reglas: [V.entero(0, 10000000)], atributos: { min: 0 } },
    { nombre: 'ingresos', etiqueta: 'Ingresos (CLP)', tipo: 'number', reglas: [V.rango(0, 100000000000, 'CLP')], atributos: { min: 0 } },
];

const aCupon = (v: Record<string, string>): CuponData => ({
    codigo: v.codigo.trim().toUpperCase(),
    tipo: v.tipo as TipoDescuento,
    valor: V.numero(v.valor),
    compraMinima: V.numero(v.compraMinima || '0'),
    limiteUsos: Number(v.limiteUsos),
    limitePorCliente: Number(v.limitePorCliente || '1'),
    activo: v.activo === '1',
    vence: v.vence,
});

const aCanal = (v: Record<string, string>): CanalData => ({
    canal: v.canal.trim(),
    visitas: Number(v.visitas || '0'),
    pedidos: Number(v.pedidos || '0'),
    ingresos: V.numero(v.ingresos || '0'),
});

const MarketingSection: React.FC = () => {
    const { mostrar } = useToast();
    const cupones = useApi(() => MarketingService.cupones());
    const canales = useApi(() => MarketingService.canales());
    const abandonados = useApi(() => MarketingService.abandonados());
    const [cuponRescate, setCuponRescate] = useState<Record<number, string>>({});

    const accion = async (fn: () => Promise<unknown>, exito: string, recargar: () => Promise<void>) => {
        try {
            await fn();
            mostrar(exito);
            void recargar();
        } catch (err) {
            mostrar(mensajeError(err), 'error');
        }
    };

    const pagAband = usePaginacion(abandonados.datos);

    return (
        <section aria-labelledby="mkt-titulo">
            <div className="section-title"><h1 id="mkt-titulo">Marketing y promociones</h1></div>

            <CrudTable<Cupon>
                id="cupones"
                titulo="Cupones"
                descripcion="Descuentos que el cliente escribe en el checkout."
                nombre={{ singular: 'cupón', articulo: 'el' }}
                datos={cupones.datos}
                cargando={cupones.cargando}
                error={cupones.error}
                recargar={cupones.recargar}
                clave={(c) => c.id}
                etiqueta={(c) => `el cupón ${c.codigo}`}
                textoBusqueda={(c) => c.codigo}
                columnas={[
                    { etiqueta: 'Código', celda: (c) => <strong>{c.codigo}</strong> },
                    {
                        etiqueta: 'Descuento',
                        celda: (c) => <>{c.tipo === 'PORCENTAJE' ? `${c.valor}%` : FormatService.dinero(c.valor)}{c.compraMinima > 0 && <><br /><small className="muted">mín. {FormatService.dinero(c.compraMinima)}</small></>}</>,
                    },
                    { etiqueta: 'Usos', celda: (c) => `${c.usos} / ${c.limiteUsos}` },
                    { etiqueta: 'Vence', celda: (c) => <>{FormatService.fecha(c.vence)} {FormatService.diasHasta(c.vence) < 0 && <span className="tag danger">Vencido</span>}</> },
                    {
                        etiqueta: 'Estado',
                        celda: (c) => (
                            <button
                                type="button"
                                className={`switch${c.activo ? ' on' : ''}`}
                                role="switch"
                                aria-checked={c.activo}
                                aria-label={`Cupón ${c.codigo} ${c.activo ? 'activo' : 'inactivo'}`}
                                onClick={() => accion(() => MarketingService.activarCupon(c.id, !c.activo), c.activo ? 'Cupón desactivado' : 'Cupón activado', cupones.recargar)}
                            >
                                <span />{c.activo ? 'Activo' : 'Inactivo'}
                            </button>
                        ),
                    },
                ]}
                campos={CAMPOS_CUPON}
                nuevo={{ codigo: '', tipo: 'PORCENTAJE', valor: '', compraMinima: '0', limiteUsos: '100', limitePorCliente: '1', vence: FormatService.fechaEnDias(30), activo: '1' }}
                aFormulario={(c) => ({
                    codigo: c.codigo, tipo: c.tipo, valor: String(c.valor), compraMinima: String(c.compraMinima ?? 0),
                    limiteUsos: String(c.limiteUsos), limitePorCliente: String(c.limitePorCliente ?? 1), vence: c.vence, activo: c.activo ? '1' : '',
                })}
                crear={(v) => MarketingService.crearCupon(aCupon(v))}
                actualizar={(c, v) => MarketingService.actualizarCupon(c.id, aCupon(v))}
                eliminar={(c) => MarketingService.eliminarCupon(c.id)}
                avisoEliminar={(c) => (c.usos > 0
                    ? `Este cupón ya se usó ${c.usos} veces, así que el sistema no permitirá borrarlo. Desactívalo en su lugar.`
                    : 'El cupón se borra para siempre. Esta acción no se puede deshacer.')}
            />

            <CrudTable
                id="canales"
                titulo="Canales de marketing"
                descripcion="Visitas, pedidos e ingresos que llegan por cada canal."
                nombre={{ singular: 'canal', articulo: 'el' }}
                datos={canales.datos}
                cargando={canales.cargando}
                error={canales.error}
                recargar={canales.recargar}
                clave={(c) => c.id}
                etiqueta={(c) => `el canal ${c.canal}`}
                textoBusqueda={(c) => c.canal}
                columnas={[
                    { etiqueta: 'Canal', celda: (c) => <strong>{c.canal}</strong> },
                    { etiqueta: 'Visitas', celda: (c) => c.visitas.toLocaleString('es-CL') },
                    { etiqueta: 'Pedidos', celda: (c) => c.pedidos.toLocaleString('es-CL') },
                    { etiqueta: 'Conversión', celda: (c) => (c.visitas > 0 ? `${((c.pedidos / c.visitas) * 100).toFixed(1).replace('.', ',')}%` : '—') },
                    { etiqueta: 'Ingresos', celda: (c) => FormatService.dinero(c.ingresos) },
                ]}
                campos={CAMPOS_CANAL}
                nuevo={{ canal: '', visitas: '0', pedidos: '0', ingresos: '0' }}
                aFormulario={(c) => ({ canal: c.canal, visitas: String(c.visitas), pedidos: String(c.pedidos), ingresos: String(c.ingresos) })}
                crear={(v) => MarketingService.crearCanal(aCanal(v))}
                actualizar={(c, v) => MarketingService.actualizarCanal(c.id, aCanal(v))}
                eliminar={(c) => MarketingService.eliminarCanal(c.id)}
            />

            <div className="section-title">
                <h2>Carritos abandonados</h2>
                <button type="button" className="btn secondary small" onClick={() => accion(() => MarketingService.detectarAbandonados(), 'Búsqueda de carritos abandonados lista', abandonados.recargar)}>
                    Detectar ahora
                </button>
            </div>
            {abandonados.cargando ? <Loader /> : (
                <div className="table-wrap">
                    <Paginador paginacion={pagAband} nombre="carritos" />
                    <table>
                        <thead><tr><th scope="col">Cliente</th><th scope="col">Carrito</th><th scope="col">Total</th><th scope="col">Rescate</th></tr></thead>
                        <tbody>
                            {pagAband.filas.map((a) => (
                                <tr key={a.id}>
                                    <td>{a.cliente ?? 'Visitante'}<br /><small className="muted">{a.email ?? 'sin correo'} · {FormatService.fechaHora(a.fecha)}</small></td>
                                    <td>{a.resumen}</td>
                                    <td>{FormatService.dinero(a.total)}</td>
                                    <td>
                                        {a.recuperado ? <span className="status ok">Recuperado</span>
                                            : a.correoEnviado ? <span className="status ok">Correo enviado{a.cuponOfrecido ? ` (${a.cuponOfrecido})` : ''}</span>
                                                : a.email ? (
                                                    <div className="qty">
                                                        <label className="visually-hidden" htmlFor={`resc-${a.id}`}>Cupón para {a.cliente}</label>
                                                        <select id={`resc-${a.id}`} className="select small" value={cuponRescate[a.id] ?? ''} onChange={(e) => setCuponRescate({ ...cuponRescate, [a.id]: e.target.value })}>
                                                            <option value="">Sin cupón</option>
                                                            {(cupones.datos ?? []).filter((c) => c.activo).map((c) => <option key={c.id} value={c.codigo}>{c.codigo}</option>)}
                                                        </select>
                                                        <button type="button" className="btn small" onClick={() => accion(() => MarketingService.enviarRescate(a.id, cuponRescate[a.id] ?? ''), 'Correo de rescate enviado', abandonados.recargar)}>Enviar</button>
                                                    </div>
                                                ) : <span className="muted">Sin correo</span>}
                                    </td>
                                </tr>
                            ))}
                            {pagAband.total === 0 && <tr><td className="empty" colSpan={4}>No hay carritos abandonados.</td></tr>}
                        </tbody>
                    </table>
                </div>
            )}
        </section>
    );
};

export default MarketingSection;
