// components/ProfileMenu.tsx
// Barra de perfil: botón con avatar, nombre y rol que abre un menú con la cuenta,
// accesos según el rol, la apariencia (claro / oscuro / sistema) y «Cerrar sesión».

import React, { useEffect, useId, useRef, useState } from 'react';
import { Link, useLocation, useNavigate } from 'react-router-dom';
import { useAuth } from '../hooks/useAuth';
import { useTheme } from '../hooks/useTheme';
import type { PreferenciaTema } from '../services/themeService';
import type { Rol } from '../types';

const NOMBRE_ROL: Record<Rol, string> = {
    ADMIN: 'Administrador',
    VENDEDOR: 'Ventas',
    BODEGUERO: 'Bodega',
    SOPORTE: 'Soporte',
    REPARTIDOR: 'Repartidor',
    CLIENTE: 'Cliente',
};

const OPCIONES_TEMA: { valor: PreferenciaTema; texto: string }[] = [
    { valor: 'light', texto: 'Claro' },
    { valor: 'dark', texto: 'Oscuro' },
    { valor: 'system', texto: 'Sistema' },
];

/* Iconos simples (heredan el color del texto) */
const Icono: React.FC<{ d: string }> = ({ d }) => (
    <svg viewBox="0 0 24 24" aria-hidden="true" className="pm-icon">
        <path d={d} fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
);
const I = {
    pedidos: 'M4 7h16M4 12h16M4 17h10',
    panel: 'M4 4h7v7H4zM13 4h7v4h-7zM13 10h7v10h-7zM4 13h7v7H4z',
    camion: 'M3 6h11v9H3zM14 9h4l3 3v3h-7M7 18a1.5 1.5 0 1 0 0-.01M17 18a1.5 1.5 0 1 0 0-.01',
    tienda: 'M4 9l1.5-5h13L20 9M4 9v11h16V9M4 9h16M9 20v-6h6v6',
    entrar: 'M10 17l5-5-5-5M15 12H3M14 4h5a1 1 0 0 1 1 1v14a1 1 0 0 1-1 1h-5',
    crear: 'M12 5v14M5 12h14',
    salir: 'M14 17l5-5-5-5M19 12H8M10 4H5a1 1 0 0 0-1 1v14a1 1 0 0 0 1 1h5',
    chevron: 'M6 9l6 6 6-6',
    persona: 'M12 12a4 4 0 1 0 0-8 4 4 0 0 0 0 8zM4 21a8 8 0 0 1 16 0',
};

const iniciales = (nombre: string, apellido?: string) =>
    `${nombre.trim().charAt(0)}${(apellido ?? '').trim().charAt(0)}`.toUpperCase() || '?';

const ProfileMenu: React.FC = () => {
    const { usuario, esStaff, tieneRol, logout } = useAuth();
    const { preferencia, elegir } = useTheme();
    const { pathname } = useLocation();
    // Se guarda en qué página se abrió: al navegar a otra, el menú queda cerrado solo.
    const [abiertoEn, setAbiertoEn] = useState<string | null>(null);
    const abierto = abiertoEn === pathname;
    const setAbierto = (v: boolean) => setAbiertoEn(v ? pathname : null);
    const raiz = useRef<HTMLDivElement>(null);
    const boton = useRef<HTMLButtonElement>(null);
    const navigate = useNavigate();
    const menuId = useId();

    // Se cierra al hacer clic fuera o con Escape.
    useEffect(() => {
        if (!abierto) return;
        const fuera = (e: MouseEvent) => {
            if (raiz.current && !raiz.current.contains(e.target as Node)) setAbiertoEn(null);
        };
        const tecla = (e: KeyboardEvent) => {
            if (e.key === 'Escape') {
                setAbiertoEn(null);
                boton.current?.focus();
            }
        };
        document.addEventListener('mousedown', fuera);
        document.addEventListener('keydown', tecla);
        return () => {
            document.removeEventListener('mousedown', fuera);
            document.removeEventListener('keydown', tecla);
        };
    }, [abierto]);

    const salir = async () => {
        setAbierto(false);
        await logout();
        navigate('/');
    };

    const nombre = usuario ? `${usuario.nombre.split(' ')[0]}` : 'Invitado';
    const rol = usuario ? NOMBRE_ROL[usuario.rol] ?? usuario.rol : 'Sin sesión';

    return (
        <div className="profile-menu" ref={raiz}>
            <button
                ref={boton}
                type="button"
                className={`pm-trigger${abierto ? ' is-open' : ''}`}
                aria-haspopup="true"
                aria-expanded={abierto}
                aria-controls={menuId}
                onClick={() => setAbierto(!abierto)}
            >
                <span className={`pm-avatar${usuario ? '' : ' guest'}`} aria-hidden="true">
                    {usuario ? iniciales(usuario.nombre, usuario.apellido) : <Icono d={I.persona} />}
                </span>
                <span className="pm-who">
                    <span className="pm-name">{nombre}</span>
                    <span className="pm-role">{rol}</span>
                </span>
                <Icono d={I.chevron} />
            </button>

            {abierto && (
                <div className="pm-panel" id={menuId} role="dialog" aria-label="Menú de la cuenta">
                    <div className="pm-head">
                        {usuario ? (
                            <>
                                <strong>{usuario.nombre} {usuario.apellido}</strong>
                                <span className="muted">{usuario.email}</span>
                            </>
                        ) : (
                            <>
                                <strong>No has iniciado sesión</strong>
                                <span className="muted">Ingresa para comprar y seguir tus pedidos.</span>
                            </>
                        )}
                    </div>

                    <nav className="pm-list" aria-label="Accesos de la cuenta">
                        {!usuario && (
                            <>
                                <Link to="/login"><Icono d={I.entrar} />Iniciar sesión</Link>
                                <Link to="/registro"><Icono d={I.crear} />Crear cuenta</Link>
                            </>
                        )}
                        {usuario && <Link to="/seguimiento"><Icono d={I.pedidos} />{usuario.rol === 'CLIENTE' ? 'Mis pedidos' : 'Seguimiento'}</Link>}
                        {usuario && <Link to="/catalogo"><Icono d={I.tienda} />Catálogo</Link>}
                        {esStaff && <Link to="/admin"><Icono d={I.panel} />Panel admin</Link>}
                        {tieneRol('REPARTIDOR', 'ADMIN') && <Link to="/repartidor"><Icono d={I.camion} />Ruta del repartidor</Link>}
                    </nav>

                    <div className="pm-section">
                        <span className="pm-label" id={`${menuId}-tema`}>Apariencia</span>
                        <div className="pm-segment" role="radiogroup" aria-labelledby={`${menuId}-tema`}>
                            {OPCIONES_TEMA.map((o) => (
                                <button
                                    key={o.valor}
                                    type="button"
                                    role="radio"
                                    aria-checked={preferencia === o.valor}
                                    onClick={() => elegir(o.valor)}
                                >
                                    {o.texto}
                                </button>
                            ))}
                        </div>
                    </div>

                    {usuario && (
                        <button type="button" className="pm-logout" onClick={() => void salir()}>
                            <Icono d={I.salir} />Cerrar sesión
                        </button>
                    )}
                </div>
            )}
        </div>
    );
};

export default ProfileMenu;
