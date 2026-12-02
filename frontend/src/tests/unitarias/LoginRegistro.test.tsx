// tests/unitarias/LoginRegistro.test.tsx
// 10 pruebas unitarias del inicio de sesión (5) y del registro (5).
// Se simula la sesión y la API: solo se prueba lo que hace cada página.

import { screen, waitFor } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { beforeEach, describe, expect, it, vi } from 'vitest';
import ConfigService from '../../services/configService';
import { authFalso, renderConProveedores, usuarioDemo, ZONAS_DEMO } from '../utils/renderConProveedores';

vi.mock('../../services/configService', () => ({
    default: { zonas: vi.fn() },
}));

beforeEach(() => {
    vi.mocked(ConfigService.zonas).mockResolvedValue(ZONAS_DEMO);
});

describe('Login', () => {
    it('1. muestra los campos obligatorios al enviar el formulario vacío', async () => {
        const user = userEvent.setup();
        const { auth } = renderConProveedores({ ruta: '/login' });

        await user.click(screen.getByRole('button', { name: 'Ingresar' }));

        expect(screen.getByRole('alert')).toHaveTextContent('Revisa 2 campos marcados antes de continuar.');
        expect(screen.getByText('El correo es un dato obligatorio.')).toBeInTheDocument();
        expect(screen.getByText('La contraseña es un dato obligatorio.')).toBeInTheDocument();
        expect(auth.login).not.toHaveBeenCalled();
    });

    it('2. rechaza un correo que no termina en .com o .cl', async () => {
        const user = userEvent.setup();
        renderConProveedores({ ruta: '/login' });

        await user.type(screen.getByLabelText('Correo'), 'ana@correo.org');
        await user.tab();

        expect(screen.getByText('El correo debe terminar en .com o .cl.')).toBeInTheDocument();
        expect(screen.getByLabelText('Correo')).toHaveAttribute('aria-invalid', 'true');
    });

    it('3. inicia sesión como cliente y lo lleva al catálogo', async () => {
        const user = userEvent.setup();
        const { auth, mostrar } = renderConProveedores({ ruta: '/login' });

        await user.type(screen.getByLabelText('Correo'), 'cliente@bocado.cl');
        await user.type(screen.getByLabelText('Contraseña'), 'PolarCliente#26');
        await user.click(screen.getByRole('button', { name: 'Ingresar' }));

        expect(auth.login).toHaveBeenCalledWith('cliente@bocado.cl', 'PolarCliente#26');
        expect(await screen.findByText('Página catálogo')).toBeInTheDocument();
        expect(mostrar).toHaveBeenCalledWith('Hola, Ana');
    });

    it('4. lleva al administrador al panel /admin', async () => {
        const user = userEvent.setup();
        const auth = authFalso({ login: vi.fn().mockResolvedValue(usuarioDemo('ADMIN')) });
        renderConProveedores({ ruta: '/login', auth });

        await user.type(screen.getByLabelText('Correo'), 'admin@bocado.cl');
        await user.type(screen.getByLabelText('Contraseña'), 'PolarAdmin#26');
        await user.click(screen.getByRole('button', { name: 'Ingresar' }));

        expect(await screen.findByText('Página admin')).toBeInTheDocument();
    });

    it('5. muestra un aviso cuando el correo o la contraseña son incorrectos', async () => {
        const user = userEvent.setup();
        const auth = authFalso({ login: vi.fn().mockRejectedValue(new Error('401')) });
        renderConProveedores({ ruta: '/login', auth });

        await user.type(screen.getByLabelText('Correo'), 'cliente@bocado.cl');
        await user.type(screen.getByLabelText('Contraseña'), 'Equivocada1');
        await user.click(screen.getByRole('button', { name: 'Ingresar' }));

        expect(await screen.findByRole('alert')).toHaveTextContent('Correo o contraseña incorrectos.');
        expect(screen.getByRole('heading', { name: 'Iniciar sesión' })).toBeInTheDocument();
    });
});

describe('Registro', () => {
    it('6. muestra el +56 fijo y da formato al celular mientras se escribe', async () => {
        const user = userEvent.setup();
        renderConProveedores({ ruta: '/registro' });

        expect(screen.getByText('+56')).toBeInTheDocument();
        await user.type(screen.getByLabelText('Teléfono'), '912345678');

        expect(screen.getByLabelText('Teléfono')).toHaveValue('9 1234 5678');
    });

    it('7. no acepta un celular que no empieza con 9', async () => {
        const user = userEvent.setup();
        renderConProveedores({ ruta: '/registro' });

        await user.type(screen.getByLabelText('Teléfono'), '812345678');
        await user.tab();

        expect(screen.getByText('El celular debe empezar con 9.')).toBeInTheDocument();
    });

    it('8. avisa cuando las contraseñas no coinciden', async () => {
        const user = userEvent.setup();
        renderConProveedores({ ruta: '/registro' });

        await user.type(screen.getByLabelText('Contraseña'), 'Bocado2026');
        await user.type(screen.getByLabelText('Repite la contraseña'), 'Bocado2027');
        await user.tab();

        expect(screen.getByText('Las contraseñas no coinciden.')).toBeInTheDocument();
    });

    it('9. limita los caracteres de cada campo', async () => {
        const user = userEvent.setup();
        renderConProveedores({ ruta: '/registro' });

        expect(screen.getByLabelText('Nombre')).toHaveAttribute('maxLength', '30');
        expect(screen.getByLabelText('Apellido')).toHaveAttribute('maxLength', '30');
        expect(screen.getByLabelText('RUT')).toHaveAttribute('maxLength', '12');
        expect(screen.getByLabelText('Correo')).toHaveAttribute('maxLength', '120');
        expect(screen.getByLabelText('Contraseña')).toHaveAttribute('maxLength', '64');
        expect(screen.getByLabelText('Dirección de entrega')).toHaveAttribute('maxLength', '100');

        // Aunque se escriban 40 letras, el nombre queda en 30.
        await user.type(screen.getByLabelText('Nombre'), 'A'.repeat(40));
        expect(screen.getByLabelText('Nombre')).toHaveValue('A'.repeat(30));
    });

    it('10. crea la cuenta y envía el teléfono con +56 y el RUT sin puntos', async () => {
        const user = userEvent.setup();
        const { auth } = renderConProveedores({ ruta: '/registro' });
        await screen.findByRole('option', { name: 'Concepción' });

        await user.type(screen.getByLabelText('Nombre'), 'Ana');
        await user.type(screen.getByLabelText('Apellido'), 'Pérez');
        await user.type(screen.getByLabelText('RUT'), '12.345.678-5');
        await user.type(screen.getByLabelText('Correo'), 'Ana@Bocado.cl');
        await user.type(screen.getByLabelText('Teléfono'), '912345678');
        await user.type(screen.getByLabelText('Contraseña'), 'Bocado2026');
        await user.type(screen.getByLabelText('Repite la contraseña'), 'Bocado2026');
        await user.type(screen.getByLabelText('Dirección de entrega'), "O'Higgins 1234");
        await user.selectOptions(screen.getByLabelText('Comuna'), 'Concepción');
        await user.click(screen.getByRole('checkbox'));
        await user.click(screen.getByRole('button', { name: 'Registrarme' }));

        await waitFor(() => expect(auth.registro).toHaveBeenCalledTimes(1));
        expect(auth.registro).toHaveBeenCalledWith(
            {
                nombre: 'Ana',
                apellido: 'Pérez',
                email: 'ana@bocado.cl',
                password: 'Bocado2026',
                telefono: '+56 9 1234 5678',
                rut: '12345678-5',
            },
            { alias: 'Casa', calle: "O'Higgins 1234", comuna: 'Concepción' },
        );
        expect(await screen.findByText('Página catálogo')).toBeInTheDocument();
    });
});
