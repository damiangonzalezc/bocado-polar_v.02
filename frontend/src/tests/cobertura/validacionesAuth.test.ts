// tests/cobertura/validacionesAuth.test.ts
// 10 pruebas de cobertura: recorren cada camino (if/else) de las validaciones que usan
// el registro y el inicio de sesión, para que el reporte de cobertura las marque completas.

import { describe, expect, it } from 'vitest';
import ValidationService, { LIMITES } from '../../services/validationService';
import NavigationService from '../../services/navigationService';

const V = ValidationService;
const sinValores = {};

describe('Cobertura de validaciones de registro e inicio de sesión', () => {
    it('1. requerido: vacío, solo espacios y con texto', () => {
        const regla = V.requerido('El nombre');
        expect(regla('', sinValores)).toBe('El nombre es un dato obligatorio.');
        expect(regla('   ', sinValores)).toBe('El nombre es un dato obligatorio.');
        expect(regla('Ana', sinValores)).toBe('');
        expect(V.requerido()('', sinValores)).toBe('Este campo es un dato obligatorio.');
    });

    it('2. texto (nombre y apellido): vacío, con números, muy corto, muy largo y válido', () => {
        const regla = V.texto(2, LIMITES.nombre);
        expect(regla('', sinValores)).toBe('');
        expect(regla('Ana3', sinValores)).toBe('Usa solo letras y espacios.');
        expect(regla('A', sinValores)).toBe('Debe tener entre 2 y 30 caracteres (tiene 1).');
        expect(regla('A'.repeat(31), sinValores)).toBe('Debe tener entre 2 y 30 caracteres (tiene 31).');
        expect(regla("María José O'Ryan", sinValores)).toBe('');
    });

    it('3. RUT: dígito verificador correcto, incorrecto, con K y largo inválido', () => {
        expect(V.validarRut('12.345.678-5')).toBe(true);
        expect(V.validarRut('12.345.678-0')).toBe(false);
        expect(V.validarRut('10.000.013-K')).toBe(true);
        expect(V.validarRut('1-9')).toBe(false);
        expect(V.validarRut('K2345678-5')).toBe(false);
        expect(V.rut()('', sinValores)).toBe('');
        expect(V.rut()('12.345.678-0', sinValores)).toContain('El RUT no es válido');
    });

    it('4. RUT: formato con puntos y formato para la API', () => {
        expect(V.formatearRut('123456785')).toBe('12.345.678-5');
        expect(V.formatearRut('1')).toBe('1');
        expect(V.rutParaApi('12.345.678-5')).toBe('12345678-5');
        expect(V.rutParaApi('1')).toBe('');
        expect(V.limpiarRut('10.000.013-k')).toBe('10000013K');
    });

    it('5. correo: formato, final .com/.cl, final repetido y válido', () => {
        expect(V.email()('', sinValores)).toBe('');
        expect(V.mensajeCorreo('sin-arroba')).toBe('Escribe un correo válido, por ejemplo nombre@dominio.cl.');
        expect(V.mensajeCorreo('.ana@bocado.cl')).toBe('Escribe un correo válido, por ejemplo nombre@dominio.cl.');
        expect(V.mensajeCorreo('ana@bocado')).toBe('Escribe un correo válido, por ejemplo nombre@dominio.cl.');
        expect(V.mensajeCorreo('ana@bocado.org')).toBe('El correo debe terminar en .com o .cl.');
        expect(V.mensajeCorreo('ana@bocado.com.cl')).toContain('Usa un solo .com o .cl');
        expect(V.mensajeCorreo('Ana@Bocado.CL')).toBe('');
    });

    it('6. celular: formato en vivo, pegado con +56 y formato para la API', () => {
        expect(V.formatearCelular('')).toBe('');
        expect(V.formatearCelular('9')).toBe('9');
        expect(V.formatearCelular('9123')).toBe('9 123');
        expect(V.formatearCelular('912345678')).toBe('9 1234 5678');
        expect(V.formatearCelular('+56 9 1234 5678')).toBe('9 1234 5678');
        expect(V.formatearCelular('9123456789999')).toBe('9 1234 5678');
        expect(V.telefonoParaApi('912345678')).toBe('+56 9 1234 5678');
        expect(V.telefonoParaApi('')).toBe('');
    });

    it('7. celular: vacío, no empieza con 9, incompleto y válido', () => {
        const regla = V.celular();
        expect(regla('', sinValores)).toBe('');
        expect(regla('8 1234 5678', sinValores)).toBe('El celular debe empezar con 9.');
        expect(regla('9 1234', sinValores)).toBe('El celular tiene 9 dígitos (tiene 5).');
        expect(regla('9 1234 5678', sinValores)).toBe('');
        // El número completo que llega al backend también es válido para ms-auth.
        expect(V.validarTelefono(V.telefonoParaApi('912345678'))).toBe(true);
    });

    it('8. contraseña: cada requisito, largo máximo y confirmación', () => {
        expect(V.analizarContrasena('abc')).toEqual({ len: false, may: false, min: true, num: false });
        expect(V.analizarContrasena('Bocado2026')).toEqual({ len: true, may: true, min: true, num: true });
        expect(V.password()('', sinValores)).toBe('');
        expect(V.password()('bocado2026', sinValores)).toContain('mínimo 8 caracteres');
        expect(V.password()('Bocado2026', sinValores)).toBe('');
        expect(V.maximo(LIMITES.passwordMax)('A'.repeat(65), sinValores)).toBe('Máximo 64 caracteres (tiene 65).');
        expect(V.maximo(LIMITES.passwordMax)('A'.repeat(64), sinValores)).toBe('');
        const coincide = V.coincide('password');
        expect(coincide('', { password: 'x' })).toBe('');
        expect(coincide('Bocado2026', { password: 'Bocado2026' })).toBe('');
        expect(coincide('Otra2026', { password: 'Bocado2026' })).toBe('Las contraseñas no coinciden.');
    });

    it('9. dirección: vacía, muy corta, sin letras, muy larga y válida', () => {
        const regla = V.direccion();
        const error = 'Escribe la calle (5 a 100 caracteres). El número es opcional.';
        expect(regla('', sinValores)).toBe('');
        expect(regla('Av 1', sinValores)).toBe(error);
        expect(regla('12345', sinValores)).toBe(error);
        expect(regla('Calle '.repeat(20), sinValores)).toBe(error);
        expect(regla('Camino a Lota', sinValores)).toBe('');
        expect(regla("O'Higgins 1234", sinValores)).toBe('');
    });

    it('10. navegación después del login y destino "volver" seguro', () => {
        expect(NavigationService.paginaPorRol('CLIENTE')).toBe('/catalogo');
        expect(NavigationService.paginaPorRol('REPARTIDOR')).toBe('/repartidor');
        expect(NavigationService.paginaPorRol('ADMIN')).toBe('/admin');
        expect(NavigationService.paginaPorRol('VENDEDOR')).toBe('/admin');
        expect(NavigationService.destinoSeguro('/seguimiento')).toBe('/seguimiento');
        expect(NavigationService.destinoSeguro('//sitio-malo.com')).toBeNull();
        expect(NavigationService.destinoSeguro('https://sitio-malo.com')).toBeNull();
        expect(NavigationService.destinoSeguro(null)).toBeNull();
    });
});
