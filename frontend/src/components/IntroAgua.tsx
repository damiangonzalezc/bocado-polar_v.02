// components/IntroAgua.tsx
// Bienvenida al entrar al sitio: la pantalla se llena de agua, pasa un pez nadando y abajo
// aparece «Bienvenido». Se muestra una vez por sesión del navegador; un clic o Escape la salta.
// Con «reducir movimiento» activado en el sistema no se muestra.

import React, { useCallback, useEffect, useState } from 'react';
import '../styles/intro.css';

const CLAVE = 'bocadoIntroVista';
const DURACION_MS = 4700; // tiempo total antes de empezar a desvanecerse
const SALIDA_MS = 650;

const yaSeVio = (): boolean => {
    try {
        return sessionStorage.getItem(CLAVE) === '1';
    } catch {
        return false;
    }
};

const marcarVista = () => {
    try {
        sessionStorage.setItem(CLAVE, '1');
    } catch {
        /* sin almacenamiento: se verá en cada carga, no pasa nada */
    }
};

const reduceMovimiento = () =>
    typeof window !== 'undefined' && window.matchMedia?.('(prefers-reduced-motion: reduce)').matches;

/** Burbujas con posición, tamaño y retardo fijos (se ven aleatorias sin cambiar entre renders). */
const BURBUJAS = [
    { x: 8, s: 14, d: 0.5 }, { x: 17, s: 8, d: 1.2 }, { x: 26, s: 18, d: 0.8 }, { x: 38, s: 10, d: 1.6 },
    { x: 47, s: 7, d: 0.6 }, { x: 58, s: 16, d: 1.4 }, { x: 66, s: 9, d: 0.9 }, { x: 74, s: 12, d: 1.9 },
    { x: 83, s: 17, d: 1.1 }, { x: 92, s: 8, d: 1.5 },
];

const Pez: React.FC = () => (
    <svg className="intro__pez" viewBox="0 0 220 120" aria-hidden="true">
        <defs>
            <linearGradient id="intro-cuerpo" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0" stopColor="#ffb27d" />
                <stop offset="0.55" stopColor="#f4845f" />
                <stop offset="1" stopColor="#e2603d" />
            </linearGradient>
        </defs>
        <g className="intro__cola">
            <path d="M150 60 L212 22 Q200 60 212 98 Z" fill="#e2603d" />
        </g>
        <path d="M78 26 Q100 2 128 24 Z" fill="#e2603d" />
        <path d="M18 60 C48 14 118 12 158 60 C118 108 48 106 18 60 Z" fill="url(#intro-cuerpo)" />
        <path d="M70 30 C82 48 82 72 70 90 M98 28 C110 48 110 72 98 92 M124 34 C134 50 134 70 124 86" stroke="#fff" strokeWidth="5" fill="none" strokeLinecap="round" opacity=".45" />
        <path d="M84 70 Q98 88 112 74 Z" fill="#e2603d" opacity=".85" />
        <circle cx="44" cy="52" r="9" fill="#fff" />
        <circle cx="42" cy="52" r="4.5" fill="#173042" />
        <path d="M24 66 Q32 70 38 66" stroke="#173042" strokeWidth="2.5" fill="none" strokeLinecap="round" />
    </svg>
);

const Ola: React.FC<{ className: string }> = ({ className }) => (
    <svg className={className} viewBox="0 0 1440 120" preserveAspectRatio="none" aria-hidden="true">
        <path d="M0 60 C120 20 240 100 360 60 S600 20 720 60 S960 100 1080 60 S1320 20 1440 60 V120 H0 Z" />
    </svg>
);

const IntroAgua: React.FC = () => {
    const [visible, setVisible] = useState(() => !yaSeVio() && !reduceMovimiento());
    const [saliendo, setSaliendo] = useState(false);

    const cerrar = useCallback(() => {
        setSaliendo(true);
        marcarVista();
        window.setTimeout(() => setVisible(false), SALIDA_MS);
    }, []);

    useEffect(() => {
        if (!visible) return;
        const t = window.setTimeout(cerrar, DURACION_MS);
        const tecla = (e: KeyboardEvent) => {
            if (e.key === 'Escape' || e.key === 'Enter' || e.key === ' ') cerrar();
        };
        document.addEventListener('keydown', tecla);
        document.documentElement.classList.add('intro-activa');
        return () => {
            window.clearTimeout(t);
            document.removeEventListener('keydown', tecla);
            document.documentElement.classList.remove('intro-activa');
        };
    }, [visible, cerrar]);

    if (!visible) return null;

    return (
        <div className={`intro${saliendo ? ' intro--saliendo' : ''}`} onClick={cerrar} aria-hidden="true">
            <div className="intro__agua">
                <Ola className="intro__ola intro__ola--atras" />
                <Ola className="intro__ola intro__ola--frente" />
                <div className="intro__fondo">
                    {BURBUJAS.map((b, i) => (
                        <span
                            key={i}
                            className="intro__burbuja"
                            style={{ left: `${b.x}%`, width: b.s, height: b.s, animationDelay: `${b.d}s` }}
                        />
                    ))}
                    <div className="intro__nado">
                        <Pez />
                    </div>
                </div>
            </div>
            <div className="intro__texto">
                <p className="intro__hola">Bienvenido</p>
                <p className="intro__marca">a BOCADO_Polar · productos del mar, siempre en frío</p>
            </div>
            <span className="intro__saltar">Toca para continuar</span>
        </div>
    );
};

export default IntroAgua;
