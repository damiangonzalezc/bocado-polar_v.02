// components/admin/ConfigSection.tsx
// Configuración (solo administrador): IVA, zonas de envío, reglas de negocio y empresas de logística (ms-config).

import React, { useState } from 'react';
import Loader from '../Loader';
import ErrorNotice from '../ErrorNotice';
import CrudTable from './CrudTable';
import type { CampoForm } from './FormDialog';
import { useApi } from '../../hooks/useApi';
import { useToast } from '../../hooks/useToast';
import ConfigService from '../../services/configService';
import ValidationService from '../../services/validationService';
import FormatService from '../../services/formatService';
import { mensajeError } from '../../services/apiClient';
import type { EmpresaLogistica, ReglaNegocio, ZonaEnvio } from '../../types';

const V = ValidationService;

const CAMPOS_ZONA: CampoForm[] = [
    { nombre: 'comuna', etiqueta: 'Comuna', reglas: [V.requerido('La comuna'), V.largo(3, 60)], atributos: { maxLength: 60 } },
    { nombre: 'tarifa', etiqueta: 'Tarifa de despacho (CLP)', tipo: 'number', reglas: [V.requerido('La tarifa'), V.rango(0, 1000000, 'CLP')], atributos: { min: 0, step: 10 } },
    { nombre: 'activa', etiqueta: 'Zona activa (los clientes pueden elegirla)', tipo: 'checkbox' },
];

const codigoRegla = (v: string) => (!v.trim() || /^[A-Z0-9_]{3,40}$/.test(v.trim()) ? '' : 'Usa MAYÚSCULAS, números y guion bajo (3 a 40).');
const CAMPOS_REGLA: CampoForm[] = [
    { nombre: 'codigo', etiqueta: 'Código', reglas: [V.requerido('El código'), codigoRegla], formato: (v) => v.trim().toUpperCase(), soloAlCrear: true, ayuda: 'Ej: RESERVA_MIN. No se puede cambiar después.', atributos: { maxLength: 40 } },
    { nombre: 'valor', etiqueta: 'Valor', tipo: 'number', reglas: [V.requerido('El valor'), V.rango(-1000000000, 1000000000)], atributos: { step: 'any' } },
    { nombre: 'unidad', etiqueta: 'Unidad', reglas: [V.largo(0, 20)], ayuda: 'Ej: min, kg, °C, %.', atributos: { maxLength: 20 } },
    { nombre: 'descripcion', etiqueta: 'Descripción', tipo: 'textarea', reglas: [V.requerido('La descripción'), V.largo(3, 200)] },
];

const CAMPOS_EMPRESA: CampoForm[] = [
    { nombre: 'nombre', etiqueta: 'Nombre', reglas: [V.requerido('El nombre'), V.largo(2, 80)], atributos: { maxLength: 80 } },
    { nombre: 'tipo', etiqueta: 'Tipo de servicio', reglas: [V.requerido('El tipo'), V.largo(2, 80)], ayuda: 'Ej: Transporte refrigerado, Última milla.', atributos: { maxLength: 80 } },
    { nombre: 'activa', etiqueta: 'Empresa activa', tipo: 'checkbox' },
];

const ConfigSection: React.FC = () => {
    const { mostrar } = useToast();
    const config = useApi(() => ConfigService.configuracion());
    const zonas = useApi(() => ConfigService.zonas(false));
    const reglas = useApi(() => ConfigService.reglas());
    const empresas = useApi(() => ConfigService.empresas());
    const [ivaEditado, setIva] = useState<string | null>(null);

    const iva = ivaEditado ?? String(config.datos?.iva ?? '');

    const guardarIva = async () => {
        const n = V.numero(iva);
        if (Number.isNaN(n) || n < 0 || n > 100) return mostrar('El IVA debe estar entre 0 y 100.', 'error');
        const c = config.datos!;
        try {
            await ConfigService.guardarConfiguracion({ pais: c.pais, moneda: c.moneda, preciosConIva: c.preciosConIva, iva: n });
            mostrar('Configuración guardada');
            setIva(null);
            void config.recargar();
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const zonaDesde = (v: Record<string, string>, id = 0): ZonaEnvio => ({ id, comuna: v.comuna.trim(), tarifa: V.numero(v.tarifa), activa: v.activa === '1' });

    return (
        <section aria-labelledby="conf-titulo">
            <div className="section-title"><h1 id="conf-titulo">Configuración</h1><span className="tag">Solo administrador</span></div>
            <ErrorNotice mensaje={config.error} onReintentar={config.recargar} />
            {config.cargando ? <Loader /> : config.datos && (
                <div className="card inline-form">
                    <div className="field"><span>País y moneda</span><strong>{config.datos.pais} · {config.datos.moneda}</strong></div>
                    <div className="field">
                        <label htmlFor="cfg-iva">IVA (%)</label>
                        <input id="cfg-iva" className="input" type="number" min={0} max={100} value={iva} onChange={(e) => setIva(e.target.value)} />
                    </div>
                    <button type="button" className="btn" onClick={() => void guardarIva()}>Guardar IVA</button>
                </div>
            )}

            <CrudTable<ZonaEnvio>
                id="zonas"
                titulo="Zonas de envío"
                descripcion="Comunas con despacho y su tarifa."
                nombre={{ singular: 'zona', articulo: 'la' }}
                datos={zonas.datos}
                cargando={zonas.cargando}
                error={zonas.error}
                recargar={zonas.recargar}
                clave={(z) => z.id}
                etiqueta={(z) => `la zona ${z.comuna}`}
                textoBusqueda={(z) => z.comuna}
                columnas={[
                    { etiqueta: 'Comuna', celda: (z) => <strong>{z.comuna}</strong> },
                    { etiqueta: 'Tarifa', celda: (z) => FormatService.dinero(z.tarifa) },
                    { etiqueta: 'Estado', celda: (z) => (z.activa ? <span className="tag">Activa</span> : <span className="tag danger">Inactiva</span>) },
                ]}
                campos={CAMPOS_ZONA}
                nuevo={{ comuna: '', tarifa: '', activa: '1' }}
                aFormulario={(z) => ({ comuna: z.comuna, tarifa: String(z.tarifa), activa: z.activa ? '1' : '' })}
                crear={(v) => ConfigService.crearZona(v.comuna.trim(), V.numero(v.tarifa))}
                actualizar={(z, v) => ConfigService.actualizarZona(zonaDesde(v, z.id))}
                eliminar={(z) => ConfigService.eliminarZona(z.id)}
                avisoEliminar={() => 'La comuna dejará de aparecer en el registro y el checkout. Si solo quieres pausarla, edítala y desmarca «Zona activa».'}
            />

            <CrudTable<ReglaNegocio>
                id="reglas"
                titulo="Reglas de negocio"
                descripcion="Valores que usa el sistema: minutos de reserva, temperatura máxima, kilos por formato…"
                nombre={{ singular: 'regla', articulo: 'la' }}
                datos={reglas.datos}
                cargando={reglas.cargando}
                error={reglas.error}
                recargar={reglas.recargar}
                clave={(r) => r.codigo}
                etiqueta={(r) => `la regla ${r.codigo}`}
                textoBusqueda={(r) => `${r.codigo} ${r.descripcion}`}
                columnas={[
                    { etiqueta: 'Código', celda: (r) => <strong>{r.codigo}</strong> },
                    { etiqueta: 'Descripción', celda: (r) => <>{r.descripcion}{r.vigenteDesde && <><br /><small className="muted">Vigente desde {FormatService.fecha(r.vigenteDesde)}</small></>}</> },
                    { etiqueta: 'Valor', celda: (r) => <strong>{String(r.valor).replace('.', ',')} {r.unidad}</strong> },
                ]}
                campos={CAMPOS_REGLA}
                nuevo={{ codigo: '', valor: '', unidad: '', descripcion: '' }}
                aFormulario={(r) => ({ codigo: r.codigo, valor: String(r.valor), unidad: r.unidad ?? '', descripcion: r.descripcion })}
                crear={(v) => ConfigService.crearRegla({ codigo: v.codigo.trim().toUpperCase(), descripcion: v.descripcion.trim(), valor: V.numero(v.valor), unidad: v.unidad.trim() || undefined })}
                actualizar={(r, v) => ConfigService.editarRegla(r.codigo, V.numero(v.valor), v.descripcion.trim(), v.unidad.trim() || undefined)}
                eliminar={(r) => ConfigService.eliminarRegla(r.codigo)}
                avisoEliminar={() => 'Si el sistema usa esta regla, volverá a su valor por defecto. Esta acción no se puede deshacer.'}
            />

            <CrudTable<EmpresaLogistica>
                id="empresas"
                titulo="Empresas de logística"
                descripcion="Transportistas externos con los que se trabaja."
                nombre={{ singular: 'empresa', articulo: 'la' }}
                datos={empresas.datos}
                cargando={empresas.cargando}
                error={empresas.error}
                recargar={empresas.recargar}
                clave={(e) => e.id}
                etiqueta={(e) => e.nombre}
                textoBusqueda={(e) => `${e.nombre} ${e.tipo}`}
                columnas={[
                    { etiqueta: 'Empresa', celda: (e) => <strong>{e.nombre}</strong> },
                    { etiqueta: 'Servicio', celda: (e) => e.tipo },
                    { etiqueta: 'Estado', celda: (e) => (e.activa ? <span className="tag">Activa</span> : <span className="tag danger">Inactiva</span>) },
                ]}
                campos={CAMPOS_EMPRESA}
                nuevo={{ nombre: '', tipo: '', activa: '1' }}
                aFormulario={(e) => ({ nombre: e.nombre, tipo: e.tipo, activa: e.activa ? '1' : '' })}
                crear={(v) => ConfigService.crearEmpresa({ nombre: v.nombre.trim(), tipo: v.tipo.trim(), activa: v.activa === '1' })}
                actualizar={(e, v) => ConfigService.actualizarEmpresa(e.id, { nombre: v.nombre.trim(), tipo: v.tipo.trim(), activa: v.activa === '1' })}
                eliminar={(e) => ConfigService.eliminarEmpresa(e.id)}
            />
        </section>
    );
};

export default ConfigSection;
