// hooks/useTheme.ts · Tema actual, preferencia (claro / oscuro / sistema) y acciones para cambiarlo.

import { useCallback, useEffect, useState } from 'react';
import ThemeService, { type PreferenciaTema, type Tema } from '../services/themeService';

const EVENTO = 'bocado:tema';

interface DetalleTema {
    tema: Tema;
    preferencia: PreferenciaTema;
}

export const useTheme = () => {
    const [tema, setTema] = useState<Tema>(() => ThemeService.inicial());
    const [preferencia, setPreferenciaState] = useState<PreferenciaTema>(() => ThemeService.preferencia());

    // Mantiene sincronizados todos los selectores de tema y sigue al sistema si la persona no eligió.
    useEffect(() => {
        ThemeService.aplicar(tema);
        const alCambiar = (e: Event) => {
            const d = (e as CustomEvent<DetalleTema>).detail;
            setTema(d.tema);
            setPreferenciaState(d.preferencia);
        };
        const media = window.matchMedia?.('(prefers-color-scheme: dark)');
        const alSistema = () => {
            if (!ThemeService.guardado()) setTema(ThemeService.delSistema());
        };
        window.addEventListener(EVENTO, alCambiar);
        media?.addEventListener?.('change', alSistema);
        return () => {
            window.removeEventListener(EVENTO, alCambiar);
            media?.removeEventListener?.('change', alSistema);
        };
    }, [tema]);

    /** Elige claro, oscuro o «sistema» y avisa a los demás selectores abiertos. */
    const elegir = useCallback((nueva: PreferenciaTema) => {
        let aplicado: Tema;
        if (nueva === 'system') {
            ThemeService.borrar();
            aplicado = ThemeService.delSistema();
        } else {
            ThemeService.guardar(nueva);
            aplicado = nueva;
        }
        ThemeService.aplicar(aplicado);
        window.dispatchEvent(new CustomEvent<DetalleTema>(EVENTO, { detail: { tema: aplicado, preferencia: nueva } }));
    }, []);

    const alternar = useCallback(() => elegir(ThemeService.opuesto(tema)), [elegir, tema]);

    return { tema, oscuro: tema === 'dark', preferencia, elegir, alternar };
};
