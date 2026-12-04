// components/admin/UsersSection.tsx · Usuarios y roles (ms-auth, solo ADMIN): crear, editar datos, rol, estado y eliminar.
// Los repartidores se crean aquí con el rol REPARTIDOR; sus cambios se copian a ms-reparto.

import React, { useState } from 'react';
import Loader from '../Loader';
import ErrorNotice from '../ErrorNotice';
import FormField from '../FormField';
import FormSummary from '../FormSummary';
import { useApi } from '../../hooks/useApi';
import { useForm } from '../../hooks/useForm';
import { useToast } from '../../hooks/useToast';
import AuthService from '../../services/authService';
import ValidationService from '../../services/validationService';
import FormatService from '../../services/formatService';
import { erroresDeCampo, mensajeError } from '../../services/apiClient';
import type { EstadoUsuario, Rol, Usuario } from '../../types';
import Paginador from '../Paginador';
import { usePaginacion } from '../../hooks/usePaginacion';
import FormDialog from './FormDialog';
import type { CampoForm } from './FormDialog';
import ConfirmDialog from './ConfirmDialog';

const ESTADOS: EstadoUsuario[] = ['ACTIVO', 'BLOQUEADO', 'SUSPENDIDO', 'ELIMINADO'];
const ROLES_ASIGNABLES: Rol[] = ['CLIENTE', 'REPARTIDOR', 'VENDEDOR', 'BODEGUERO', 'SOPORTE'];

const UsersSection: React.FC = () => {
    const { mostrar } = useToast();
    const [rol, setRol] = useState<Rol | ''>('');
    const [crear, setCrear] = useState(false);
    const [editando, setEditando] = useState<Usuario | null>(null);
    const [porEliminar, setPorEliminar] = useState<Usuario | null>(null);
    const usuarios = useApi(() => AuthService.listarUsuarios({ rol }), [rol]);
    const V = ValidationService;

    const form = useForm(
        {
            nombre: { reglas: [V.requerido('El nombre'), V.texto(2, 30)] },
            apellido: { reglas: [V.requerido('El apellido'), V.texto(2, 30)] },
            email: { reglas: [V.requerido('El correo'), V.email()] },
            telefono: { reglas: [V.telefono()] },
            rut: { reglas: [V.rut()], formato: V.formatearRut.bind(V) },
            rol: { reglas: [V.requerido('El rol')] },
            password: { reglas: [V.requerido('La contraseña'), V.password()] },
        },
        { nombre: '', apellido: '', email: '', telefono: '', rut: '', rol: 'VENDEDOR', password: '' },
        'usr-',
    );

    const actualizar = async (u: Usuario, fn: () => Promise<Usuario>, exito: string) => {
        try {
            const nuevo = await fn();
            usuarios.setDatos((usuarios.datos ?? []).map((x) => (x.id === u.id ? nuevo : x)));
            mostrar(exito);
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const camposEditar: CampoForm[] = [
        { nombre: 'nombre', etiqueta: 'Nombre', reglas: [V.requerido('El nombre'), V.texto(2, 30)], atributos: { maxLength: 30 } },
        { nombre: 'apellido', etiqueta: 'Apellido', reglas: [V.requerido('El apellido'), V.texto(2, 30)], atributos: { maxLength: 30 } },
        { nombre: 'telefono', etiqueta: 'Teléfono', reglas: [V.telefono()], ayuda: 'Formato: +56 9 1234 5678', atributos: { maxLength: 16 } },
        { nombre: 'rut', etiqueta: 'RUT', reglas: [V.rut()], formato: V.formatearRut.bind(V), atributos: { maxLength: 12 } },
    ];

    const guardarEdicion = async (v: Record<string, string>) => {
        if (!editando) return;
        const nuevo = await AuthService.actualizarUsuario(editando.id, {
            nombre: v.nombre.trim(), apellido: v.apellido.trim(), telefono: v.telefono.trim(), rut: v.rut ? V.rutParaApi(v.rut) : '',
        });
        usuarios.setDatos((usuarios.datos ?? []).map((x) => (x.id === nuevo.id ? nuevo : x)));
        mostrar(`Se guardaron los datos de ${nuevo.nombre} ${nuevo.apellido}`);
        setEditando(null);
    };

    const eliminar = async () => {
        if (!porEliminar) return;
        const u = porEliminar;
        setPorEliminar(null);
        try {
            await AuthService.eliminarUsuario(u.id);
            mostrar(`${u.nombre} ${u.apellido} quedó eliminado`);
            void usuarios.recargar();
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const guardar = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!form.validarTodo()) return;
        const v = form.valores;
        try {
            await AuthService.crearUsuario({
                nombre: v.nombre.trim(),
                apellido: v.apellido.trim(),
                email: v.email.trim().toLowerCase(),
                telefono: v.telefono.trim(),
                rut: v.rut ? V.rutParaApi(v.rut) : '',
                rol: v.rol as Rol,
                password: v.password,
            });
            mostrar('Usuario creado');
            setCrear(false);
            form.reiniciar();
            void usuarios.recargar();
        } catch (err) {
            form.erroresServidor(erroresDeCampo(err), mensajeError(err));
        }
    };

    const pag = usePaginacion(usuarios.datos);

    return (
        <section aria-labelledby="usuarios-titulo">
            <div className="section-title">
                <h1 id="usuarios-titulo">Usuarios y roles</h1>
                <button type="button" className="btn" onClick={() => setCrear(!crear)}>Nuevo usuario</button>
            </div>

            {crear && (
                <form className="card form" noValidate onSubmit={guardar} aria-label="Nuevo usuario">
                    <h2>Nuevo usuario</h2>
                    <FormSummary mensaje={form.resumen} />
                    <div className="two">
                        <FormField id="usr-nombre" label="Nombre" error={form.errores.nombre}><input {...form.campo('nombre')} /></FormField>
                        <FormField id="usr-apellido" label="Apellido" error={form.errores.apellido}><input {...form.campo('apellido')} /></FormField>
                        <FormField id="usr-email" label="Correo" hint="Termina en .cl o .com" error={form.errores.email}><input {...form.campo('email')} type="email" /></FormField>
                        <FormField id="usr-rol" label="Rol" error={form.errores.rol}>
                            <select {...form.campo('rol', 'select')}>
                                {ROLES_ASIGNABLES.map((r) => <option key={r} value={r}>{FormatService.etiqueta(r)}</option>)}
                            </select>
                        </FormField>
                        <FormField id="usr-telefono" label="Teléfono (opcional)" error={form.errores.telefono}><input {...form.campo('telefono')} type="tel" /></FormField>
                        <FormField id="usr-rut" label="RUT (opcional)" error={form.errores.rut}><input {...form.campo('rut')} maxLength={12} /></FormField>
                        <FormField id="usr-password" label="Contraseña inicial" hint="8+ caracteres, mayúscula, minúscula y número." error={form.errores.password}><input {...form.campo('password')} type="password" autoComplete="new-password" /></FormField>
                    </div>
                    <div className="btn-row">
                        <button className="btn">Crear usuario</button>
                        <button type="button" className="btn secondary" onClick={() => setCrear(false)}>Cancelar</button>
                    </div>
                </form>
            )}

            <div className="toolbar">
                <div className="field">
                    <label htmlFor="u-rol">Rol</label>
                    <select id="u-rol" className="select" value={rol} onChange={(e) => setRol(e.target.value as Rol | '')}>
                        <option value="">Todos</option>
                        {(['ADMIN', ...ROLES_ASIGNABLES] as Rol[]).map((r) => <option key={r} value={r}>{FormatService.etiqueta(r)}</option>)}
                    </select>
                </div>
            </div>
            <ErrorNotice mensaje={usuarios.error} onReintentar={usuarios.recargar} />
            {usuarios.cargando ? <Loader /> : (
                <div className="table-wrap">
                    <Paginador paginacion={pag} nombre="usuarios" />
                    <table>
                        <caption className="visually-hidden">Usuarios y roles</caption>
                        <thead><tr><th scope="col">Correo</th><th scope="col">Nombre</th><th scope="col">Rol</th><th scope="col">Estado</th><th scope="col"><span className="visually-hidden">Acciones</span></th></tr></thead>
                        <tbody>
                            {pag.filas.map((u) => (
                                <tr key={u.id}>
                                    <td>{u.email} {u.protegido && <span className="tag">Protegido</span>}</td>
                                    <td>{u.nombre} {u.apellido}</td>
                                    <td>
                                        {u.protegido || u.rol === 'ADMIN' ? FormatService.etiqueta(u.rol) : (
                                            <select className="select small" aria-label={`Rol de ${u.email}`} value={u.rol} onChange={(e) => actualizar(u, () => AuthService.cambiarRol(u.id, e.target.value as Rol), 'Rol actualizado')}>
                                                {ROLES_ASIGNABLES.map((r) => <option key={r} value={r}>{FormatService.etiqueta(r)}</option>)}
                                            </select>
                                        )}
                                    </td>
                                    <td>
                                        {u.protegido ? <span className="status ok">Activo</span> : (
                                            <select
                                                className={`select small${u.estado === 'ACTIVO' ? '' : ' is-invalid'}`}
                                                aria-label={`Estado de ${u.email}`}
                                                value={u.estado}
                                                onChange={(e) => actualizar(u, () => AuthService.cambiarEstado(u.id, e.target.value as EstadoUsuario), 'Estado actualizado')}
                                            >
                                                {ESTADOS.map((s) => <option key={s} value={s}>{FormatService.etiqueta(s)}</option>)}
                                            </select>
                                        )}
                                    </td>
                                    <td className="crud__acciones">
                                        {!u.protegido && (
                                            <>
                                                <button type="button" className="icon-btn" title="Editar" aria-label={`Editar a ${u.nombre} ${u.apellido}`} onClick={() => setEditando(u)}>
                                                    <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20h4l10.5-10.5a2.1 2.1 0 0 0-4-4L4 16v4zM13.5 6.5l4 4" /></svg>
                                                </button>
                                                {u.estado !== 'ELIMINADO' && (
                                                    <button type="button" className="icon-btn danger" title="Eliminar" aria-label={`Eliminar a ${u.nombre} ${u.apellido}`} onClick={() => setPorEliminar(u)}>
                                                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3" /></svg>
                                                    </button>
                                                )}
                                            </>
                                        )}
                                    </td>
                                </tr>
                            ))}
                        </tbody>
                    </table>
                </div>
            )}

            {editando && (
                <FormDialog
                    titulo={`Editar a ${editando.nombre} ${editando.apellido}`}
                    campos={camposEditar}
                    iniciales={{ nombre: editando.nombre, apellido: editando.apellido, telefono: editando.telefono ?? '', rut: editando.rut ? V.formatearRut(editando.rut) : '' }}
                    textoGuardar="Guardar cambios"
                    editando
                    onGuardar={guardarEdicion}
                    onCerrar={() => setEditando(null)}
                />
            )}
            {porEliminar && (
                <ConfirmDialog
                    titulo={`¿Eliminar a ${porEliminar.nombre} ${porEliminar.apellido}?`}
                    mensaje={`La cuenta ${porEliminar.email} queda en estado «Eliminado»: no podrá iniciar sesión y se cierran sus sesiones abiertas.${porEliminar.rol === 'REPARTIDOR' ? ' Como es repartidor, queda fuera de servicio para nuevas rutas.' : ''} Puedes reactivarla cambiando su estado.`}
                    textoConfirmar="Eliminar"
                    onConfirmar={() => void eliminar()}
                    onCancelar={() => setPorEliminar(null)}
                />
            )}
        </section>
    );
};

export default UsersSection;
