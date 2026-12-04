// pages/Login.tsx · Iniciar sesión
// Página propia, separada del registro. Las cuentas de prueba van en una tabla desplegable.

import React, { useState } from 'react';
import { Link, useNavigate, useSearchParams } from 'react-router-dom';
import FormField from '../components/FormField';
import FormSummary from '../components/FormSummary';
import { useAuth } from '../hooks/useAuth';
import { useForm } from '../hooks/useForm';
import { useToast } from '../hooks/useToast';
import ValidationService, { LIMITES } from '../services/validationService';
import { mensajeError } from '../services/apiClient';
import NavigationService from '../services/navigationService';

/** Cuentas de prueba (las crea ms-auth al iniciar). */
const CUENTAS_DEMO = [
    { rol: 'Cliente', email: 'cliente@bocado.cl', password: 'PolarCliente#26' },
    { rol: 'Administrador', email: 'admin@bocado.cl', password: 'PolarAdmin#26' },
    { rol: 'Ventas', email: 'ventas@bocado.cl', password: 'PolarVentas#26' },
    { rol: 'Bodega', email: 'bodega@bocado.cl', password: 'PolarBodega#26' },
    { rol: 'Soporte', email: 'soporte@bocado.cl', password: 'PolarSoporte#26' },
    { rol: 'Repartidor', email: 'reparto@bocado.cl', password: 'PolarReparto#26' },
    { rol: 'Repartidor 2', email: 'reparto2@bocado.cl', password: 'PolarReparto#26' },
];

const Login: React.FC = () => {
    const { usuario, login } = useAuth();
    const { mostrar } = useToast();
    const navigate = useNavigate();
    const [params] = useSearchParams();
    const volver = NavigationService.destinoSeguro(params.get('volver'));
    const [enviandoL, setEnviandoL] = useState(false);
    const V = ValidationService;

    const log = useForm(
        {
            email: { reglas: [V.requerido('El correo'), V.maximo(LIMITES.email), V.email()] },
            password: { reglas: [V.requerido('La contraseña'), V.maximo(LIMITES.passwordMax)] },
        },
        { email: '', password: '' },
        'login-',
    );

    const ingresar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!log.validarTodo()) return;
        setEnviandoL(true);
        try {
            const u = await login(log.valores.email, log.valores.password);
            mostrar(`Hola, ${u.nombre}`);
            navigate(u.rol === 'CLIENTE' ? volver ?? NavigationService.paginaPorRol(u.rol) : NavigationService.paginaPorRol(u.rol));
        } catch (err) {
            log.setResumen(mensajeError(err, 'Correo o contraseña incorrectos.'));
        } finally {
            setEnviandoL(false);
        }
    };

    return (
        <>
            <div className="section-title">
                <h1>Iniciar sesión</h1>
            </div>
            {usuario && (
                <p className="notice success" role="status">
                    Ya iniciaste sesión como <strong>{usuario.nombre} {usuario.apellido}</strong> ({usuario.rol}).{' '}
                    <Link className="link" to={NavigationService.paginaPorRol(usuario.rol)}>Continuar</Link>
                </p>
            )}
            <section className="card auth-card" aria-labelledby="login-titulo">
                <h2 id="login-titulo">Ingresa a tu cuenta</h2>
                <form className="form" aria-labelledby="login-titulo" noValidate onSubmit={ingresar}>
                    <FormSummary mensaje={log.resumen} />
                    <FormField id="login-email" label="Correo" error={log.errores.email}>
                        <input {...log.campo('email')} type="email" maxLength={LIMITES.email} autoComplete="username" />
                    </FormField>
                    <FormField id="login-password" label="Contraseña" error={log.errores.password}>
                        <input {...log.campo('password')} type="password" maxLength={LIMITES.passwordMax} autoComplete="current-password" />
                    </FormField>
                    <button className="btn" disabled={enviandoL}>{enviandoL ? 'Ingresando…' : 'Ingresar'}</button>
                    <button type="button" className="btn secondary" onClick={() => mostrar('El inicio con Google aún no está disponible.', 'error')}>
                        Continuar con Google
                    </button>
                </form>
                <p className="muted">¿No tienes cuenta? <Link className="link" to={volver ? `/registro?volver=${encodeURIComponent(volver)}` : '/registro'}>Crear cuenta</Link></p>
                <details className="demo-accounts">
                    <summary>Cuentas de prueba</summary>
                    <div className="table-wrap">
                        <table>
                            <caption className="visually-hidden">Cuentas de prueba para revisar cada rol</caption>
                            <thead>
                                <tr><th scope="col">Rol</th><th scope="col">Correo</th><th scope="col">Contraseña</th><th scope="col"><span className="visually-hidden">Acción</span></th></tr>
                            </thead>
                            <tbody>
                                {CUENTAS_DEMO.map((c) => (
                                    <tr key={c.email}>
                                        <td>{c.rol}</td>
                                        <td>{c.email}</td>
                                        <td><code>{c.password}</code></td>
                                        <td>
                                            <button
                                                type="button"
                                                className="btn ghost small"
                                                onClick={() => log.setValores({ email: c.email, password: c.password })}
                                                aria-label={`Usar la cuenta ${c.rol}`}
                                            >
                                                Usar
                                            </button>
                                        </td>
                                    </tr>
                                ))}
                            </tbody>
                        </table>
                    </div>
                </details>
            </section>
        </>
    );
};

export default Login;
