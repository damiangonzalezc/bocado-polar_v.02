// components/admin/ConfirmDialog.tsx · Confirmación antes de una acción que no se puede deshacer.

import React, { useEffect, useRef } from 'react';

interface ConfirmDialogProps {
    titulo: string;
    mensaje: string;
    textoConfirmar: string;
    ocupado?: boolean;
    peligro?: boolean;
    onConfirmar: () => void;
    onCancelar: () => void;
}

const ConfirmDialog: React.FC<ConfirmDialogProps> = ({ titulo, mensaje, textoConfirmar, ocupado = false, peligro = true, onConfirmar, onCancelar }) => {
    const ref = useRef<HTMLDialogElement>(null);
    useEffect(() => {
        const d = ref.current;
        if (d && !d.open) {
            if (typeof d.showModal === 'function') d.showModal();
            else d.setAttribute('open', '');
        }
    }, []);

    return (
        <dialog
            ref={ref}
            className="modal confirm-modal"
            role="alertdialog"
            aria-labelledby="cfm-titulo"
            aria-describedby="cfm-texto"
            onCancel={(e) => {
                e.preventDefault();
                onCancelar();
            }}
        >
            <h2 id="cfm-titulo">{titulo}</h2>
            <p id="cfm-texto" className="muted">{mensaje}</p>
            <div className="btn-row crud-modal__actions">
                <button type="button" className="btn secondary" onClick={onCancelar} autoFocus>Cancelar</button>
                <button type="button" className={`btn${peligro ? ' danger' : ''}`} disabled={ocupado} onClick={onConfirmar}>
                    {ocupado ? 'Procesando…' : textoConfirmar}
                </button>
            </div>
        </dialog>
    );
};

export default ConfirmDialog;
