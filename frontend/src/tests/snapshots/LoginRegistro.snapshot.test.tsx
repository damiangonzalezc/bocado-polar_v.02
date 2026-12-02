// tests/snapshots/LoginRegistro.snapshot.test.tsx
// 10 pruebas de snapshot: guardan cómo se ve el HTML del login y del registro en distintos estados.
// La primera vez se crea la carpeta __snapshots__; si después cambia el diseño, la prueba avisa.
// Si el cambio fue a propósito, se actualizan con: npx vitest run -u

import { render, screen } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { beforeEach, describe, expect, it, vi } from 'vitest';
import ConfigService from '../../services/configService';
import FormField from '../../components/FormField';
import { authFalso, renderConProveedores, usuarioDemo, ZONAS_DEMO } from '../utils/renderConProveedores';

vi.mock('../../services/configService', () => ({
    default: { zonas: vi.fn() },
}));

beforeEach(() => {
    vi.mocked(ConfigService.zonas).mockResolvedValue(ZONAS_DEMO);
});

/** Espera a que el registro cargue las comunas antes de sacar la foto. */
const esperarComunas = () => screen.findByRole('option', { name: 'Concepción' });

describe('Snapshots del inicio de sesión', () => {
    it('1. login vacío', () => {
        const { asFragment } = renderConProveedores({ ruta: '/login' });
        expect(asFragment()).toMatchSnapshot();
    });

    it('2. login con errores después de enviar vacío', async () => {
        const user = userEvent.setup();
        const { asFragment } = renderConProveedores({ ruta: '/login' });
        await user.click(screen.getByRole('button', { name: 'Ingresar' }));
        expect(asFragment()).toMatchSnapshot();
    });

    it('3. login con credenciales incorrectas', async () => {
        const user = userEvent.setup();
        const auth = authFalso({ login: vi.fn().mockRejectedValue(new Error('401')) });
        const { asFragment } = renderConProveedores({ ruta: '/login', auth });
        await user.type(screen.getByLabelText('Correo'), 'cliente@bocado.cl');
        await user.type(screen.getByLabelText('Contraseña'), 'Equivocada1');
        await user.click(screen.getByRole('button', { name: 'Ingresar' }));
        await screen.findByRole('alert');
        expect(asFragment()).toMatchSnapshot();
    });

    it('4. login con una sesión ya iniciada', () => {
        const auth = authFalso({ usuario: usuarioDemo('CLIENTE'), estaAutenticado: true });
        const { asFragment } = renderConProveedores({ ruta: '/login', auth });
        expect(asFragment()).toMatchSnapshot();
    });

    it('5. login que viene de otra página (?volver=)', () => {
        const { asFragment } = renderConProveedores({ ruta: '/login?volver=/seguimiento' });
        expect(asFragment()).toMatchSnapshot();
    });
});

describe('Snapshots del registro', () => {
    it('6. registro vacío con las comunas cargadas', async () => {
        const { asFragment } = renderConProveedores({ ruta: '/registro' });
        await esperarComunas();
        expect(asFragment()).toMatchSnapshot();
    });

    it('7. registro con errores después de enviar vacío', async () => {
        const user = userEvent.setup();
        const { asFragment } = renderConProveedores({ ruta: '/registro' });
        await esperarComunas();
        await user.click(screen.getByRole('button', { name: 'Registrarme' }));
        expect(asFragment()).toMatchSnapshot();
    });

    it('8. registro con teléfono formateado y contraseña que cumple los requisitos', async () => {
        const user = userEvent.setup();
        const { asFragment } = renderConProveedores({ ruta: '/registro' });
        await esperarComunas();
        await user.type(screen.getByLabelText('Teléfono'), '912345678');
        await user.type(screen.getByLabelText('Contraseña'), 'Bocado2026');
        expect(asFragment()).toMatchSnapshot();
    });

    it('9. registro con una sesión ya iniciada', async () => {
        const auth = authFalso({ usuario: usuarioDemo('ADMIN'), estaAutenticado: true });
        const { asFragment } = renderConProveedores({ ruta: '/registro', auth });
        await esperarComunas();
        expect(asFragment()).toMatchSnapshot();
    });

    it('10. campo del formulario con mensaje de error (FormField)', () => {
        const { asFragment } = render(
            <FormField id="telefono" label="Teléfono" hint="Escribe los 9 dígitos" error="El celular debe empezar con 9.">
                <input id="telefono" className="input is-invalid" aria-invalid="true" />
            </FormField>,
        );
        expect(asFragment()).toMatchSnapshot();
    });
});
