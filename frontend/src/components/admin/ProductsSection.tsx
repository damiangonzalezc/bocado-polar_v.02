// components/admin/ProductsSection.tsx
// Catálogo (ms-catalogo): productos, categorías y atributos (calibre, marca, formato), cada uno con
// crear, editar y eliminar. Los productos además se activan / desactivan sin borrarlos.

import React, { useMemo } from 'react';
import CrudTable from './CrudTable';
import type { CampoForm } from './FormDialog';
import { useApi } from '../../hooks/useApi';
import { useToast } from '../../hooks/useToast';
import CatalogoService from '../../services/catalogoService';
import ValidationService from '../../services/validationService';
import FormatService from '../../services/formatService';
import { mensajeError } from '../../services/apiClient';
import type { Atributo, Categoria, Producto, ProductoData } from '../../types';

const V = ValidationService;
/** Prefijo de los campos de atributos en el formulario del producto (atr:Calibre, atr:Marca…). */
const ATR = 'atr:';

const CAMPOS_CATEGORIA: CampoForm[] = [
    { nombre: 'nombre', etiqueta: 'Nombre', reglas: [V.requerido('El nombre'), V.largo(3, 40)], atributos: { maxLength: 40 } },
    { nombre: 'descripcion', etiqueta: 'Descripción', tipo: 'textarea', reglas: [V.largo(0, 200)] },
];

const valoresValidos = (v: string) => {
    const lista = v.split(',').map((x) => x.trim()).filter(Boolean);
    if (!lista.length) return 'Escribe al menos un valor.';
    if (lista.some((x) => x.length > 40)) return 'Cada valor puede tener hasta 40 caracteres.';
    return new Set(lista.map((x) => x.toLowerCase())).size === lista.length ? '' : 'Hay valores repetidos.';
};
const CAMPOS_ATRIBUTO: CampoForm[] = [
    { nombre: 'nombre', etiqueta: 'Nombre', reglas: [V.requerido('El nombre'), V.largo(2, 30)], ayuda: 'Ej: Calibre, Marca, Formato.', atributos: { maxLength: 30 } },
    { nombre: 'valores', etiqueta: 'Valores', tipo: 'textarea', reglas: [V.requerido('Los valores'), valoresValidos], ayuda: 'Separados por coma. Ej: Pequeño, Mediano, Grande.' },
];
const listaValores = (v: string) => v.split(',').map((x) => x.trim()).filter(Boolean);

const ProductsSection: React.FC = () => {
    const { mostrar } = useToast();
    const productos = useApi(() => CatalogoService.listarProductos(true));
    const categorias = useApi(() => CatalogoService.listarCategorias());
    const atributos = useApi(() => CatalogoService.atributos());

    // El formulario del producto incluye un selector por cada atributo existente.
    const camposProducto = useMemo<CampoForm[]>(() => [
        { nombre: 'sku', etiqueta: 'SKU', reglas: [V.requerido('El SKU'), V.sku()], formato: (v) => v.trim().toUpperCase(), ayuda: 'Ej: SAL-001', atributos: { maxLength: 20 } },
        { nombre: 'nombre', etiqueta: 'Nombre', reglas: [V.requerido('El nombre'), V.largo(3, 60)], atributos: { maxLength: 60 } },
        {
            nombre: 'categoriaId', etiqueta: 'Categoría', tipo: 'select', reglas: [V.requerido('La categoría')],
            opciones: [{ valor: '', texto: 'Selecciona…' }, ...(categorias.datos ?? []).map((c) => ({ valor: String(c.id), texto: c.nombre }))],
        },
        { nombre: 'origen', etiqueta: 'Origen', reglas: [V.largo(0, 60)], atributos: { maxLength: 60 } },
        { nombre: 'precioKg', etiqueta: 'Precio por kg (CLP)', tipo: 'number', reglas: [V.requerido('El precio'), V.rango(1, 1000000, 'CLP')], atributos: { min: 1 } },
        { nombre: 'costoKg', etiqueta: 'Costo por kg (CLP)', tipo: 'number', reglas: [V.requerido('El costo'), V.rango(0, 1000000, 'CLP')], atributos: { min: 0 } },
        ...(atributos.datos ?? []).map<CampoForm>((a) => ({
            nombre: `${ATR}${a.nombre}`, etiqueta: a.nombre, tipo: 'select',
            opciones: [{ valor: '', texto: 'Sin definir' }, ...a.valores.map((x) => ({ valor: x, texto: x }))],
        })),
        { nombre: 'alergenos', etiqueta: 'Alérgenos', reglas: [V.largo(0, 100)], atributos: { maxLength: 100 } },
        { nombre: 'imagen', etiqueta: 'Imagen', reglas: [V.largo(0, 255)], ayuda: 'Ej: img/prod-salmon.jpg o una URL.' },
        { nombre: 'descripcion', etiqueta: 'Descripción', tipo: 'textarea', reglas: [V.largo(0, 500)] },
        { nombre: 'activo', etiqueta: 'Producto visible en la tienda', tipo: 'checkbox' },
    ], [categorias.datos, atributos.datos]);

    const aProducto = (v: Record<string, string>): ProductoData => ({
        sku: v.sku.trim().toUpperCase(),
        nombre: v.nombre.trim(),
        categoriaId: Number(v.categoriaId),
        precioKg: V.numero(v.precioKg),
        costoKg: V.numero(v.costoKg),
        origen: v.origen.trim() || undefined,
        alergenos: v.alergenos.trim() || undefined,
        imagen: v.imagen.trim() || undefined,
        descripcion: v.descripcion.trim() || undefined,
        activo: v.activo === '1',
        atributos: Object.fromEntries(
            Object.entries(v).filter(([k, val]) => k.startsWith(ATR) && val).map(([k, val]) => [k.slice(ATR.length), val]),
        ),
    });

    const recargarTodo = async () => {
        await Promise.all([productos.recargar(), categorias.recargar(), atributos.recargar()]);
    };

    const alternarActivo = async (p: Producto) => {
        try {
            await CatalogoService.cambiarActivo(p.id, !p.activo);
            mostrar(p.activo ? `${p.nombre} quedó oculto en la tienda` : `${p.nombre} vuelve a la tienda`);
            void productos.recargar();
        } catch (e) {
            mostrar(mensajeError(e), 'error');
        }
    };

    const enUso = (c: Categoria) => (productos.datos ?? []).filter((p) => p.categoria.id === c.id).length;

    return (
        <section aria-labelledby="cat-titulo">
            <div className="section-title"><h1 id="cat-titulo">Catálogo</h1></div>

            <CrudTable<Producto>
                id="productos"
                titulo="Productos"
                nombre={{ singular: 'producto', articulo: 'el' }}
                datos={productos.datos}
                cargando={productos.cargando}
                error={productos.error}
                recargar={recargarTodo}
                clave={(p) => p.id}
                etiqueta={(p) => p.nombre}
                textoBusqueda={(p) => `${p.sku} ${p.nombre} ${p.categoria.nombre}`}
                columnas={[
                    {
                        etiqueta: 'Producto',
                        celda: (p) => (
                            <div className="crud__producto">
                                <img src={FormatService.imagenProducto(p)} alt="" width={56} height={35} />
                                <div><strong>{p.nombre}</strong><br /><small className="muted">{p.sku}</small></div>
                            </div>
                        ),
                    },
                    { etiqueta: 'Categoría', celda: (p) => p.categoria.nombre },
                    { etiqueta: 'Precio/kg', celda: (p) => FormatService.dinero(p.precioKg) },
                    { etiqueta: 'Margen', celda: (p) => `${String(p.margen).replace('.', ',')}%` },
                    {
                        etiqueta: 'En tienda',
                        celda: (p) => (
                            <button type="button" className={`switch${p.activo ? ' on' : ''}`} role="switch" aria-checked={p.activo}
                                aria-label={`${p.nombre} ${p.activo ? 'visible' : 'oculto'} en la tienda`} onClick={() => void alternarActivo(p)}>
                                <span />{p.activo ? 'Visible' : 'Oculto'}
                            </button>
                        ),
                    },
                ]}
                campos={camposProducto}
                nuevo={{
                    sku: '', nombre: '', categoriaId: '', precioKg: '', costoKg: '', origen: '', alergenos: '', imagen: '', descripcion: '', activo: '1',
                    ...Object.fromEntries((atributos.datos ?? []).map((a) => [`${ATR}${a.nombre}`, ''])),
                }}
                aFormulario={(p) => ({
                    sku: p.sku, nombre: p.nombre, categoriaId: String(p.categoria.id), precioKg: String(p.precioKg), costoKg: String(p.costoKg),
                    origen: p.origen ?? '', alergenos: p.alergenos ?? '', imagen: p.imagen ?? '', descripcion: p.descripcion ?? '', activo: p.activo ? '1' : '',
                    ...Object.fromEntries((atributos.datos ?? []).map((a) => [`${ATR}${a.nombre}`, p.atributos?.[a.nombre] ?? ''])),
                })}
                crear={(v) => CatalogoService.crearProducto(aProducto(v))}
                actualizar={(p, v) => CatalogoService.actualizarProducto(p.id, aProducto(v))}
                eliminar={(p) => CatalogoService.eliminarProducto(p.id)}
                avisoEliminar={(p) => `Si ${p.nombre} todavía tiene stock en bodega, el sistema no dejará borrarlo: en ese caso ocúltalo con el interruptor «En tienda».`}
            />

            <div className="grid cols-2 crud-grid">
                <CrudTable<Categoria>
                    id="categorias"
                    titulo="Categorías"
                    nombre={{ singular: 'categoría', articulo: 'la' }}
                    datos={categorias.datos}
                    cargando={categorias.cargando}
                    error={categorias.error}
                    recargar={recargarTodo}
                    clave={(c) => c.id}
                    etiqueta={(c) => `la categoría ${c.nombre}`}
                    columnas={[
                        { etiqueta: 'Categoría', celda: (c) => <><strong>{c.nombre}</strong>{c.descripcion && <><br /><small className="muted">{c.descripcion}</small></>}</> },
                        { etiqueta: 'Productos', celda: (c) => enUso(c) },
                    ]}
                    campos={CAMPOS_CATEGORIA}
                    nuevo={{ nombre: '', descripcion: '' }}
                    aFormulario={(c) => ({ nombre: c.nombre, descripcion: c.descripcion ?? '' })}
                    crear={(v) => CatalogoService.crearCategoria(v.nombre.trim(), v.descripcion.trim())}
                    actualizar={(c, v) => CatalogoService.actualizarCategoria(c.id, v.nombre.trim(), v.descripcion.trim())}
                    eliminar={(c) => CatalogoService.eliminarCategoria(c.id)}
                    avisoEliminar={(c) => (enUso(c) > 0
                        ? `Tiene ${enUso(c)} producto(s): muévelos a otra categoría antes de eliminarla.`
                        : 'La categoría se borra para siempre.')}
                />

                <CrudTable<Atributo>
                    id="atributos"
                    titulo="Atributos"
                    nombre={{ singular: 'atributo', articulo: 'el' }}
                    datos={atributos.datos}
                    cargando={atributos.cargando}
                    error={atributos.error}
                    recargar={recargarTodo}
                    clave={(a) => a.id}
                    etiqueta={(a) => `el atributo ${a.nombre}`}
                    columnas={[
                        { etiqueta: 'Atributo', celda: (a) => <strong>{a.nombre}</strong> },
                        { etiqueta: 'Valores', celda: (a) => <div className="chips">{a.valores.map((x) => <span key={x} className="tag">{x}</span>)}</div> },
                    ]}
                    campos={CAMPOS_ATRIBUTO}
                    nuevo={{ nombre: '', valores: '' }}
                    aFormulario={(a) => ({ nombre: a.nombre, valores: a.valores.join(', ') })}
                    crear={(v) => CatalogoService.crearAtributo(v.nombre.trim(), listaValores(v.valores))}
                    actualizar={(a, v) => CatalogoService.actualizarAtributo(a.id, v.nombre.trim(), listaValores(v.valores))}
                    eliminar={(a) => CatalogoService.eliminarAtributo(a.id)}
                    avisoEliminar={() => 'Los productos que tenían este atributo lo conservan, pero ya no podrás elegirlo en el formulario.'}
                />
            </div>
        </section>
    );
};

export default ProductsSection;
