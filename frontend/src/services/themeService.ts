// services/themeService.ts
// Modo claro / oscuro: se aplica con <html data-theme="dark">, recuerda la elección en
// localStorage y, si la persona elige «Sistema» (o nunca eligió), sigue al sistema operativo.

export type Tema = 'light' | 'dark';
export type PreferenciaTema = Tema | 'system';

const CLAVE = 'bocadoTheme';

class ThemeService {
    static guardado(): Tema | null {
        try {
            const v = localStorage.getItem(CLAVE);
            return v === 'dark' || v === 'light' ? v : null;
        } catch {
            return null;
        }
    }

    static delSistema(): Tema {
        return typeof window !== 'undefined' && window.matchMedia?.('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
    }

    /** El tema guardado o, si no hay, el del sistema operativo. */
    static inicial(): Tema {
        return this.guardado() ?? this.delSistema();
    }

    /** Lo que eligió la persona: claro, oscuro o «sistema» (sin elección guardada). */
    static preferencia(): PreferenciaTema {
        return this.guardado() ?? 'system';
    }

    static aplicar(tema: Tema): void {
        document.documentElement.setAttribute('data-theme', tema);
    }

    static guardar(tema: Tema): void {
        try {
            localStorage.setItem(CLAVE, tema);
        } catch {
            /* almacenamiento no disponible: solo dura esta visita */
        }
    }

    /** Olvida la elección para volver a seguir al sistema operativo. */
    static borrar(): void {
        try {
            localStorage.removeItem(CLAVE);
        } catch {
            /* almacenamiento no disponible */
        }
    }

    static opuesto(tema: Tema): Tema {
        return tema === 'dark' ? 'light' : 'dark';
    }
}

export default ThemeService;
