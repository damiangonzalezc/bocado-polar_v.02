// components/Navbar.tsx
// Navegación principal: marca, enlaces, contador del carrito y la barra de perfil
// (cuenta, accesos por rol, modo claro / oscuro y cerrar sesión).

import React from 'react';
import { Link, NavLink } from 'react-router-dom';
import ProfileMenu from './ProfileMenu';
import { useAuth } from '../hooks/useAuth';
import { useCart } from '../hooks/useCart';

const Navbar: React.FC = () => {
    const { usuario, esStaff, tieneRol } = useAuth();
    const { cantidadItems } = useCart();

    return (
        <header>
            <nav className="navbar" aria-label="Navegación principal">
                <Link className="brand" to="/">
                    <img src="/img/logo.svg" alt="" width={36} height={36} /> BOCADO_Polar
                </Link>
                <ul className="navlinks" id="menu">
                    <li><NavLink to="/" end>Inicio</NavLink></li>
                    <li><NavLink to="/catalogo">Catálogo</NavLink></li>
                    <li>
                        <NavLink to="/carrito">
                            Carrito <span className="badge" aria-label="productos en el carrito">{cantidadItems}</span>
                        </NavLink>
                    </li>
                    <li><NavLink to="/seguimiento">Seguimiento</NavLink></li>
                    {esStaff && <li><NavLink to="/admin">Panel admin</NavLink></li>}
                    {tieneRol('REPARTIDOR', 'ADMIN') && <li><NavLink to="/repartidor">Repartidor</NavLink></li>}
                    {!usuario && <li><Link className="btn small" to="/login">Iniciar sesión</Link></li>}
                    <li><ProfileMenu /></li>
                </ul>
            </nav>
        </header>
    );
};

export default Navbar;
