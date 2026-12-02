// tests/utils/renderConProveedores.tsx
// Renderiza Login o Registro con lo que necesitan para funcionar en una prueba:
// router en memoria, sesión (AuthContext) y avisos (ToastContext) simulados con vi.fn().
// Así las pruebas no llaman al backend real.

import type { ReactElement } from 'react';
import { render } from '@testing-library/react';
import { MemoryRouter, Route, Routes } from 'react-router-dom';
import { vi } from 'vitest';
import { AuthContext, ToastContext } from '../../context/contexts';
import type { AuthContextType, ToastContextType } from '../../context/contexts';
import type { Rol, Usuario } from '../../types';
import Login from '../../pages/Login';
import Register from '../../pages/Register';

/** Usuario de ejemplo para simular respuestas de login/registro. */
export function usuarioDemo(rol: Rol = 'CLIENTE', extra: Partial<Usuario> = {}): Usuario {
    return {
        id: 1,
        nombre: 'Ana',
        apellido: 'Pérez',
        email: 'ana@bocado.cl',
        rol,
        estado: 'ACTIVO',
        protegido: false,
        ...extra,
    } as Usuario;
}

/** Contexto de sesión falso: cada función es un mock que se puede revisar en la prueba. */
export function authFalso(parcial: Partial<AuthContextType> = {}): AuthContextType {
    return {
        usuario: null,
        cliente: null,
        permisos: [],
        cargando: false,
        estaAutenticado: false,
        esStaff: false,
        tieneRol: () => false,
        puedeVer: () => false,
        login: vi.fn().mockResolvedValue(usuarioDemo()),
        registro: vi.fn().mockResolvedValue(usuarioDemo()),
        logout: vi.fn().mockResolvedValue(undefined),
        recargarCliente: vi.fn().mockResolvedValue(undefined),
        ...parcial,
    };
}

interface Opciones {
    ruta?: string;
    auth?: AuthContextType;
    mostrar?: ToastContextType['mostrar'];
}

/** Monta las rutas /login y /registro más páginas destino simples para comprobar la navegación. */
export function renderConProveedores({ ruta = '/login', auth = authFalso(), mostrar = vi.fn<ToastContextType['mostrar']>() }: Opciones = {}) {
    const destino = (texto: string): ReactElement => <h1>{texto}</h1>;
    const resultado = render(
        <AuthContext.Provider value={auth}>
            <ToastContext.Provider value={{ mostrar }}>
                <MemoryRouter initialEntries={[ruta]}>
                    <Routes>
                        <Route path="/login" element={<Login />} />
                        <Route path="/registro" element={<Register />} />
                        <Route path="/catalogo" element={destino('Página catálogo')} />
                        <Route path="/admin" element={destino('Página admin')} />
                        <Route path="/repartidor" element={destino('Página repartidor')} />
                        <Route path="/seguimiento" element={destino('Página seguimiento')} />
                    </Routes>
                </MemoryRouter>
            </ToastContext.Provider>
        </AuthContext.Provider>,
    );
    return { ...resultado, auth, mostrar };
}

/** Zonas de despacho simuladas (reemplazan a ConfigService.zonas). */
export const ZONAS_DEMO = [
    { id: 1, comuna: 'Concepción', tarifa: 2990, activa: true },
    { id: 2, comuna: 'Talcahuano', tarifa: 3490, activa: true },
];
