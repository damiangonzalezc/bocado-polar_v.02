// components/admin/FormDialog.tsx
// Ventana con un formulario armado desde una lista de campos. La usan todas las tablas CRUD del panel:
// valida con las mismas reglas de ValidationService (useForm) y muestra los errores que devuelve el backend.

import React, { useEffect, useRef, useState } from 'react';
import type { InputHTMLAttributes } from 'react';
import FormField from '../FormField';
import FormSummary from '../FormSummary';
import { useForm } from '../../hooks/useForm';
import type { Regla } from '../../services/validationService';
import { erroresDeCampo, mensajeError } from '../../services/apiClient';

export type TipoCampo = 'text' | 'number' | 'select' | 'date' | 'time' | 'textarea' | 'checkbox';

export interface CampoForm {
    nombre: string;
    etiqueta: string;
    tipo?: TipoCampo;
    reglas?: Regla[];
    opciones?: { valor: string; texto: string }[];
    ayuda?: string;
    /** Atributos extra del input (min, max, step, maxLength, placeholder…). */
    atributos?: InputHTMLAttributes<HTMLInputElement>;
    /** Formato al salir del campo (ej. mayúsculas). */
    formato?: (v: string) => string;
    /** Solo lectura al editar (ej. el código de una regla). */
    soloAlCrear?: boolean;
    /** Ocupa las dos columnas del formulario. */
    completo?: boolean;
}

interface FormDialogProps {
    titulo: string;
    campos: CampoForm[];
    iniciales: Record<string, string>;
    textoGuardar: string;
    editando?: boolean;
    onGuardar: (valores: Record<string, string>) => Promise<void>;
    onCerrar: () => void;
}

const FormDialog: React.FC<FormDialogProps> = ({ titulo, campos, iniciales, textoGuardar, editando = false, onGuardar, onCerrar }) => {
    const ref = useRef<HTMLDialogElement>(null);
    const [guardando, setGuardando] = useState(false);
    const config = Object.fromEntries(campos.map((c) => [c.nombre, { reglas: c.reglas ?? [], formato: c.formato }]));
    const form = useForm(config, iniciales, 'dlg-');

    useEffect(() => {
        const d = ref.current;
        if (d && !d.open) {
            // jsdom (pruebas) no implementa showModal: en ese caso basta con el atributo open
            if (typeof d.showModal === 'function') d.showModal();
            else d.setAttribute('open', '');
        }
    }, []);

    const enviar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!form.validarTodo()) return;
        setGuardando(true);
        try {
            await onGuardar(form.valores);
        } catch (err) {
            form.erroresServidor(erroresDeCampo(err), mensajeError(err, 'No se pudo guardar.'));
        } finally {
            setGuardando(false);
        }
    };

    return (
        <dialog
            ref={ref}
            className="modal crud-modal"
            aria-labelledby="dlg-titulo"
            onCancel={(e) => {
                e.preventDefault();
                onCerrar();
            }}
        >
            <form className="form" noValidate onSubmit={enviar}>
                <div className="crud-modal__head">
                    <h2 id="dlg-titulo">{titulo}</h2>
                    <button type="button" className="icon-btn" aria-label="Cerrar" onClick={onCerrar}>
                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" /></svg>
                    </button>
                </div>
                <FormSummary mensaje={form.resumen} />
                <div className="crud-modal__grid">
                    {campos.map((c) => {
                        const id = `dlg-${c.nombre}`;
                        const bloqueado = editando && c.soloAlCrear;
                        const clase = c.completo || c.tipo === 'textarea' || c.tipo === 'checkbox' ? 'span-all' : undefined;
                        if (c.tipo === 'checkbox') {
                            return (
                                <div key={c.nombre} className={clase}>
                                    <FormField id={id} label={c.etiqueta} error={form.errores[c.nombre]} checkbox>
                                        <input {...form.casilla(c.nombre)} />
                                    </FormField>
                                </div>
                            );
                        }
                        return (
                            <div key={c.nombre} className={clase}>
                                <FormField id={id} label={c.etiqueta} hint={c.ayuda} error={form.errores[c.nombre]}>
                                    {c.tipo === 'select' ? (
                                        <select {...form.campo(c.nombre, 'select')} disabled={bloqueado}>
                                            {(c.opciones ?? []).map((o) => <option key={o.valor} value={o.valor}>{o.texto}</option>)}
                                        </select>
                                    ) : c.tipo === 'textarea' ? (
                                        <textarea {...form.campo(c.nombre)} className={`${form.clase(c.nombre)} textarea`} readOnly={bloqueado} />
                                    ) : (
                                        <input {...form.campo(c.nombre)} type={c.tipo ?? 'text'} readOnly={bloqueado} {...c.atributos} />
                                    )}
                                </FormField>
                            </div>
                        );
                    })}
                </div>
                <div className="btn-row crud-modal__actions">
                    <button type="button" className="btn secondary" onClick={onCerrar}>Cancelar</button>
                    <button className="btn" disabled={guardando}>{guardando ? 'Guardando…' : textoGuardar}</button>
                </div>
            </form>
        </dialog>
    );
};

export default FormDialog;
