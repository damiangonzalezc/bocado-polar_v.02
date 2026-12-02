-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 12-11-2026 a las 18:06:12
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Base de datos: `bocado_auth`
--
CREATE DATABASE IF NOT EXISTS `bocado_auth` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_auth`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auditoria_accesos`
--

CREATE TABLE `auditoria_accesos` (
  `id` bigint(20) NOT NULL,
  `accion` varchar(60) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `exitoso` bit(1) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `usuario_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auditoria_accesos`
--

INSERT INTO `auditoria_accesos` (`id`, `accion`, `email`, `exitoso`, `fecha`, `ip`, `usuario_id`) VALUES
(1, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-07 22:17:47.000000', '127.0.0.1', 7),
(2, 'LOGOUT', 'cliente@bocado.cl', b'1', '2026-11-07 22:18:11.000000', '127.0.0.1', 7),
(3, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-07 22:18:25.000000', '127.0.0.1', 1),
(4, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-07 22:19:53.000000', '127.0.0.1', 1),
(5, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-07 22:20:06.000000', '127.0.0.1', 7),
(6, 'LOGOUT', 'cliente@bocado.cl', b'1', '2026-11-07 22:24:53.000000', '127.0.0.1', 7),
(7, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-07 22:25:05.000000', '127.0.0.1', 1),
(8, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-07 22:25:37.000000', '127.0.0.1', 1),
(9, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-07 22:26:01.000000', '127.0.0.1', 5),
(10, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-07 22:26:13.000000', '127.0.0.1', 5),
(11, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-07 22:26:30.000000', '127.0.0.1', 7),
(12, 'LOGOUT', 'cliente@bocado.cl', b'1', '2026-11-07 22:28:42.000000', '127.0.0.1', 7),
(13, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-07 22:28:54.000000', '127.0.0.1', 5),
(14, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-07 22:29:13.000000', '127.0.0.1', 5),
(15, 'LOGIN', 'ventas@bocado.cl', b'1', '2026-11-07 22:29:24.000000', '127.0.0.1', 2),
(16, 'LOGOUT', 'ventas@bocado.cl', b'1', '2026-11-07 22:31:36.000000', '127.0.0.1', 2),
(17, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-07 22:31:47.000000', '127.0.0.1', 5),
(18, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-07 22:31:54.000000', '127.0.0.1', 5),
(19, 'LOGIN', 'bodega@bocado.cl', b'1', '2026-11-07 22:32:13.000000', '127.0.0.1', 3),
(20, 'LOGOUT', 'bodega@bocado.cl', b'1', '2026-11-07 22:32:43.000000', '127.0.0.1', 3),
(21, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-07 22:54:59.000000', '127.0.0.1', 7),
(22, 'LOGOUT', 'cliente@bocado.cl', b'1', '2026-11-07 22:57:59.000000', '127.0.0.1', 7),
(23, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-07 22:58:17.000000', '127.0.0.1', 1),
(24, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-07 23:00:00.000000', '127.0.0.1', 1),
(25, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-07 23:00:16.000000', '127.0.0.1', 5),
(26, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-07 23:00:21.000000', '127.0.0.1', 5),
(27, 'LOGIN', 'reparto2@bocado.cl', b'1', '2026-11-07 23:00:33.000000', '127.0.0.1', 6),
(28, 'LOGOUT', 'reparto2@bocado.cl', b'1', '2026-11-07 23:00:55.000000', '127.0.0.1', 6),
(29, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-07 23:01:09.000000', '127.0.0.1', 1),
(30, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-07 23:01:45.000000', '127.0.0.1', 1),
(31, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-09 15:21:18.000000', '127.0.0.1', 7),
(32, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-09 16:08:20.000000', '127.0.0.1', 7),
(33, 'LOGOUT', 'cliente@bocado.cl', b'1', '2026-11-09 16:09:44.000000', '127.0.0.1', 7),
(34, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-09 16:10:10.000000', '127.0.0.1', 1),
(35, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-09 16:10:54.000000', '127.0.0.1', 1),
(36, 'LOGIN', 'reparto2@bocado.cl', b'1', '2026-11-09 16:11:22.000000', '127.0.0.1', 6),
(37, 'LOGOUT', 'reparto2@bocado.cl', b'1', '2026-11-09 16:11:32.000000', '127.0.0.1', 6),
(38, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-09 16:13:00.000000', '127.0.0.1', 5),
(39, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-09 16:13:21.000000', '127.0.0.1', 5),
(40, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-09 16:13:39.000000', '127.0.0.1', 1),
(41, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-09 16:14:04.000000', '127.0.0.1', 1),
(42, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-09 16:14:20.000000', '127.0.0.1', 5),
(43, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-09 16:15:00.000000', '127.0.0.1', 5),
(44, 'REGISTRO', 'damian@bocado.cl', b'1', '2026-11-09 16:16:20.000000', '127.0.0.1', 8),
(45, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-09 16:18:28.000000', '127.0.0.1', 1),
(46, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-09 16:19:04.000000', '127.0.0.1', 1),
(47, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-09 16:19:20.000000', '127.0.0.1', 5),
(48, 'LOGOUT', 'damian@bocado.cl', b'1', '2026-11-09 16:19:48.000000', '127.0.0.1', 8),
(49, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-09 16:20:04.000000', '127.0.0.1', 1),
(50, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-09 16:22:47.000000', '127.0.0.1', 1),
(51, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-09 16:23:08.000000', '127.0.0.1', 5),
(52, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-09 16:24:00.000000', '127.0.0.1', 5),
(53, 'LOGIN', 'reparto2@bocado.cl', b'1', '2026-11-09 16:24:22.000000', '127.0.0.1', 6),
(54, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-09 16:27:59.000000', '127.0.0.1', 5),
(55, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-09 16:28:20.000000', '127.0.0.1', 7),
(56, 'LOGOUT', 'cliente@bocado.cl', b'1', '2026-11-09 16:34:30.000000', '127.0.0.1', 7),
(57, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-09 16:34:46.000000', '127.0.0.1', 1),
(58, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-09 16:35:05.000000', '127.0.0.1', 1),
(59, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-09 16:35:23.000000', '127.0.0.1', 5),
(60, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-12 15:21:40.000000', '127.0.0.1', 1),
(61, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-12 15:25:19.000000', '127.0.0.1', 1),
(62, 'LOGIN', 'cliente@bocado.cl', b'1', '2026-11-12 15:33:33.000000', '127.0.0.1', 7),
(63, 'LOGOUT', 'cliente@bocado.cl', b'1', '2026-11-12 15:33:37.000000', '127.0.0.1', 7),
(64, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-12 15:41:03.000000', '127.0.0.1', 1),
(65, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-12 15:44:47.000000', '127.0.0.1', 1),
(66, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-12 15:45:01.000000', '127.0.0.1', 5),
(67, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-12 15:45:29.000000', '127.0.0.1', 5),
(68, 'LOGIN', 'reparto2@bocado.cl', b'1', '2026-11-12 15:45:44.000000', '127.0.0.1', 6),
(69, 'LOGOUT', 'reparto2@bocado.cl', b'1', '2026-11-12 15:45:50.000000', '127.0.0.1', 6),
(70, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-12 15:46:13.000000', '127.0.0.1', 5),
(71, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-12 15:47:19.000000', '127.0.0.1', 5),
(72, 'REGISTRO', 'damian@dami.cl', b'1', '2026-11-12 15:48:43.000000', '127.0.0.1', 9),
(73, 'LOGOUT', 'damian@dami.cl', b'1', '2026-11-12 15:51:04.000000', '127.0.0.1', 9),
(74, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-12 15:51:23.000000', '127.0.0.1', 1),
(75, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-12 15:51:43.000000', '127.0.0.1', 1),
(76, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-12 15:51:56.000000', '127.0.0.1', 5),
(77, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-12 15:52:28.000000', '127.0.0.1', 5),
(78, 'LOGIN', 'damian@dami.cl', b'1', '2026-11-12 15:53:08.000000', '127.0.0.1', 9),
(79, 'LOGOUT', 'damian@dami.cl', b'1', '2026-11-12 15:53:41.000000', '127.0.0.1', 9),
(80, 'LOGIN', 'admin@bocado.cl', b'1', '2026-11-12 15:53:55.000000', '127.0.0.1', 1),
(81, 'LOGOUT', 'admin@bocado.cl', b'1', '2026-11-12 16:28:16.000000', '127.0.0.1', 1),
(82, 'LOGIN', 'reparto@bocado.cl', b'1', '2026-11-12 16:28:31.000000', '127.0.0.1', 5),
(83, 'LOGOUT', 'reparto@bocado.cl', b'1', '2026-11-12 16:49:43.000000', '127.0.0.1', 5),
(84, 'REGISTRO', 'artoria@arto.cl', b'1', '2026-11-12 16:58:14.000000', '127.0.0.1', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos_rol`
--

CREATE TABLE `permisos_rol` (
  `id` bigint(20) NOT NULL,
  `concedido` bit(1) NOT NULL,
  `rol` enum('ADMIN','BODEGUERO','CLIENTE','REPARTIDOR','SOPORTE','VENDEDOR') NOT NULL,
  `seccion` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `permisos_rol`
--

INSERT INTO `permisos_rol` (`id`, `concedido`, `rol`, `seccion`) VALUES
(1, b'1', 'VENDEDOR', 'resumen'),
(2, b'1', 'VENDEDOR', 'pedidos'),
(3, b'1', 'VENDEDOR', 'clientes'),
(4, b'1', 'VENDEDOR', 'marketing'),
(5, b'1', 'BODEGUERO', 'resumen'),
(6, b'1', 'BODEGUERO', 'inventario'),
(7, b'1', 'BODEGUERO', 'categorias'),
(8, b'1', 'BODEGUERO', 'frio'),
(9, b'1', 'BODEGUERO', 'rutas'),
(10, b'1', 'SOPORTE', 'resumen'),
(11, b'1', 'SOPORTE', 'pedidos'),
(12, b'1', 'SOPORTE', 'clientes');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesiones`
--

CREATE TABLE `sesiones` (
  `id` bigint(20) NOT NULL,
  `creada` datetime(6) NOT NULL,
  `expira` datetime(6) NOT NULL,
  `jti` varchar(36) NOT NULL,
  `revocado` bit(1) NOT NULL,
  `usuario_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sesiones`
--

INSERT INTO `sesiones` (`id`, `creada`, `expira`, `jti`, `revocado`, `usuario_id`) VALUES
(1, '2026-11-07 22:17:47.000000', '2026-11-08 06:17:47.000000', 'fe3037ed-a8d8-4a65-a8fe-9023b392f9ea', b'1', 7),
(2, '2026-11-07 22:18:25.000000', '2026-11-08 06:18:25.000000', 'ca7a44d3-dec9-4c4e-a8cb-d38719fa5204', b'1', 1),
(3, '2026-11-07 22:20:06.000000', '2026-11-08 06:20:06.000000', 'c6d42d48-4e53-42f1-92cb-5a8bc113fb46', b'1', 7),
(4, '2026-11-07 22:25:05.000000', '2026-11-08 06:25:05.000000', 'c65423a1-795f-4b12-9101-ca19d4b23852', b'1', 1),
(5, '2026-11-07 22:26:01.000000', '2026-11-08 06:26:01.000000', '4addd20b-2112-4f6b-ab40-b5d9b81c7ddb', b'1', 5),
(6, '2026-11-07 22:26:30.000000', '2026-11-08 06:26:30.000000', '526abc44-6d8c-4559-b83c-989ca1ba250e', b'1', 7),
(7, '2026-11-07 22:28:54.000000', '2026-11-08 06:28:54.000000', 'eedf4b8b-91e9-460a-9174-fcebfe1a7d65', b'1', 5),
(8, '2026-11-07 22:29:24.000000', '2026-11-08 06:29:24.000000', '91d1d147-c09b-4321-9438-5013f8ebd37f', b'1', 2),
(9, '2026-11-07 22:31:47.000000', '2026-11-08 06:31:47.000000', '8b25b06b-6a10-4da1-a2d5-cad0cea2fa2f', b'1', 5),
(10, '2026-11-07 22:32:13.000000', '2026-11-08 06:32:13.000000', 'ccf3ccf2-b0cb-4864-ba72-458f470418e8', b'1', 3),
(11, '2026-11-07 22:54:59.000000', '2026-11-08 06:54:59.000000', 'acc07ba3-0a44-4e9f-b64b-5858071ed2d0', b'1', 7),
(12, '2026-11-07 22:58:17.000000', '2026-11-08 06:58:17.000000', 'df8dc0aa-2277-4426-946d-2f6897bbfcaf', b'1', 1),
(13, '2026-11-07 23:00:16.000000', '2026-11-08 07:00:16.000000', 'c7377750-3b75-42bd-a663-91e487f20d04', b'1', 5),
(14, '2026-11-07 23:00:33.000000', '2026-11-08 07:00:33.000000', 'cf381bd8-53fd-4290-8851-2b55060fe1d0', b'1', 6),
(15, '2026-11-07 23:01:09.000000', '2026-11-08 07:01:09.000000', 'a6515da9-a12d-496b-83b5-6a33b2673350', b'1', 1),
(16, '2026-11-09 15:21:19.000000', '2026-11-09 23:21:19.000000', 'deedc766-b479-4c6f-9bf0-85f4e110607d', b'0', 7),
(17, '2026-11-09 16:08:20.000000', '2026-11-10 00:08:20.000000', '1a311087-7aec-4656-b22c-c3d2317dc569', b'1', 7),
(18, '2026-11-09 16:10:10.000000', '2026-11-10 00:10:10.000000', '857f2c50-db42-45dc-b28f-4b440fc83bb4', b'1', 1),
(19, '2026-11-09 16:11:22.000000', '2026-11-10 00:11:22.000000', 'ccfa661d-07cd-4f8e-9aa1-6b872b0d5052', b'1', 6),
(20, '2026-11-09 16:13:00.000000', '2026-11-10 00:13:00.000000', 'cc9ec145-ee58-4640-b463-fc66bcaefcbd', b'1', 5),
(21, '2026-11-09 16:13:39.000000', '2026-11-10 00:13:39.000000', '18b7dd89-5998-449d-8f53-e8321e8b472c', b'1', 1),
(22, '2026-11-09 16:14:20.000000', '2026-11-10 00:14:20.000000', 'ee0f1952-60a2-45d7-9345-eec05d5d3f07', b'1', 5),
(23, '2026-11-09 16:16:20.000000', '2026-11-10 00:16:20.000000', '7ddb8a47-4b04-42de-b31b-3903cecd0b11', b'1', 8),
(24, '2026-11-09 16:18:28.000000', '2026-11-10 00:18:28.000000', 'd8e9abc8-628a-4527-90fa-f4612c65c023', b'1', 1),
(25, '2026-11-09 16:19:20.000000', '2026-11-10 00:19:20.000000', 'ff0dcc92-15eb-4b27-9bb6-2ffc0741ffaa', b'1', 5),
(26, '2026-11-09 16:20:04.000000', '2026-11-10 00:20:04.000000', '2d768360-0f59-487c-a372-b7fc298a8570', b'1', 1),
(27, '2026-11-09 16:23:08.000000', '2026-11-10 00:23:08.000000', 'cc669f64-c30b-4eb0-925e-c184aba9ed25', b'1', 5),
(28, '2026-11-09 16:24:22.000000', '2026-11-10 00:24:22.000000', '81c73738-a5d8-4106-9de1-529fc455b4cd', b'0', 6),
(29, '2026-11-09 16:28:20.000000', '2026-11-10 00:28:20.000000', '84ab06f8-de11-433a-ad17-06af58ec044b', b'1', 7),
(30, '2026-11-09 16:34:46.000000', '2026-11-10 00:34:46.000000', '073e23d6-845c-491c-a0a3-e6e600f57699', b'1', 1),
(31, '2026-11-09 16:35:23.000000', '2026-11-10 00:35:23.000000', '3a1d8fba-c5fc-48f9-9cb8-07b98af40dda', b'0', 5),
(32, '2026-11-12 15:21:40.000000', '2026-11-12 23:21:40.000000', 'b4ba0b85-5ed5-441a-9ce7-052454cab767', b'1', 1),
(33, '2026-11-12 15:33:33.000000', '2026-11-12 23:33:33.000000', '8c7d8706-ea00-4c2b-b09e-d6315095d9ae', b'1', 7),
(34, '2026-11-12 15:41:03.000000', '2026-11-12 23:41:03.000000', 'c28fbcd0-902b-45a1-8e18-ddf9458040d8', b'1', 1),
(35, '2026-11-12 15:45:01.000000', '2026-11-12 23:45:01.000000', '6c86b7dc-7afc-40fc-9d37-32585e175494', b'1', 5),
(36, '2026-11-12 15:45:44.000000', '2026-11-12 23:45:44.000000', '47d63b8b-1ad9-4b9b-846f-fe9d5b089227', b'1', 6),
(37, '2026-11-12 15:46:13.000000', '2026-11-12 23:46:13.000000', '35011184-46c2-43cf-a9bd-8b715351bb63', b'1', 5),
(38, '2026-11-12 15:48:43.000000', '2026-11-12 23:48:43.000000', '43e8275f-5c22-4260-a8a8-ae17373a3e01', b'1', 9),
(39, '2026-11-12 15:51:23.000000', '2026-11-12 23:51:23.000000', 'ebfdc84f-666f-4897-bcf9-855e53435168', b'1', 1),
(40, '2026-11-12 15:51:56.000000', '2026-11-12 23:51:56.000000', '0e0f9261-1c6e-47c1-a22d-ff9bf6b50400', b'1', 5),
(41, '2026-11-12 15:53:08.000000', '2026-11-12 23:53:08.000000', 'cd7b8e70-c438-48cd-9c34-6ccac114c8f5', b'1', 9),
(42, '2026-11-12 15:53:55.000000', '2026-11-12 23:53:55.000000', 'd37174c6-7cfa-4961-8fb5-52c23fccbbdc', b'1', 1),
(43, '2026-11-12 16:28:32.000000', '2026-11-13 00:28:32.000000', '25500380-bfcc-46fb-9636-630ac8daab79', b'1', 5),
(44, '2026-11-12 16:58:14.000000', '2026-11-13 00:58:14.000000', 'b3f3c45f-641c-46f3-a1c2-7bbf860aad72', b'0', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` bigint(20) NOT NULL,
  `apellido` varchar(40) NOT NULL,
  `creado_en` datetime(6) DEFAULT NULL,
  `email` varchar(120) NOT NULL,
  `estado` enum('ACTIVO','BLOQUEADO','ELIMINADO','SUSPENDIDO') NOT NULL,
  `nombre` varchar(40) NOT NULL,
  `password_hash` varchar(100) NOT NULL,
  `protegido` bit(1) NOT NULL,
  `rol` enum('ADMIN','BODEGUERO','CLIENTE','REPARTIDOR','SOPORTE','VENDEDOR') NOT NULL,
  `rut` varchar(12) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `apellido`, `creado_en`, `email`, `estado`, `nombre`, `password_hash`, `protegido`, `rol`, `rut`, `telefono`) VALUES
(1, 'BOCADO', '2026-10-19 14:57:33.000000', 'admin@bocado.cl', 'ACTIVO', 'Administrador', '$2a$10$hmwZPYihz9UA/gpSyRRGiOJV78a3ZtW/gHr37oLBlUuMQySGxovSG', b'1', 'ADMIN', NULL, '+56 9 1111 1111'),
(2, 'Ventas', '2026-10-19 14:57:33.000000', 'ventas@bocado.cl', 'ACTIVO', 'Equipo', '$2a$10$WgeH/enGe20z/TpBvQO2uOsFy9dnDQUVmTfiSqoHnH14xGwC0p.96', b'0', 'VENDEDOR', NULL, '+56 9 2222 2222'),
(3, 'Bodega', '2026-10-19 14:57:33.000000', 'bodega@bocado.cl', 'ACTIVO', 'Bruno', '$2a$10$oUZTHYrd8mbskOganbXKhOrg7NXO10iyWuFFT6j6ZPs7vafTg5j52', b'0', 'BODEGUERO', NULL, '+56 9 2323 2323'),
(4, 'Soporte', '2026-10-19 14:57:33.000000', 'soporte@bocado.cl', 'ACTIVO', 'Sofía', '$2a$10$3woriVWpvr9IwTKDk4MBa.26OCqZRbQnweZwMRFHgPSccdM3XSWRq', b'0', 'SOPORTE', NULL, '+56 9 2424 2424'),
(5, 'Demo', '2026-10-19 14:57:33.000000', 'reparto@bocado.cl', 'ACTIVO', 'Repartidor', '$2a$10$pmjwuT3pV03Ur7tXphDY7.6ctxUt0JJPoL3qlv0ZtwbwVl5RSwXnG', b'0', 'REPARTIDOR', '12345678-5', '+56 9 3333 3333'),
(6, 'Norte', '2026-10-19 14:57:33.000000', 'reparto2@bocado.cl', 'ACTIVO', 'Rodrigo', '$2a$10$t9cCeFFCuoTHkFMpI4ZNbeJtQ3ck8qwHBPt.1duK2qJVA4tkhDILm', b'0', 'REPARTIDOR', '13456789-9', '+56 9 3434 3434'),
(7, 'Demo', '2026-10-19 14:57:33.000000', 'cliente@bocado.cl', 'ACTIVO', 'Cliente', '$2a$10$Id1rWVtFvlXhkuQoIVgrr.OVxwvOGXOmEXUdf6t/vSbkIUywk4vSu', b'0', 'CLIENTE', '11111111-1', '+56 9 4444 4444'),
(8, 'Gonzalez', '2026-11-09 16:16:20.000000', 'damian@bocado.cl', 'ACTIVO', 'Damian', '$2a$10$fgolZ1OzMDW/O.5U6dh3cO6Vo.Ccj5WipVN28z4cZcr7qHKtigqRu', b'0', 'CLIENTE', '21630969-3', '+56 9 4444 4444'),
(9, 'Gonzalez', '2026-11-12 15:48:43.000000', 'damian@dami.cl', 'ACTIVO', 'Damian', '$2a$10$e2AnC5JaA4haiA0IqsaNTOOsO6eI9oU1bMz0AKIOgVVVDUsHZsEWK', b'0', 'CLIENTE', '21630969-3', '+56936463629'),
(10, 'Pendragon', '2026-11-12 16:58:14.000000', 'artoria@arto.cl', 'ACTIVO', 'Artoria', '$2a$10$9eAVCPvkqL68nJL1c8nQg.4nkK/nvv0NZE1lx3idIm4alB0MDUi.i', b'0', 'CLIENTE', '10649857-1', '928765893');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auditoria_accesos`
--
ALTER TABLE `auditoria_accesos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `permisos_rol`
--
ALTER TABLE `permisos_rol`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKcvvksv7fq8puvptwk0u1eqta2` (`rol`,`seccion`);

--
-- Indices de la tabla `sesiones`
--
ALTER TABLE `sesiones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKpiaae8fg2k9nskj10n4jn9hba` (`jti`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKkfsp0s1tflm1cwlj8idhqsad0` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auditoria_accesos`
--
ALTER TABLE `auditoria_accesos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT de la tabla `permisos_rol`
--
ALTER TABLE `permisos_rol`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `sesiones`
--
ALTER TABLE `sesiones`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
--
-- Base de datos: `bocado_catalogo`
--
CREATE DATABASE IF NOT EXISTS `bocado_catalogo` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_catalogo`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `atributos`
--

CREATE TABLE `atributos` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `atributos`
--

INSERT INTO `atributos` (`id`, `nombre`) VALUES
(1, 'Calibre'),
(3, 'Formato'),
(2, 'Marca');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `atributo_valores`
--

CREATE TABLE `atributo_valores` (
  `atributo_id` bigint(20) NOT NULL,
  `valor` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `atributo_valores`
--

INSERT INTO `atributo_valores` (`atributo_id`, `valor`) VALUES
(1, 'Pequeño'),
(1, 'Mediano'),
(1, 'Grande'),
(2, 'BOCADO Polar'),
(2, 'Pesca Sur'),
(3, 'Bolsa 1 kg'),
(3, 'Caja 5 kg'),
(3, 'Caja 12,5 kg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` bigint(20) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `nombre` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `descripcion`, `nombre`) VALUES
(1, 'Filetes y piezas de pescado congelado.', 'Pescados'),
(2, 'Crustáceos y moluscos.', 'Mariscos'),
(3, 'Mezclas y preparados congelados.', 'Congelados');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` bigint(20) NOT NULL,
  `activo` bit(1) NOT NULL,
  `alergenos` varchar(100) DEFAULT NULL,
  `costo_kg` decimal(10,0) NOT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `nombre` varchar(60) NOT NULL,
  `origen` varchar(60) DEFAULT NULL,
  `precio_kg` decimal(10,0) NOT NULL,
  `sku` varchar(12) NOT NULL,
  `valoracion_prom` double NOT NULL,
  `valoracion_votos` int(11) NOT NULL,
  `version` bigint(20) DEFAULT NULL,
  `categoria_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `activo`, `alergenos`, `costo_kg`, `descripcion`, `imagen`, `nombre`, `origen`, `precio_kg`, `sku`, `valoracion_prom`, `valoracion_votos`, `version`, `categoria_id`) VALUES
(1, b'1', 'Pescado', 8900, NULL, 'img/prod-salmon.jpg', 'Salmón Premium', 'Chiloé', 12990, 'SAL-001', 4.5, 38, 0, 1),
(2, b'1', 'Pescado', 5900, NULL, 'img/prod-reineta.jpg', 'Filete de Reineta', 'Talcahuano', 8990, 'REI-002', 4, 21, 0, 1),
(3, b'1', 'Crustáceos', 7400, NULL, 'img/prod-camaron.jpg', 'Camarón Pelado', 'Coquimbo', 10990, 'CAM-003', 4.5, 33, 0, 2),
(4, b'1', 'Moluscos', 10200, NULL, 'img/prod-pulpo.jpg', 'Pulpo Cocido', 'Lebu', 14990, 'PUL-004', 3.6153846153846154, 13, 1, 2),
(5, b'1', 'Pescado', 4300, NULL, 'img/prod-merluza.jpg', 'Merluza Austral', 'Aysén', 6990, 'MER-005', 4, 27, 0, 1),
(6, b'1', 'Crustáceos, moluscos', 8100, NULL, 'img/prod-mix.jpg', 'Mix Mariscos', 'Biobío', 11990, 'MIX-006', 3, 9, 0, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto_atributos`
--

CREATE TABLE `producto_atributos` (
  `producto_id` bigint(20) NOT NULL,
  `valor` varchar(40) DEFAULT NULL,
  `atributo` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto_atributos`
--

INSERT INTO `producto_atributos` (`producto_id`, `valor`, `atributo`) VALUES
(1, 'Grande', 'Calibre'),
(1, 'Caja 5 kg', 'Formato'),
(1, 'BOCADO Polar', 'Marca'),
(2, 'Mediano', 'Calibre'),
(2, 'Bolsa 1 kg', 'Formato'),
(2, 'Pesca Sur', 'Marca'),
(3, 'Mediano', 'Calibre'),
(3, 'Bolsa 1 kg', 'Formato'),
(3, 'BOCADO Polar', 'Marca'),
(4, 'Grande', 'Calibre'),
(4, 'Caja 5 kg', 'Formato'),
(4, 'Pesca Sur', 'Marca'),
(5, 'Mediano', 'Calibre'),
(5, 'Caja 12,5 kg', 'Formato'),
(5, 'Pesca Sur', 'Marca'),
(6, 'Pequeño', 'Calibre'),
(6, 'Bolsa 1 kg', 'Formato'),
(6, 'BOCADO Polar', 'Marca');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `valoraciones`
--

CREATE TABLE `valoraciones` (
  `id` bigint(20) NOT NULL,
  `cliente_id` bigint(20) NOT NULL,
  `estrellas` double NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `producto_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `valoraciones`
--

INSERT INTO `valoraciones` (`id`, `cliente_id`, `estrellas`, `fecha`, `producto_id`) VALUES
(1, 9, 5, '2026-11-12 15:49:13.000000', 4);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `atributos`
--
ALTER TABLE `atributos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKpw58ecrv2yy2hnti0snnvsc3l` (`nombre`);

--
-- Indices de la tabla `atributo_valores`
--
ALTER TABLE `atributo_valores`
  ADD KEY `FKpb50gskhko3iw1ygfq8sgw5wo` (`atributo_id`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKqcog8b7hps1hioi9onqwjdt6y` (`nombre`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK8bwvjlh8b1xi4cc4ar819q61y` (`sku`),
  ADD KEY `FK2fwq10nwymfv7fumctxt9vpgb` (`categoria_id`);

--
-- Indices de la tabla `producto_atributos`
--
ALTER TABLE `producto_atributos`
  ADD PRIMARY KEY (`producto_id`,`atributo`);

--
-- Indices de la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKevvf89w74qpcfbh7dm93kk7at` (`producto_id`,`cliente_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `atributos`
--
ALTER TABLE `atributos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `atributo_valores`
--
ALTER TABLE `atributo_valores`
  ADD CONSTRAINT `FKpb50gskhko3iw1ygfq8sgw5wo` FOREIGN KEY (`atributo_id`) REFERENCES `atributos` (`id`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `FK2fwq10nwymfv7fumctxt9vpgb` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);

--
-- Filtros para la tabla `producto_atributos`
--
ALTER TABLE `producto_atributos`
  ADD CONSTRAINT `FK546r6okax6dnf19davvh7rd6h` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);
--
-- Base de datos: `bocado_clientes`
--
CREATE DATABASE IF NOT EXISTS `bocado_clientes` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_clientes`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` bigint(20) NOT NULL,
  `apellido` varchar(40) DEFAULT NULL,
  `creado_en` datetime(6) DEFAULT NULL,
  `email` varchar(120) NOT NULL,
  `gasto_total` decimal(14,0) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `rut` varchar(12) DEFAULT NULL,
  `segmento` enum('FRECUENTE','NUEVO','VIP') NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `total_pedidos` int(11) NOT NULL,
  `usuario_id` bigint(20) DEFAULT NULL,
  `preferencia_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `apellido`, `creado_en`, `email`, `gasto_total`, `nombre`, `rut`, `segmento`, `telefono`, `total_pedidos`, `usuario_id`, `preferencia_id`) VALUES
(1, 'Demo', '2026-10-19 14:59:39.000000', 'cliente@bocado.cl', 398390, 'Cliente', '11111111-1', 'FRECUENTE', '+56 9 4444 4444', 7, 7, 1),
(2, 'Soto', '2026-10-19 14:59:39.000000', 'maria.soto@correo.cl', 152000, 'María', NULL, 'FRECUENTE', '+56 9 5555 1002', 4, NULL, 2),
(3, 'Araya', '2026-10-19 14:59:39.000000', 'pedro.araya@correo.cl', 64000, 'Pedro', NULL, 'NUEVO', NULL, 2, NULL, 3),
(4, 'Rojas', '2026-10-19 14:59:39.000000', 'camila.rojas@correo.cl', 38000, 'Camila', NULL, 'NUEVO', NULL, 1, NULL, 4),
(5, NULL, '2026-10-19 14:59:39.000000', 'ventas@marazul.cl', 820000, 'Restaurante Mar Azul (B2B)', NULL, 'VIP', NULL, 11, NULL, 5),
(6, NULL, '2026-10-19 14:59:39.000000', 'compras@elfaro.cl', 310000, 'Cevichería El Faro', NULL, 'FRECUENTE', NULL, 5, NULL, 6),
(7, NULL, '2026-10-22 16:28:32.000000', 'compras@elancla.cl', 0, 'Restaurante El Ancla', NULL, 'NUEVO', '+56 9 7777 8888', 0, NULL, 7),
(8, 'Gonzalez', '2026-11-09 16:16:20.000000', 'damian@bocado.cl', 0, 'Damian', '21630969-3', 'NUEVO', '+56 9 4444 4444', 0, 8, 8),
(9, 'Gonzalez', '2026-11-12 15:48:43.000000', 'damian@dami.cl', 0, 'Damian', '21630969-3', 'NUEVO', '+56936463629', 0, 9, 9),
(10, 'Pendragon', '2026-11-12 16:58:14.000000', 'artoria@arto.cl', 0, 'Artoria', '10649857-1', 'NUEVO', '928765893', 0, 10, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direcciones_entrega`
--

CREATE TABLE `direcciones_entrega` (
  `id` bigint(20) NOT NULL,
  `alias` varchar(30) NOT NULL,
  `calle` varchar(100) NOT NULL,
  `comuna` varchar(60) NOT NULL,
  `principal` bit(1) NOT NULL,
  `referencia` varchar(120) DEFAULT NULL,
  `cliente_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `direcciones_entrega`
--

INSERT INTO `direcciones_entrega` (`id`, `alias`, `calle`, `comuna`, `principal`, `referencia`, `cliente_id`) VALUES
(1, 'Casa', 'O\'Higgins 1234', 'Concepción', b'1', 'Tocar timbre 3B', 1),
(2, 'Trabajo', 'Ejército 88', 'Tomé', b'0', 'Dejar en conserjería', 1),
(3, 'Casa', 'Los Aromos 321', 'Chiguayante', b'1', NULL, 2),
(4, 'Principal', 'Av. Collao 1550', 'Concepción', b'1', NULL, 3),
(5, 'Principal', 'Sotomayor 45', 'Tomé', b'1', NULL, 4),
(6, 'Principal', 'Los Carrera 455', 'Chiguayante', b'1', NULL, 5),
(7, 'Principal', 'Costanera 12', 'Penco', b'1', NULL, 6),
(8, 'Casa', 'cocholgue', 'Tomé', b'1', NULL, 8),
(9, 'Casa', 'Cocholgüe', 'Tomé', b'1', NULL, 9),
(10, 'Casa', 'Camelot', 'Penco', b'1', NULL, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medios_pago`
--

CREATE TABLE `medios_pago` (
  `id` bigint(20) NOT NULL,
  `alias` varchar(30) NOT NULL,
  `marca` varchar(20) NOT NULL,
  `token_pasarela` varchar(120) NOT NULL,
  `ultimos4` varchar(4) NOT NULL,
  `vence` varchar(5) NOT NULL,
  `cliente_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medios_pago`
--

INSERT INTO `medios_pago` (`id`, `alias`, `marca`, `token_pasarela`, `ultimos4`, `vence`, `cliente_id`) VALUES
(1, 'Mi Visa', 'Visa', 'tok_demo_visa_1111', '1111', '08/29', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notas_cliente`
--

CREATE TABLE `notas_cliente` (
  `id` bigint(20) NOT NULL,
  `autor_id` bigint(20) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `texto` varchar(500) NOT NULL,
  `tipo` enum('CONSULTA','DEVOLUCION','INCIDENCIA','RECLAMO') NOT NULL,
  `cliente_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notas_cliente`
--

INSERT INTO `notas_cliente` (`id`, `autor_id`, `fecha`, `texto`, `tipo`, `cliente_id`) VALUES
(1, 4, '2026-10-13 14:59:39.000000', 'Reporta bolsa de camarones con escarcha. Se ofreció cambio.', 'RECLAMO', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `preferencias_cliente`
--

CREATE TABLE `preferencias_cliente` (
  `id` bigint(20) NOT NULL,
  `alergias` varchar(300) DEFAULT NULL,
  `notas` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `preferencias_cliente`
--

INSERT INTO `preferencias_cliente` (`id`, `alergias`, `notas`) VALUES
(1, NULL, 'Prefiero entregas en la mañana.'),
(2, NULL, NULL),
(3, NULL, NULL),
(4, NULL, NULL),
(5, NULL, NULL),
(6, NULL, NULL),
(7, NULL, NULL),
(8, NULL, NULL),
(9, NULL, NULL),
(10, NULL, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK1c96wv36rk2hwui7qhjks3mvg` (`email`),
  ADD UNIQUE KEY `UK96x1n5ut15ns1xhkm87y7qhnd` (`usuario_id`),
  ADD UNIQUE KEY `UKos8e7j3f6ajgmtxv5inb2ej5m` (`preferencia_id`);

--
-- Indices de la tabla `direcciones_entrega`
--
ALTER TABLE `direcciones_entrega`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKn0bgiapmo68563ifv6f2fix3h` (`cliente_id`);

--
-- Indices de la tabla `medios_pago`
--
ALTER TABLE `medios_pago`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKpe3aiqulqjl70e4r2f57imqk` (`cliente_id`);

--
-- Indices de la tabla `notas_cliente`
--
ALTER TABLE `notas_cliente`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKbnfo06nq7g8a9r7kpk0cyrimj` (`cliente_id`);

--
-- Indices de la tabla `preferencias_cliente`
--
ALTER TABLE `preferencias_cliente`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `direcciones_entrega`
--
ALTER TABLE `direcciones_entrega`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `medios_pago`
--
ALTER TABLE `medios_pago`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `notas_cliente`
--
ALTER TABLE `notas_cliente`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `preferencias_cliente`
--
ALTER TABLE `preferencias_cliente`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD CONSTRAINT `FKmy5jvfnjth8raxevkw009uqq8` FOREIGN KEY (`preferencia_id`) REFERENCES `preferencias_cliente` (`id`);

--
-- Filtros para la tabla `direcciones_entrega`
--
ALTER TABLE `direcciones_entrega`
  ADD CONSTRAINT `FKn0bgiapmo68563ifv6f2fix3h` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Filtros para la tabla `medios_pago`
--
ALTER TABLE `medios_pago`
  ADD CONSTRAINT `FKpe3aiqulqjl70e4r2f57imqk` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Filtros para la tabla `notas_cliente`
--
ALTER TABLE `notas_cliente`
  ADD CONSTRAINT `FKbnfo06nq7g8a9r7kpk0cyrimj` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);
--
-- Base de datos: `bocado_config`
--
CREATE DATABASE IF NOT EXISTS `bocado_config` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_config`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `configuracion_global`
--

CREATE TABLE `configuracion_global` (
  `id` bigint(20) NOT NULL,
  `iva` decimal(5,2) NOT NULL,
  `moneda` varchar(3) NOT NULL,
  `pais` varchar(60) NOT NULL,
  `precios_con_iva` bit(1) NOT NULL,
  `vigente_desde` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `configuracion_global`
--

INSERT INTO `configuracion_global` (`id`, `iva`, `moneda`, `pais`, `precios_con_iva`, `vigente_desde`) VALUES
(1, 19.00, 'CLP', 'Chile', b'1', '2026-10-17');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas_logistica`
--

CREATE TABLE `empresas_logistica` (
  `id` bigint(20) NOT NULL,
  `activa` bit(1) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `tipo` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresas_logistica`
--

INSERT INTO `empresas_logistica` (`id`, `activa`, `nombre`, `tipo`) VALUES
(1, b'1', 'Flota propia BOCADO', 'Camión refrigerado'),
(2, b'0', 'Starken Frío (convenio)', 'Courier con cadena de frío');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pasarelas_pago`
--

CREATE TABLE `pasarelas_pago` (
  `id` bigint(20) NOT NULL,
  `conectada` bit(1) NOT NULL,
  `nombre` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pasarelas_pago`
--

INSERT INTO `pasarelas_pago` (`id`, `conectada`, `nombre`) VALUES
(1, b'1', 'Webpay'),
(2, b'0', 'Mercado Pago'),
(3, b'0', 'Stripe'),
(4, b'0', 'PayPal'),
(5, b'1', 'Transferencia bancaria');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reglas_negocio`
--

CREATE TABLE `reglas_negocio` (
  `codigo` varchar(40) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `unidad` varchar(20) DEFAULT NULL,
  `valor` decimal(12,2) NOT NULL,
  `vigente_desde` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reglas_negocio`
--

INSERT INTO `reglas_negocio` (`codigo`, `descripcion`, `unidad`, `valor`, `vigente_desde`) VALUES
('AVISO_RUTA_MIN', 'Minutos restantes en que se avisa al repartidor', 'min', 15.00, '2026-10-17'),
('DIAS_MAX_ENTREGA', 'Días máximos hacia adelante para programar la entrega', 'días', 14.00, '2026-10-17'),
('FRECUENTE_PEDIDOS', 'Pedidos entregados para segmento Frecuente', 'pedidos', 3.00, '2026-10-17'),
('MAX_KG_FORMATO', 'RN-02: máximo de kg por producto/formato en el carrito', 'kg', 12.50, '2026-10-17'),
('MIN_SOSTENIDO_CRITICO', 'RN-01: minutos sobre el umbral para alerta crítica y bloqueo de lote', 'min', 30.00, '2026-10-17'),
('RESERVA_MIN', 'Minutos que dura la reserva de stock de un pedido sin pagar', 'min', 30.00, '2026-10-17'),
('RUTA_MAX_MIN', 'Minutos máximos de ruta antes de perder la cadena de frío', 'min', 90.00, '2026-10-17'),
('STOCK_CRITICO', 'Bajo estos kg disponibles el producto queda en stock crítico', 'kg', 35.00, '2026-10-17'),
('TEMP_MAX_ALERTA', 'RN-01: sobre esta temperatura se genera alerta de frío', '°C', -15.00, '2026-10-17'),
('VIP_MONTO', 'Gasto acumulado para segmento VIP', 'CLP', 500000.00, '2026-10-17');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `zonas_envio`
--

CREATE TABLE `zonas_envio` (
  `id` bigint(20) NOT NULL,
  `activa` bit(1) NOT NULL,
  `comuna` varchar(60) NOT NULL,
  `tarifa` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `zonas_envio`
--

INSERT INTO `zonas_envio` (`id`, `activa`, `comuna`, `tarifa`) VALUES
(1, b'1', 'Concepción', 2990),
(2, b'1', 'Chiguayante', 3490),
(3, b'1', 'Tomé', 4490),
(4, b'1', 'Penco', 4490);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `configuracion_global`
--
ALTER TABLE `configuracion_global`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empresas_logistica`
--
ALTER TABLE `empresas_logistica`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKflqmo45auwmdtb1w9763kqbs5` (`nombre`);

--
-- Indices de la tabla `pasarelas_pago`
--
ALTER TABLE `pasarelas_pago`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKot4dl2sbc1k0dfpr3olmp9i6e` (`nombre`);

--
-- Indices de la tabla `reglas_negocio`
--
ALTER TABLE `reglas_negocio`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `zonas_envio`
--
ALTER TABLE `zonas_envio`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKf654f3fbcwq3lowtgq8pwwunw` (`comuna`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `configuracion_global`
--
ALTER TABLE `configuracion_global`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `empresas_logistica`
--
ALTER TABLE `empresas_logistica`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `pasarelas_pago`
--
ALTER TABLE `pasarelas_pago`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `zonas_envio`
--
ALTER TABLE `zonas_envio`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- Base de datos: `bocado_frio`
--
CREATE DATABASE IF NOT EXISTS `bocado_frio` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_frio`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alertas_frio`
--

CREATE TABLE `alertas_frio` (
  `id` bigint(20) NOT NULL,
  `atendida` bit(1) NOT NULL,
  `atendida_por_id` bigint(20) DEFAULT NULL,
  `detalle` varchar(300) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `minutos_sobre_umbral` int(11) NOT NULL,
  `origen` enum('ENTREGA','LOTE','SALIDA_RUTA') NOT NULL,
  `referencia_id` bigint(20) NOT NULL,
  `registro_id` bigint(20) NOT NULL,
  `severidad` enum('ADVERTENCIA','CRITICA') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alertas_frio`
--

INSERT INTO `alertas_frio` (`id`, `atendida`, `atendida_por_id`, `detalle`, `fecha`, `minutos_sobre_umbral`, `origen`, `referencia_id`, `registro_id`, `severidad`) VALUES
(1, b'0', NULL, 'LOTE 7 a -14,0 °C (umbral -15,0 °C)', '2026-10-19 14:40:23.000000', 0, 'LOTE', 7, 7, 'ADVERTENCIA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuentas_regresivas`
--

CREATE TABLE `cuentas_regresivas` (
  `id` bigint(20) NOT NULL,
  `inicio` datetime(6) NOT NULL,
  `limite_min` int(11) NOT NULL,
  `turno_id` bigint(20) NOT NULL,
  `umbral_aviso_min` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cuentas_regresivas`
--

INSERT INTO `cuentas_regresivas` (`id`, `inicio`, `limite_min`, `turno_id`, `umbral_aviso_min`) VALUES
(1, '2026-10-19 14:00:23.000000', 90, 1, 15),
(2, '2026-11-07 23:00:42.000000', 90, 2, 15),
(3, '2026-11-12 16:29:23.000000', 90, 3, 15);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registros_temperatura`
--

CREATE TABLE `registros_temperatura` (
  `id` bigint(20) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `grados` double NOT NULL,
  `origen` enum('ENTREGA','LOTE','SALIDA_RUTA') NOT NULL,
  `referencia_id` bigint(20) NOT NULL,
  `registrado_por_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `registros_temperatura`
--

INSERT INTO `registros_temperatura` (`id`, `fecha`, `grados`, `origen`, `referencia_id`, `registrado_por_id`) VALUES
(1, '2026-10-19 14:40:23.000000', -18, 'LOTE', 1, 3),
(2, '2026-10-19 14:40:23.000000', -18, 'LOTE', 2, 3),
(3, '2026-10-19 14:40:23.000000', -18, 'LOTE', 3, 3),
(4, '2026-10-19 14:40:23.000000', -17, 'LOTE', 4, 3),
(5, '2026-10-19 14:40:23.000000', -16, 'LOTE', 5, 3),
(6, '2026-10-19 14:40:23.000000', -18, 'LOTE', 6, 3),
(7, '2026-10-19 14:40:23.000000', -14, 'LOTE', 7, 3),
(8, '2026-10-19 14:00:23.000000', -18, 'SALIDA_RUTA', 1, 5),
(9, '2026-10-19 13:30:23.000000', -16, 'ENTREGA', 6, 6),
(10, '2026-11-07 23:00:42.000000', -18, 'SALIDA_RUTA', 2, 6),
(11, '2026-11-12 16:29:22.000000', -18, 'SALIDA_RUTA', 3, 5);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alertas_frio`
--
ALTER TABLE `alertas_frio`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `cuentas_regresivas`
--
ALTER TABLE `cuentas_regresivas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKaiom6lv3l6yb3or6h4lwg1j2d` (`turno_id`);

--
-- Indices de la tabla `registros_temperatura`
--
ALTER TABLE `registros_temperatura`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alertas_frio`
--
ALTER TABLE `alertas_frio`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `cuentas_regresivas`
--
ALTER TABLE `cuentas_regresivas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `registros_temperatura`
--
ALTER TABLE `registros_temperatura`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
--
-- Base de datos: `bocado_inventario`
--
CREATE DATABASE IF NOT EXISTS `bocado_inventario` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_inventario`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alertas_stock`
--

CREATE TABLE `alertas_stock` (
  `id` bigint(20) NOT NULL,
  `atendida` bit(1) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `producto_id` bigint(20) NOT NULL,
  `producto_nombre` varchar(60) DEFAULT NULL,
  `stock_actual` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alertas_stock`
--

INSERT INTO `alertas_stock` (`id`, `atendida`, `fecha`, `producto_id`, `producto_nombre`, `stock_actual`) VALUES
(1, b'1', '2026-11-07 22:19:30.000000', 3, 'Camarón Pelado', 30.00),
(2, b'1', '2026-11-07 22:28:01.000000', 1, 'Salmón Premium', 21.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lotes`
--

CREATE TABLE `lotes` (
  `id` bigint(20) NOT NULL,
  `bloqueado` bit(1) NOT NULL,
  `codigo_lote` varchar(16) NOT NULL,
  `ingreso` datetime(6) DEFAULT NULL,
  `motivo_bloqueo` varchar(200) DEFAULT NULL,
  `producto_id` bigint(20) NOT NULL,
  `producto_nombre` varchar(60) DEFAULT NULL,
  `reservado_kg` decimal(10,2) NOT NULL,
  `stock_kg` decimal(10,2) NOT NULL,
  `temp_almacenaje` double DEFAULT NULL,
  `vencimiento` date NOT NULL,
  `version` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `lotes`
--

INSERT INTO `lotes` (`id`, `bloqueado`, `codigo_lote`, `ingreso`, `motivo_bloqueo`, `producto_id`, `producto_nombre`, `reservado_kg`, `stock_kg`, `temp_almacenaje`, `vencimiento`, `version`) VALUES
(1, b'0', 'SAL-2609-A', '2026-10-19 15:02:16.000000', NULL, 1, 'Salmón Premium', 0.00, 60.00, -18, '2026-10-31', 0),
(2, b'0', 'SAL-2610-B', '2026-10-19 15:02:16.000000', NULL, 1, 'Salmón Premium', 0.00, 17.00, -18, '2026-11-13', 10),
(3, b'0', 'REI-2609-B', '2026-10-19 15:02:16.000000', NULL, 2, 'Filete de Reineta', 0.00, 54.00, -18, '2026-10-28', 0),
(4, b'0', 'CAM-2609-C', '2026-10-19 15:02:16.000000', NULL, 3, 'Camarón Pelado', 0.00, 42.00, -17, '2026-10-26', 0),
(5, b'0', 'PUL-2609-D', '2026-10-19 15:02:16.000000', NULL, 4, 'Pulpo Cocido', 0.00, 31.00, -16, '2026-11-03', 0),
(6, b'0', 'MER-2609-E', '2026-10-19 15:02:16.000000', NULL, 5, 'Merluza Austral', 0.00, 74.00, -18, '2026-11-07', 2),
(7, b'0', 'MIX-2609-F', '2026-10-19 15:02:16.000000', NULL, 6, 'Mix Mariscos', 0.00, 28.00, -14, '2026-10-24', 0),
(8, b'0', 'SAL111', '2026-11-07 22:19:30.000000', NULL, 3, 'Camarón Pelado', 0.00, 11.00, -18, '2026-11-30', 14),
(9, b'0', 'CAMARON01', '2026-11-12 15:22:45.000000', NULL, 3, 'Camarón Pelado', 0.00, 30.00, -18, '2026-11-30', 0),
(10, b'0', 'SALMONOSO', '2026-11-12 15:23:15.000000', NULL, 1, 'Salmón Premium', 0.00, 50.00, -18, '2026-11-26', 0),
(11, b'0', 'REINETA10', '2026-11-12 15:23:42.000000', NULL, 2, 'Filete de Reineta', 0.00, 59.00, -18, '2026-11-30', 2),
(12, b'0', 'MIXM', '2026-11-12 15:24:08.000000', NULL, 6, 'Mix Mariscos', 0.00, 49.00, -18, '2026-11-30', 2),
(13, b'0', 'PESCAUS', '2026-11-12 15:24:30.000000', NULL, 5, 'Merluza Austral', 0.00, 69.00, -18, '2026-11-30', 2),
(14, b'0', 'PULPOPOL', '2026-11-12 15:24:51.000000', NULL, 4, 'Pulpo Cocido', 0.00, 54.00, -18, '2026-11-30', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientos_stock`
--

CREATE TABLE `movimientos_stock` (
  `id` bigint(20) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `kg` decimal(10,2) NOT NULL,
  `lote_id` bigint(20) NOT NULL,
  `motivo` varchar(200) DEFAULT NULL,
  `producto_id` bigint(20) NOT NULL,
  `tipo` enum('AJUSTE','ENTRADA','MERMA','SALIDA') NOT NULL,
  `usuario_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `movimientos_stock`
--

INSERT INTO `movimientos_stock` (`id`, `fecha`, `kg`, `lote_id`, `motivo`, `producto_id`, `tipo`, `usuario_id`) VALUES
(1, '2026-10-19 15:02:16.000000', 60.00, 1, 'Carga inicial', 1, 'ENTRADA', 3),
(2, '2026-10-19 15:02:16.000000', 26.00, 2, 'Carga inicial', 1, 'ENTRADA', 3),
(3, '2026-10-19 15:02:16.000000', 54.00, 3, 'Carga inicial', 2, 'ENTRADA', 3),
(4, '2026-10-19 15:02:16.000000', 42.00, 4, 'Carga inicial', 3, 'ENTRADA', 3),
(5, '2026-10-19 15:02:16.000000', 31.00, 5, 'Carga inicial', 4, 'ENTRADA', 3),
(6, '2026-10-19 15:02:16.000000', 75.00, 6, 'Carga inicial', 5, 'ENTRADA', 3),
(7, '2026-10-19 15:02:16.000000', 28.00, 7, 'Carga inicial', 6, 'ENTRADA', 3),
(8, '2026-11-07 22:19:30.000000', 30.00, 8, 'Ingreso de lote SAL111', 3, 'ENTRADA', 1),
(9, '2026-11-07 22:24:25.000000', -10.00, 8, 'Pedido 36', 3, 'SALIDA', NULL),
(10, '2026-11-07 22:29:40.000000', -5.00, 2, 'Pedido 37', 1, 'SALIDA', NULL),
(11, '2026-11-07 22:57:27.000000', -1.00, 8, 'Pedido 38', 3, 'SALIDA', NULL),
(12, '2026-11-07 22:57:27.000000', -1.00, 6, 'Pedido 38', 5, 'SALIDA', NULL),
(13, '2026-11-07 22:57:27.000000', -1.00, 2, 'Pedido 38', 1, 'SALIDA', NULL),
(14, '2026-11-09 16:09:37.000000', -3.00, 8, 'Pedido 39', 3, 'SALIDA', NULL),
(15, '2026-11-09 16:09:37.000000', -1.00, 2, 'Pedido 39', 1, 'SALIDA', NULL),
(16, '2026-11-09 16:22:34.000000', -1.00, 8, 'Pedido 40', 3, 'SALIDA', NULL),
(17, '2026-11-09 16:22:34.000000', -1.00, 2, 'Pedido 40', 1, 'SALIDA', NULL),
(18, '2026-11-09 16:34:24.000000', -2.00, 8, 'Pedido 41', 3, 'SALIDA', NULL),
(19, '2026-11-12 15:22:45.000000', 30.00, 9, 'Ingreso de lote CAMARON01', 3, 'ENTRADA', 1),
(20, '2026-11-12 15:23:15.000000', 50.00, 10, 'Ingreso de lote SALMONOSO', 1, 'ENTRADA', 1),
(21, '2026-11-12 15:23:42.000000', 60.00, 11, 'Ingreso de lote REINETA10', 2, 'ENTRADA', 1),
(22, '2026-11-12 15:24:08.000000', 50.00, 12, 'Ingreso de lote MIXM', 6, 'ENTRADA', 1),
(23, '2026-11-12 15:24:30.000000', 70.00, 13, 'Ingreso de lote PESCAUS', 5, 'ENTRADA', 1),
(24, '2026-11-12 15:24:51.000000', 60.00, 14, 'Ingreso de lote PULPOPOL', 4, 'ENTRADA', 1),
(25, '2026-11-12 15:50:56.000000', -5.00, 14, 'Pedido 42', 4, 'SALIDA', NULL),
(26, '2026-11-12 15:50:56.000000', -1.00, 8, 'Pedido 42', 3, 'SALIDA', NULL),
(27, '2026-11-12 16:59:03.000000', -1.00, 8, 'Pedido 43', 3, 'SALIDA', NULL),
(28, '2026-11-12 16:59:03.000000', -1.00, 11, 'Pedido 43', 2, 'SALIDA', NULL),
(29, '2026-11-12 16:59:03.000000', -1.00, 13, 'Pedido 43', 5, 'SALIDA', NULL),
(30, '2026-11-12 16:59:03.000000', -1.00, 12, 'Pedido 43', 6, 'SALIDA', NULL),
(31, '2026-11-12 16:59:03.000000', -1.00, 14, 'Pedido 43', 4, 'SALIDA', NULL),
(32, '2026-11-12 16:59:03.000000', -1.00, 2, 'Pedido 43', 1, 'SALIDA', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas_stock`
--

CREATE TABLE `reservas_stock` (
  `id` bigint(20) NOT NULL,
  `creada_en` datetime(6) NOT NULL,
  `estado` enum('CONFIRMADA','EXPIRADA','LIBERADA','RESERVADA') NOT NULL,
  `expira_en` datetime(6) NOT NULL,
  `kg` decimal(10,2) NOT NULL,
  `lote_id` bigint(20) NOT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `producto_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reservas_stock`
--

INSERT INTO `reservas_stock` (`id`, `creada_en`, `estado`, `expira_en`, `kg`, `lote_id`, `pedido_id`, `producto_id`) VALUES
(1, '2026-11-07 22:24:24.000000', 'CONFIRMADA', '2026-11-07 22:54:24.000000', 10.00, 8, 36, 3),
(2, '2026-11-07 22:28:01.000000', 'CONFIRMADA', '2026-11-07 22:58:01.000000', 5.00, 2, 37, 1),
(3, '2026-11-07 22:57:25.000000', 'CONFIRMADA', '2026-11-07 23:27:25.000000', 1.00, 8, 38, 3),
(4, '2026-11-07 22:57:25.000000', 'CONFIRMADA', '2026-11-07 23:27:25.000000', 1.00, 6, 38, 5),
(5, '2026-11-07 22:57:25.000000', 'CONFIRMADA', '2026-11-07 23:27:25.000000', 1.00, 2, 38, 1),
(6, '2026-11-09 16:09:36.000000', 'CONFIRMADA', '2026-11-09 16:39:36.000000', 3.00, 8, 39, 3),
(7, '2026-11-09 16:09:36.000000', 'CONFIRMADA', '2026-11-09 16:39:36.000000', 1.00, 2, 39, 1),
(8, '2026-11-09 16:17:43.000000', 'CONFIRMADA', '2026-11-09 16:47:43.000000', 1.00, 8, 40, 3),
(9, '2026-11-09 16:17:43.000000', 'CONFIRMADA', '2026-11-09 16:47:43.000000', 1.00, 2, 40, 1),
(10, '2026-11-09 16:34:24.000000', 'CONFIRMADA', '2026-11-09 17:04:24.000000', 2.00, 8, 41, 3),
(11, '2026-11-12 15:50:56.000000', 'CONFIRMADA', '2026-11-12 16:20:56.000000', 5.00, 14, 42, 4),
(12, '2026-11-12 15:50:56.000000', 'CONFIRMADA', '2026-11-12 16:20:56.000000', 1.00, 8, 42, 3),
(13, '2026-11-12 16:59:03.000000', 'CONFIRMADA', '2026-11-12 17:29:03.000000', 1.00, 8, 43, 3),
(14, '2026-11-12 16:59:03.000000', 'CONFIRMADA', '2026-11-12 17:29:03.000000', 1.00, 11, 43, 2),
(15, '2026-11-12 16:59:03.000000', 'CONFIRMADA', '2026-11-12 17:29:03.000000', 1.00, 13, 43, 5),
(16, '2026-11-12 16:59:03.000000', 'CONFIRMADA', '2026-11-12 17:29:03.000000', 1.00, 12, 43, 6),
(17, '2026-11-12 16:59:03.000000', 'CONFIRMADA', '2026-11-12 17:29:03.000000', 1.00, 14, 43, 4),
(18, '2026-11-12 16:59:03.000000', 'CONFIRMADA', '2026-11-12 17:29:03.000000', 1.00, 2, 43, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alertas_stock`
--
ALTER TABLE `alertas_stock`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `lotes`
--
ALTER TABLE `lotes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKbk7fdn2tn3qrc5rwh8do158uh` (`codigo_lote`);

--
-- Indices de la tabla `movimientos_stock`
--
ALTER TABLE `movimientos_stock`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reservas_stock`
--
ALTER TABLE `reservas_stock`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alertas_stock`
--
ALTER TABLE `alertas_stock`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `lotes`
--
ALTER TABLE `lotes`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `movimientos_stock`
--
ALTER TABLE `movimientos_stock`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `reservas_stock`
--
ALTER TABLE `reservas_stock`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
--
-- Base de datos: `bocado_marketing`
--
CREATE DATABASE IF NOT EXISTS `bocado_marketing` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_marketing`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `canales_campana`
--

CREATE TABLE `canales_campana` (
  `id` bigint(20) NOT NULL,
  `canal` varchar(40) NOT NULL,
  `ingresos` decimal(14,0) NOT NULL,
  `pedidos` int(11) NOT NULL,
  `visitas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `canales_campana`
--

INSERT INTO `canales_campana` (`id`, `canal`, `ingresos`, `pedidos`, `visitas`) VALUES
(1, 'Directo', 612000, 14, 655),
(2, 'Instagram', 395000, 9, 420),
(3, 'Anuncios (Meta)', 268000, 6, 310),
(4, 'Búsqueda Google', 231000, 5, 280),
(5, 'Correo / campaña', 182000, 4, 120);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carritos_abandonados`
--

CREATE TABLE `carritos_abandonados` (
  `id` bigint(20) NOT NULL,
  `carrito_id` bigint(20) DEFAULT NULL,
  `cliente` varchar(80) DEFAULT NULL,
  `cliente_id` bigint(20) DEFAULT NULL,
  `correo_enviado` bit(1) NOT NULL,
  `correo_enviado_en` datetime(6) DEFAULT NULL,
  `cupon_ofrecido` varchar(16) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `pedido_recuperado_id` bigint(20) DEFAULT NULL,
  `recuperado` bit(1) NOT NULL,
  `resumen` varchar(300) NOT NULL,
  `total` decimal(12,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `carritos_abandonados`
--

INSERT INTO `carritos_abandonados` (`id`, `carrito_id`, `cliente`, `cliente_id`, `correo_enviado`, `correo_enviado_en`, `cupon_ofrecido`, `email`, `fecha`, `pedido_recuperado_id`, `recuperado`, `resumen`, `total`) VALUES
(1, NULL, 'Camila Rojas', NULL, b'0', NULL, NULL, 'camila.rojas@correo.cl', '2026-10-19 13:02:57.000000', NULL, b'0', 'Salmón Premium · 3 kg', 38970),
(2, NULL, 'Pedro Araya', NULL, b'0', NULL, NULL, 'pedro.araya@correo.cl', '2026-10-18 15:02:57.000000', NULL, b'0', 'Pulpo Cocido · 2 kg', 29980),
(3, NULL, 'Visitante', NULL, b'0', NULL, NULL, NULL, '2026-10-16 15:02:57.000000', NULL, b'0', 'Mix Mariscos · 1,5 kg', 17985);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cupones`
--

CREATE TABLE `cupones` (
  `id` bigint(20) NOT NULL,
  `activo` bit(1) NOT NULL,
  `codigo` varchar(16) NOT NULL,
  `compra_minima` decimal(10,0) NOT NULL,
  `limite_por_cliente` int(11) NOT NULL,
  `limite_usos` int(11) NOT NULL,
  `tipo` enum('MONTO_FIJO','PORCENTAJE') NOT NULL,
  `usos` int(11) NOT NULL,
  `valor` decimal(10,0) NOT NULL,
  `vence` date NOT NULL,
  `version` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cupones`
--

INSERT INTO `cupones` (`id`, `activo`, `codigo`, `compra_minima`, `limite_por_cliente`, `limite_usos`, `tipo`, `usos`, `valor`, `vence`, `version`) VALUES
(1, b'1', 'BIENVENIDA10', 0, 1, 100, 'PORCENTAJE', 13, 10, '2026-12-18', 1),
(2, b'1', 'POLAR5000', 0, 1, 50, 'MONTO_FIJO', 4, 5000, '2026-11-18', 1),
(3, b'0', 'VERANO20', 0, 1, 30, 'PORCENTAJE', 30, 20, '2026-10-14', 2),
(4, b'0', 'PONGAMEUN7', 30000, 1, 1, 'PORCENTAJE', 1, 50, '2026-11-30', 2),
(5, b'1', 'LOQUIEROPROFE', 30000, 1, 5, 'PORCENTAJE', 1, 50, '2026-11-30', 1),
(6, b'1', '7PALDAMIAN', 100000, 1, 3, 'PORCENTAJE', 0, 90, '2026-11-30', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usos_cupon`
--

CREATE TABLE `usos_cupon` (
  `id` bigint(20) NOT NULL,
  `cliente_id` bigint(20) DEFAULT NULL,
  `cupon_id` bigint(20) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `pedido_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usos_cupon`
--

INSERT INTO `usos_cupon` (`id`, `cliente_id`, `cupon_id`, `fecha`, `pedido_id`) VALUES
(1, 1, 2, '2026-11-07 22:24:24.000000', 36),
(2, 1, 1, '2026-11-07 22:28:01.000000', 37),
(3, 1, 4, '2026-11-07 22:57:25.000000', 38),
(4, 9, 5, '2026-11-12 15:50:56.000000', 42);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `canales_campana`
--
ALTER TABLE `canales_campana`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKev46bb1gxubhuhn9topali0rc` (`canal`);

--
-- Indices de la tabla `carritos_abandonados`
--
ALTER TABLE `carritos_abandonados`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKhem79m21b7ge72i3l4a8papwq` (`carrito_id`);

--
-- Indices de la tabla `cupones`
--
ALTER TABLE `cupones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKpp15mnldgaun94tk2cy054335` (`codigo`);

--
-- Indices de la tabla `usos_cupon`
--
ALTER TABLE `usos_cupon`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK959tsue777ua1j1fnv89mjw0p` (`pedido_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `canales_campana`
--
ALTER TABLE `canales_campana`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `carritos_abandonados`
--
ALTER TABLE `carritos_abandonados`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `cupones`
--
ALTER TABLE `cupones`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `usos_cupon`
--
ALTER TABLE `usos_cupon`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- Base de datos: `bocado_notificaciones`
--
CREATE DATABASE IF NOT EXISTS `bocado_notificaciones` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_notificaciones`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_mensajes`
--

CREATE TABLE `historial_mensajes` (
  `id` bigint(20) NOT NULL,
  `detalle` varchar(300) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `notificacion_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historial_mensajes`
--

INSERT INTO `historial_mensajes` (`id`, `detalle`, `fecha`, `notificacion_id`) VALUES
(1, 'Recibida desde evento ALERTA_STOCK', '2026-11-07 22:19:30.000000', 1),
(2, 'Publicada en el panel de administración', '2026-11-07 22:19:30.000000', 1),
(3, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-07 22:24:24.000000', 2),
(4, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:24:24.000000', 2),
(5, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-07 22:24:25.000000', 3),
(6, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:24:25.000000', 3),
(7, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-07 22:25:25.000000', 4),
(8, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:25:25.000000', 4),
(9, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-07 22:25:30.000000', 5),
(10, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:25:30.000000', 5),
(11, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-07 22:25:34.000000', 6),
(12, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:25:34.000000', 6),
(13, 'Recibida desde evento ALERTA_STOCK', '2026-11-07 22:28:01.000000', 7),
(14, 'Publicada en el panel de administración', '2026-11-07 22:28:01.000000', 7),
(15, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-07 22:28:01.000000', 8),
(16, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:28:01.000000', 8),
(17, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-07 22:29:40.000000', 9),
(18, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:29:40.000000', 9),
(19, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-07 22:57:26.000000', 10),
(20, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:57:26.000000', 10),
(21, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-07 22:57:27.000000', 11),
(22, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-07 22:57:27.000000', 11),
(23, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-09 16:09:36.000000', 12),
(24, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-09 16:09:36.000000', 12),
(25, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-09 16:09:37.000000', 13),
(26, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-09 16:09:37.000000', 13),
(27, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-09 16:17:43.000000', 14),
(28, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-09 16:17:43.000000', 14),
(29, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-09 16:22:34.000000', 15),
(30, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-09 16:22:34.000000', 15),
(31, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-09 16:34:24.000000', 16),
(32, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-09 16:34:24.000000', 16),
(33, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-09 16:34:24.000000', 17),
(34, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-09 16:34:24.000000', 17),
(35, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-09 16:35:00.000000', 18),
(36, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-09 16:35:00.000000', 18),
(37, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-12 15:44:31.000000', 19),
(38, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 15:44:31.000000', 19),
(39, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-12 15:44:32.000000', 20),
(40, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 15:44:32.000000', 20),
(41, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-12 15:44:32.000000', 21),
(42, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 15:44:32.000000', 21),
(43, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-12 15:44:33.000000', 22),
(44, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 15:44:33.000000', 22),
(45, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-12 15:50:56.000000', 23),
(46, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 15:50:56.000000', 23),
(47, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-12 15:50:56.000000', 24),
(48, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 15:50:56.000000', 24),
(49, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-12 16:29:23.000000', 25),
(50, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 16:29:23.000000', 25),
(51, 'Recibida desde evento PEDIDO_CONFIRMADO', '2026-11-12 16:59:03.000000', 26),
(52, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 16:59:03.000000', 26),
(53, 'Recibida desde evento CAMBIO_ESTADO', '2026-11-12 16:59:03.000000', 27),
(54, 'Correo simulado (bocado.correo.habilitado=false)', '2026-11-12 16:59:03.000000', 27);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones`
--

CREATE TABLE `notificaciones` (
  `id` bigint(20) NOT NULL,
  `asunto` varchar(150) NOT NULL,
  `canal` enum('CORREO','PANEL_ADMIN','SMS') NOT NULL,
  `creada_en` datetime(6) NOT NULL,
  `destinatario` varchar(120) NOT NULL,
  `enviada_en` datetime(6) DEFAULT NULL,
  `estado` enum('ENVIADA','FALLIDA','PENDIENTE') NOT NULL,
  `evento_id` varchar(64) DEFAULT NULL,
  `intentos` int(11) NOT NULL,
  `leida` bit(1) NOT NULL,
  `max_intentos` int(11) NOT NULL,
  `mensaje` text NOT NULL,
  `motivo` enum('ALERTA_FRIO','ALERTA_STOCK','CAMBIO_ESTADO','GENERAL','INCIDENCIA_REPARTO','PEDIDO_CONFIRMADO','RESCATE_CARRITO') NOT NULL,
  `proximo_reintento` datetime(6) DEFAULT NULL,
  `ultimo_error` varchar(300) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notificaciones`
--

INSERT INTO `notificaciones` (`id`, `asunto`, `canal`, `creada_en`, `destinatario`, `enviada_en`, `estado`, `evento_id`, `intentos`, `leida`, `max_intentos`, `mensaje`, `motivo`, `proximo_reintento`, `ultimo_error`) VALUES
(1, 'Stock crítico: Camarón Pelado', 'PANEL_ADMIN', '2026-11-07 22:19:30.000000', 'admin', '2026-11-07 22:19:30.000000', 'ENVIADA', 'fb5eae24-2794-4aa1-b495-e28f904f4af2', 1, b'0', 3, 'Camarón Pelado tiene 30 kg disponibles (umbral 35 kg).', 'ALERTA_STOCK', NULL, NULL),
(2, 'Recibimos tu pedido BP-100036', 'CORREO', '2026-11-07 22:24:24.000000', 'cliente@bocado.cl', '2026-11-07 22:24:24.000000', 'ENVIADA', '37b7e85c-9639-4705-b94f-410fe2af399e', 1, b'0', 3, 'Hola Cliente Demo:\n\nRecibimos tu pedido BP-100036 por $109390.\nEntrega: 2026-11-08 entre 12:00 - 15:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(3, 'Tu pedido BP-100036 ahora está EN_PREPARACION', 'CORREO', '2026-11-07 22:24:25.000000', 'cliente@bocado.cl', '2026-11-07 22:24:25.000000', 'ENVIADA', 'da6bedd1-fd15-400f-bf8e-c968eec7a7de', 1, b'0', 3, 'Hola Cliente Demo:\n\nTu pedido BP-100036 cambió de PENDIENTE_PAGO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(4, 'Tu pedido BP-100036 ahora está ENVIADO', 'CORREO', '2026-11-07 22:25:25.000000', 'cliente@bocado.cl', '2026-11-07 22:25:25.000000', 'ENVIADA', '3a0d2aec-6c14-434e-99c1-46343a9d6e3a', 1, b'0', 3, 'Hola Cliente Demo:\n\nTu pedido BP-100036 cambió de EN_PREPARACION a ENVIADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(5, 'Tu pedido BP-100036 ahora está ENTREGADO', 'CORREO', '2026-11-07 22:25:30.000000', 'cliente@bocado.cl', '2026-11-07 22:25:30.000000', 'ENVIADA', '864fc3d1-1c69-49f1-af7f-cdc747735bd2', 1, b'0', 3, 'Hola Cliente Demo:\n\nTu pedido BP-100036 cambió de ENVIADO a ENTREGADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(6, 'Tu pedido BP-100036 ahora está REEMBOLSADO', 'CORREO', '2026-11-07 22:25:34.000000', 'cliente@bocado.cl', '2026-11-07 22:25:34.000000', 'ENVIADA', '84a3687d-4688-413c-a224-f4d93b4a2dbf', 1, b'0', 3, 'Hola Cliente Demo:\n\nTu pedido BP-100036 cambió de ENTREGADO a REEMBOLSADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(7, 'Stock crítico: Salmón Premium', 'PANEL_ADMIN', '2026-11-07 22:28:01.000000', 'admin', '2026-11-07 22:28:01.000000', 'ENVIADA', '2cfc38ea-7d4f-4ec2-a923-be9ff49a53e0', 1, b'0', 3, 'Salmón Premium tiene 21.0 kg disponibles (umbral 35.0 kg).', 'ALERTA_STOCK', NULL, NULL),
(8, 'Recibimos tu pedido BP-100037', 'CORREO', '2026-11-07 22:28:01.000000', 'cliente@bocado.cl', '2026-11-07 22:28:01.000000', 'ENVIADA', '6b8c110a-ffd9-410e-abda-937dbfcc32cf', 1, b'0', 3, 'Hola Jordan:\n\nRecibimos tu pedido BP-100037 por $62945.\nEntrega: 2026-11-08 entre 09:00 - 12:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(9, 'Tu pedido BP-100037 ahora está EN_PREPARACION', 'CORREO', '2026-11-07 22:29:40.000000', 'cliente@bocado.cl', '2026-11-07 22:29:40.000000', 'ENVIADA', '98ddae46-a786-4dd3-af5c-c06a93baa368', 1, b'0', 3, 'Hola Jordan:\n\nTu pedido BP-100037 cambió de PENDIENTE_PAGO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(10, 'Recibimos tu pedido BP-100038', 'CORREO', '2026-11-07 22:57:26.000000', 'cliente@bocado.cl', '2026-11-07 22:57:26.000000', 'ENVIADA', '86a53803-5392-409e-96c5-d3ae19d11ac0', 1, b'0', 3, 'Hola ALEJANDRO:\n\nRecibimos tu pedido BP-100038 por $18475.\nEntrega: 2026-11-12 entre 15:00 - 18:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(11, 'Tu pedido BP-100038 ahora está EN_PREPARACION', 'CORREO', '2026-11-07 22:57:27.000000', 'cliente@bocado.cl', '2026-11-07 22:57:27.000000', 'ENVIADA', 'c4dc7d9d-c670-4dc2-afe0-4103ef22e7c5', 1, b'0', 3, 'Hola ALEJANDRO:\n\nTu pedido BP-100038 cambió de PENDIENTE_PAGO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(12, 'Recibimos tu pedido BP-100039', 'CORREO', '2026-11-09 16:09:36.000000', 'cliente@bocado.cl', '2026-11-09 16:09:36.000000', 'ENVIADA', '701bd424-b3a1-4682-a754-060dbfc30962', 1, b'0', 3, 'Hola Cliente Demo:\n\nRecibimos tu pedido BP-100039 por $48950.\nEntrega: 2026-11-11 entre 15:00 - 18:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(13, 'Tu pedido BP-100039 ahora está EN_PREPARACION', 'CORREO', '2026-11-09 16:09:37.000000', 'cliente@bocado.cl', '2026-11-09 16:09:37.000000', 'ENVIADA', 'bdd8b57d-86a2-4e63-a659-dfe0c18366cc', 1, b'0', 3, 'Hola Cliente Demo:\n\nTu pedido BP-100039 cambió de PENDIENTE_PAGO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(14, 'Recibimos tu pedido BP-100040', 'CORREO', '2026-11-09 16:17:43.000000', 'damian@bocado.cl', '2026-11-09 16:17:43.000000', 'ENVIADA', 'fce7a8b7-c497-4a92-b4cf-2face94dfb39', 1, b'0', 3, 'Hola Damian Gonzalez:\n\nRecibimos tu pedido BP-100040 por $28470.\nEntrega: 2026-11-11 entre 12:00 - 15:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(15, 'Tu pedido BP-100040 ahora está PAGADO', 'CORREO', '2026-11-09 16:22:34.000000', 'damian@bocado.cl', '2026-11-09 16:22:34.000000', 'ENVIADA', 'c7df5507-fab8-4c4a-b1d5-ebe54a27568c', 1, b'0', 3, 'Hola Damian Gonzalez:\n\nTu pedido BP-100040 cambió de PENDIENTE_PAGO a PAGADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(16, 'Recibimos tu pedido BP-100041', 'CORREO', '2026-11-09 16:34:24.000000', 'cliente@bocado.cl', '2026-11-09 16:34:24.000000', 'ENVIADA', '0108de0b-031f-45ca-9af1-d24ddb24627b', 1, b'0', 3, 'Hola Al:\n\nRecibimos tu pedido BP-100041 por $24970.\nEntrega: 2026-11-10 entre 09:00 - 12:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(17, 'Tu pedido BP-100041 ahora está EN_PREPARACION', 'CORREO', '2026-11-09 16:34:24.000000', 'cliente@bocado.cl', '2026-11-09 16:34:24.000000', 'ENVIADA', '6e48a0b0-a537-4cf1-96cc-7bf25fc88bec', 1, b'0', 3, 'Hola Al:\n\nTu pedido BP-100041 cambió de PENDIENTE_PAGO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(18, 'Tu pedido BP-100040 ahora está EN_PREPARACION', 'CORREO', '2026-11-09 16:35:00.000000', 'damian@bocado.cl', '2026-11-09 16:35:00.000000', 'ENVIADA', 'd4fe370d-b46b-4618-b028-94a613149501', 1, b'0', 3, 'Hola Damian Gonzalez:\n\nTu pedido BP-100040 cambió de PAGADO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(19, 'Tu pedido BP-100001 ahora está ENVIADO', 'CORREO', '2026-11-12 15:44:31.000000', 'cliente@bocado.cl', '2026-11-12 15:44:31.000000', 'ENVIADA', '6a144c66-bcc1-47dd-86eb-3793f0ca0a5a', 1, b'0', 3, 'Hola Cliente Demo:\n\nTu pedido BP-100001 cambió de EN_PREPARACION a ENVIADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(20, 'Tu pedido BP-100003 ahora está ENVIADO', 'CORREO', '2026-11-12 15:44:32.000000', 'cliente@bocado.cl', '2026-11-12 15:44:32.000000', 'ENVIADA', 'b191b709-d58c-4d60-8f24-fa93258ead35', 1, b'0', 3, 'Hola Cliente Demo:\n\nTu pedido BP-100003 cambió de EN_PREPARACION a ENVIADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(21, 'Tu pedido BP-100004 ahora está EN_PREPARACION', 'CORREO', '2026-11-12 15:44:32.000000', 'pedro.araya@correo.cl', '2026-11-12 15:44:32.000000', 'ENVIADA', 'f65863b5-6854-47e6-a85e-90d7419befb9', 1, b'0', 3, 'Hola Pedro Araya:\n\nTu pedido BP-100004 cambió de PAGADO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(22, 'Tu pedido BP-100007 ahora está ENVIADO', 'CORREO', '2026-11-12 15:44:33.000000', 'compras@elfaro.cl', '2026-11-12 15:44:33.000000', 'ENVIADA', 'a3d574f6-3af8-4cee-b398-40cfe9eeac81', 1, b'0', 3, 'Hola Cevichería El Faro:\n\nTu pedido BP-100007 cambió de EN_PREPARACION a ENVIADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(23, 'Recibimos tu pedido BP-100042', 'CORREO', '2026-11-12 15:50:56.000000', 'damian@dami.cl', '2026-11-12 15:50:56.000000', 'ENVIADA', '0c0aa56f-5c63-4bcd-9856-52eec703df88', 1, b'0', 3, 'Hola Damian Gonzalez:\n\nRecibimos tu pedido BP-100042 por $47460.\nEntrega: 2026-11-13 entre 15:00 - 18:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(24, 'Tu pedido BP-100042 ahora está EN_PREPARACION', 'CORREO', '2026-11-12 15:50:56.000000', 'damian@dami.cl', '2026-11-12 15:50:56.000000', 'ENVIADA', 'fe5d7857-4df4-4ec7-84f2-159da54228e1', 1, b'0', 3, 'Hola Damian Gonzalez:\n\nTu pedido BP-100042 cambió de PENDIENTE_PAGO a EN_PREPARACION.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(25, 'Tu pedido BP-100038 ahora está ENVIADO', 'CORREO', '2026-11-12 16:29:23.000000', 'cliente@bocado.cl', '2026-11-12 16:29:23.000000', 'ENVIADA', '38ae7171-246b-47ac-a537-a8949200b879', 1, b'0', 3, 'Hola ALEJANDRO:\n\nTu pedido BP-100038 cambió de EN_PREPARACION a ENVIADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL),
(26, 'Recibimos tu pedido BP-100043', 'CORREO', '2026-11-12 16:59:03.000000', 'artoria@arto.cl', '2026-11-12 16:59:03.000000', 'ENVIADA', 'f6dfcbd8-f3b5-4547-9a4d-a3633df7c5b0', 1, b'0', 3, 'Hola Artoria Pendragon:\n\nRecibimos tu pedido BP-100043 por $71430.\nEntrega: 2026-11-13 entre 09:00 - 12:00.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO', NULL, NULL),
(27, 'Tu pedido BP-100043 ahora está PAGADO', 'CORREO', '2026-11-12 16:59:03.000000', 'artoria@arto.cl', '2026-11-12 16:59:03.000000', 'ENVIADA', 'bc659040-1b3a-44b2-ac76-430300dc7e4d', 1, b'0', 3, 'Hola Artoria Pendragon:\n\nTu pedido BP-100043 cambió de PENDIENTE_PAGO a PAGADO.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plantillas_mensaje`
--

CREATE TABLE `plantillas_mensaje` (
  `id` bigint(20) NOT NULL,
  `activa` bit(1) NOT NULL,
  `asunto` varchar(150) NOT NULL,
  `cuerpo` text NOT NULL,
  `motivo` enum('ALERTA_FRIO','ALERTA_STOCK','CAMBIO_ESTADO','GENERAL','INCIDENCIA_REPARTO','PEDIDO_CONFIRMADO','RESCATE_CARRITO') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `plantillas_mensaje`
--

INSERT INTO `plantillas_mensaje` (`id`, `activa`, `asunto`, `cuerpo`, `motivo`) VALUES
(1, b'1', 'Recibimos tu pedido {{codigo}}', 'Hola {{cliente}}:\n\nRecibimos tu pedido {{codigo}} por ${{total}}.\nEntrega: {{fechaEntrega}} entre {{horario}}.\n\nGracias por comprar en BOCADO Polar.', 'PEDIDO_CONFIRMADO'),
(2, b'1', 'Tu pedido {{codigo}} ahora está {{estado}}', 'Hola {{cliente}}:\n\nTu pedido {{codigo}} cambió de {{estadoAnterior}} a {{estado}}.\nPuedes seguirlo en Mis pedidos.', 'CAMBIO_ESTADO'),
(3, b'1', 'Alerta de cadena de frío ({{severidad}})', '{{detalle}}', 'ALERTA_FRIO'),
(4, b'1', 'Stock crítico: {{producto}}', '{{producto}} tiene {{kg}} kg disponibles (umbral {{umbral}} kg).', 'ALERTA_STOCK'),
(5, b'1', 'Incidencia de reparto: {{tipo}}', '{{repartidor}} reportó {{tipo}} en el pedido {{pedidoId}}: {{nota}}', 'INCIDENCIA_REPARTO'),
(6, b'1', '{{cliente}}, dejaste productos en tu carrito', 'Hola {{cliente}}:\n\nTu carrito te espera: {{resumen}} (total ${{total}}).\nUsa el cupón {{cupon}} y completa tu compra en BOCADO Polar.', 'RESCATE_CARRITO');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `historial_mensajes`
--
ALTER TABLE `historial_mensajes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKoot3a735yoklog6uu6m88fa49` (`evento_id`);

--
-- Indices de la tabla `plantillas_mensaje`
--
ALTER TABLE `plantillas_mensaje`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKfqcjvan13w1lqrkd0wqd77y1s` (`motivo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `historial_mensajes`
--
ALTER TABLE `historial_mensajes`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `plantillas_mensaje`
--
ALTER TABLE `plantillas_mensaje`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- Base de datos: `bocado_pagos`
--
CREATE DATABASE IF NOT EXISTS `bocado_pagos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_pagos`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `boletas`
--

CREATE TABLE `boletas` (
  `id` bigint(20) NOT NULL,
  `emision` datetime(6) NOT NULL,
  `iva` decimal(12,0) NOT NULL,
  `neto` decimal(12,0) NOT NULL,
  `numero` varchar(12) NOT NULL,
  `pago_id` bigint(20) NOT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `tasa_iva` decimal(5,2) NOT NULL,
  `total` decimal(12,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `boletas`
--

INSERT INTO `boletas` (`id`, `emision`, `iva`, `neto`, `numero`, `pago_id`, `pedido_id`, `tasa_iva`, `total`) VALUES
(1, '2026-10-19 12:04:20.000000', 7737, 40718, 'B-000001', 1, 1, 19.00, 48455),
(2, '2026-10-19 12:04:20.000000', 4226, 22244, 'B-000002', 3, 3, 19.00, 26470),
(3, '2026-10-19 12:04:20.000000', 8451, 44479, 'B-000003', 4, 4, 19.00, 52930),
(4, '2026-10-19 12:04:20.000000', 4865, 25605, 'B-000004', 5, 6, 19.00, 30470),
(5, '2026-10-19 12:04:20.000000', 4065, 21395, 'B-000005', 6, 7, 19.00, 25460),
(6, '2026-11-12 16:59:03.000000', 11405, 60025, 'B-000006', 14, 43, 19.00, 71430);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cobros_contra_entrega`
--

CREATE TABLE `cobros_contra_entrega` (
  `id` bigint(20) NOT NULL,
  `cobrado` bit(1) NOT NULL,
  `cobrado_por_id` bigint(20) DEFAULT NULL,
  `fecha_cobro` datetime(6) DEFAULT NULL,
  `monto` decimal(12,0) NOT NULL,
  `paga_con` decimal(12,0) DEFAULT NULL,
  `pago_id` bigint(20) NOT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `tipo` enum('EFECTIVO','POS_MOVIL','TRANSFERENCIA') NOT NULL,
  `vuelto` decimal(12,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cobros_contra_entrega`
--

INSERT INTO `cobros_contra_entrega` (`id`, `cobrado`, `cobrado_por_id`, `fecha_cobro`, `monto`, `paga_con`, `pago_id`, `pedido_id`, `tipo`, `vuelto`) VALUES
(1, b'0', NULL, NULL, 183370, 200000, 2, 2, 'EFECTIVO', 16630),
(2, b'1', 6, '2026-10-19 14:04:21.000000', 30470, NULL, 5, 6, 'POS_MOVIL', 0),
(3, b'0', NULL, NULL, 109390, NULL, 7, 36, 'EFECTIVO', 0),
(4, b'0', NULL, NULL, 18475, NULL, 9, 38, 'EFECTIVO', 0),
(5, b'0', NULL, NULL, 48950, NULL, 10, 39, 'EFECTIVO', 0),
(6, b'0', NULL, NULL, 24970, NULL, 12, 41, 'EFECTIVO', 0),
(7, b'0', NULL, NULL, 47460, 60000, 13, 42, 'EFECTIVO', 12540);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id` bigint(20) NOT NULL,
  `actualizado_en` datetime(6) DEFAULT NULL,
  `codigo_pedido` varchar(20) DEFAULT NULL,
  `estado` enum('APROBADO','PENDIENTE','RECHAZADO','REEMBOLSADO') NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `idempotency_key` varchar(64) DEFAULT NULL,
  `instrucciones` varchar(300) DEFAULT NULL,
  `metodo` enum('CONTRA_ENTREGA','TARJETA','TRANSFERENCIA','WEBPAY') NOT NULL,
  `monto` decimal(12,0) NOT NULL,
  `motivo_rechazo` varchar(200) DEFAULT NULL,
  `pasarela` varchar(40) DEFAULT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `referencia` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id`, `actualizado_en`, `codigo_pedido`, `estado`, `fecha`, `idempotency_key`, `instrucciones`, `metodo`, `monto`, `motivo_rechazo`, `pasarela`, `pedido_id`, `referencia`) VALUES
(1, NULL, 'BP-100001', 'APROBADO', '2026-10-19 12:04:20.000000', 'semilla-1', NULL, 'WEBPAY', 48455, NULL, 'Webpay', 1, 'AUT-DEMO-1'),
(2, NULL, 'BP-100002', 'PENDIENTE', '2026-10-19 12:04:20.000000', 'semilla-2', NULL, 'CONTRA_ENTREGA', 183370, NULL, 'Contra entrega', 2, NULL),
(3, NULL, 'BP-100003', 'APROBADO', '2026-10-19 12:04:20.000000', 'semilla-3', NULL, 'WEBPAY', 26470, NULL, 'Webpay', 3, 'AUT-DEMO-3'),
(4, NULL, 'BP-100004', 'APROBADO', '2026-10-19 12:04:20.000000', 'semilla-4', NULL, 'TRANSFERENCIA', 52930, NULL, 'Transferencia bancaria', 4, 'AUT-DEMO-4'),
(5, NULL, 'BP-100006', 'APROBADO', '2026-10-19 12:04:20.000000', 'semilla-6', NULL, 'CONTRA_ENTREGA', 30470, NULL, 'Contra entrega', 6, 'AUT-DEMO-6'),
(6, NULL, 'BP-100007', 'APROBADO', '2026-10-19 12:04:20.000000', 'semilla-7', NULL, 'WEBPAY', 25460, NULL, 'Webpay', 7, 'AUT-DEMO-7'),
(7, NULL, 'BP-100036', 'PENDIENTE', '2026-11-07 22:24:25.000000', 'pedido-36-CONTRA_ENTREGA', 'Pagas al recibir: efectivo, POS móvil o transferencia', 'CONTRA_ENTREGA', 109390, NULL, 'Contra entrega', 36, NULL),
(8, NULL, 'BP-100037', 'PENDIENTE', '2026-11-07 22:28:01.000000', 'pedido-37-TRANSFERENCIA', 'Transfiere $62945 a BOCADO Polar SpA, Cta. Cte. 12345678, Banco Estado, indicando el código BP-100037', 'TRANSFERENCIA', 62945, NULL, 'Transferencia bancaria', 37, NULL),
(9, NULL, 'BP-100038', 'PENDIENTE', '2026-11-07 22:57:27.000000', 'pedido-38-CONTRA_ENTREGA', 'Pagas al recibir: efectivo, POS móvil o transferencia', 'CONTRA_ENTREGA', 18475, NULL, 'Contra entrega', 38, NULL),
(10, NULL, 'BP-100039', 'PENDIENTE', '2026-11-09 16:09:37.000000', 'pedido-39-CONTRA_ENTREGA', 'Pagas al recibir: efectivo, POS móvil o transferencia', 'CONTRA_ENTREGA', 48950, NULL, 'Contra entrega', 39, NULL),
(11, NULL, 'BP-100040', 'PENDIENTE', '2026-11-09 16:17:43.000000', 'pedido-40-TRANSFERENCIA', 'Transfiere $28470 a BOCADO Polar SpA, Cta. Cte. 12345678, Banco Estado, indicando el código BP-100040', 'TRANSFERENCIA', 28470, NULL, 'Transferencia bancaria', 40, NULL),
(12, NULL, 'BP-100041', 'PENDIENTE', '2026-11-09 16:34:24.000000', 'pedido-41-CONTRA_ENTREGA', 'Pagas al recibir: efectivo, POS móvil o transferencia', 'CONTRA_ENTREGA', 24970, NULL, 'Contra entrega', 41, NULL),
(13, NULL, 'BP-100042', 'PENDIENTE', '2026-11-12 15:50:56.000000', 'pedido-42-CONTRA_ENTREGA', 'Pagas al recibir: efectivo, POS móvil o transferencia', 'CONTRA_ENTREGA', 47460, NULL, 'Contra entrega', 42, NULL),
(14, '2026-11-12 16:59:03.000000', 'BP-100043', 'APROBADO', '2026-11-12 16:59:03.000000', 'pedido-43-WEBPAY', 'Confirma el pago en Webpay (simulado: POST /api/v1/pagos/webhook)', 'WEBPAY', 71430, NULL, 'Webpay', 43, '234206');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reembolsos`
--

CREATE TABLE `reembolsos` (
  `id` bigint(20) NOT NULL,
  `aprobado_por_id` bigint(20) DEFAULT NULL,
  `estado` enum('APROBADO','RECHAZADO','SOLICITADO') NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `monto` decimal(12,0) NOT NULL,
  `motivo` varchar(300) NOT NULL,
  `motivo_rechazo` varchar(300) DEFAULT NULL,
  `pago_id` bigint(20) NOT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `solicitado_por_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `boletas`
--
ALTER TABLE `boletas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK10bexyfmbkukobiaec65nprn5` (`numero`),
  ADD UNIQUE KEY `UKgp7o87wnebuusn207vqq3x4hh` (`pago_id`);

--
-- Indices de la tabla `cobros_contra_entrega`
--
ALTER TABLE `cobros_contra_entrega`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKo12jfrm621gd65hd18kko8imq` (`pago_id`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK8hjcmo2b9ttjopaeqwe7w779u` (`idempotency_key`);

--
-- Indices de la tabla `reembolsos`
--
ALTER TABLE `reembolsos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `boletas`
--
ALTER TABLE `boletas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `cobros_contra_entrega`
--
ALTER TABLE `cobros_contra_entrega`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `reembolsos`
--
ALTER TABLE `reembolsos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;
--
-- Base de datos: `bocado_pedidos`
--
CREATE DATABASE IF NOT EXISTS `bocado_pedidos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_pedidos`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carritos`
--

CREATE TABLE `carritos` (
  `id` bigint(20) NOT NULL,
  `actualizado_en` datetime(6) DEFAULT NULL,
  `cliente_id` bigint(20) DEFAULT NULL,
  `creado_en` datetime(6) DEFAULT NULL,
  `sesion_anonima_id` varchar(36) DEFAULT NULL,
  `subtotal` decimal(12,0) NOT NULL,
  `total_kg` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `carritos`
--

INSERT INTO `carritos` (`id`, `actualizado_en`, `cliente_id`, `creado_en`, `sesion_anonima_id`, `subtotal`, `total_kg`) VALUES
(1, '2026-11-07 22:17:16.000000', NULL, '2026-11-07 22:17:16.000000', 'd7db566b-3579-4107-934e-ff635b44dcc5', 0, 0.00),
(2, '2026-11-09 16:34:24.000000', 1, '2026-11-07 22:17:48.000000', NULL, 0, 0.00),
(3, '2026-11-09 16:17:43.000000', 8, '2026-11-09 16:16:20.000000', NULL, 0, 0.00),
(4, '2026-11-09 16:18:04.000000', NULL, '2026-11-09 16:18:04.000000', '9859d0ef-7851-49f9-bf77-5279c2b5ad66', 0, 0.00),
(5, '2026-11-12 15:50:56.000000', 9, '2026-11-12 15:48:43.000000', NULL, 0, 0.00),
(6, '2026-11-12 16:59:03.000000', 10, '2026-11-12 16:58:14.000000', NULL, 0, 0.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_estados`
--

CREATE TABLE `historial_estados` (
  `id` bigint(20) NOT NULL,
  `es_reversion` bit(1) NOT NULL,
  `estado` enum('CANCELADO','ENTREGADO','ENVIADO','EN_PREPARACION','PAGADO','PENDIENTE_PAGO','REEMBOLSADO') NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `nota` varchar(300) DEFAULT NULL,
  `usuario_id` bigint(20) DEFAULT NULL,
  `pedido_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historial_estados`
--

INSERT INTO `historial_estados` (`id`, `es_reversion`, `estado`, `fecha`, `nota`, `usuario_id`, `pedido_id`) VALUES
(1, b'0', 'PENDIENTE_PAGO', '2026-10-19 11:00:00.000000', 'Pedido creado', NULL, 1),
(2, b'0', 'PAGADO', '2026-10-19 11:10:00.000000', NULL, NULL, 1),
(3, b'0', 'EN_PREPARACION', '2026-10-19 14:00:00.000000', NULL, NULL, 1),
(4, b'0', 'PENDIENTE_PAGO', '2026-10-19 11:10:00.000000', 'Pedido creado', NULL, 2),
(5, b'0', 'EN_PREPARACION', '2026-10-19 11:20:00.000000', NULL, NULL, 2),
(6, b'0', 'ENVIADO', '2026-10-19 14:10:00.000000', NULL, NULL, 2),
(7, b'0', 'PENDIENTE_PAGO', '2026-10-19 11:20:00.000000', 'Pedido creado', NULL, 3),
(8, b'0', 'PAGADO', '2026-10-19 11:30:00.000000', NULL, NULL, 3),
(9, b'0', 'EN_PREPARACION', '2026-10-19 14:20:00.000000', NULL, NULL, 3),
(10, b'0', 'PENDIENTE_PAGO', '2026-10-19 11:30:00.000000', 'Pedido creado', NULL, 4),
(11, b'0', 'PAGADO', '2026-10-19 11:40:00.000000', NULL, NULL, 4),
(12, b'0', 'PENDIENTE_PAGO', '2026-10-19 15:05:07.000000', 'Pedido creado', NULL, 5),
(13, b'0', 'PENDIENTE_PAGO', '2026-10-19 11:40:00.000000', 'Pedido creado', NULL, 6),
(14, b'0', 'EN_PREPARACION', '2026-10-19 11:50:00.000000', NULL, NULL, 6),
(15, b'0', 'ENVIADO', '2026-10-19 14:40:00.000000', NULL, NULL, 6),
(16, b'0', 'ENTREGADO', '2026-10-19 16:40:00.000000', NULL, NULL, 6),
(17, b'0', 'PENDIENTE_PAGO', '2026-10-19 11:50:00.000000', 'Pedido creado', NULL, 7),
(18, b'0', 'PAGADO', '2026-10-19 12:00:00.000000', NULL, NULL, 7),
(19, b'0', 'EN_PREPARACION', '2026-10-19 14:50:00.000000', NULL, NULL, 7),
(20, b'0', 'PENDIENTE_PAGO', '2026-09-11 19:41:00.000000', 'Pedido creado', NULL, 8),
(21, b'0', 'PAGADO', '2026-09-11 19:51:00.000000', NULL, NULL, 8),
(22, b'0', 'EN_PREPARACION', '2026-09-11 22:41:00.000000', NULL, NULL, 8),
(23, b'0', 'ENVIADO', '2026-09-12 00:41:00.000000', NULL, NULL, 8),
(24, b'0', 'ENTREGADO', '2026-09-12 01:41:00.000000', NULL, NULL, 8),
(25, b'0', 'PENDIENTE_PAGO', '2026-09-11 21:03:00.000000', 'Pedido creado', NULL, 9),
(26, b'0', 'EN_PREPARACION', '2026-09-11 21:13:00.000000', NULL, NULL, 9),
(27, b'0', 'ENVIADO', '2026-09-12 00:03:00.000000', NULL, NULL, 9),
(28, b'0', 'ENTREGADO', '2026-09-12 02:03:00.000000', NULL, NULL, 9),
(29, b'0', 'PENDIENTE_PAGO', '2026-09-14 21:11:00.000000', 'Pedido creado', NULL, 10),
(30, b'0', 'PAGADO', '2026-09-14 21:21:00.000000', NULL, NULL, 10),
(31, b'0', 'EN_PREPARACION', '2026-09-15 00:11:00.000000', NULL, NULL, 10),
(32, b'0', 'ENVIADO', '2026-09-15 02:11:00.000000', NULL, NULL, 10),
(33, b'0', 'ENTREGADO', '2026-09-15 03:11:00.000000', NULL, NULL, 10),
(34, b'0', 'PENDIENTE_PAGO', '2026-09-15 14:22:00.000000', 'Pedido creado', NULL, 11),
(35, b'0', 'PAGADO', '2026-09-15 14:32:00.000000', NULL, NULL, 11),
(36, b'0', 'EN_PREPARACION', '2026-09-15 17:22:00.000000', NULL, NULL, 11),
(37, b'0', 'ENVIADO', '2026-09-15 19:22:00.000000', NULL, NULL, 11),
(38, b'0', 'ENTREGADO', '2026-09-15 20:22:00.000000', NULL, NULL, 11),
(39, b'0', 'PENDIENTE_PAGO', '2026-09-16 19:36:00.000000', 'Pedido creado', NULL, 12),
(40, b'0', 'PAGADO', '2026-09-16 19:46:00.000000', NULL, NULL, 12),
(41, b'0', 'EN_PREPARACION', '2026-09-16 22:36:00.000000', NULL, NULL, 12),
(42, b'0', 'ENVIADO', '2026-09-17 00:36:00.000000', NULL, NULL, 12),
(43, b'0', 'ENTREGADO', '2026-09-17 01:36:00.000000', NULL, NULL, 12),
(44, b'0', 'PENDIENTE_PAGO', '2026-09-18 21:42:00.000000', 'Pedido creado', NULL, 13),
(45, b'0', 'PAGADO', '2026-09-18 21:52:00.000000', NULL, NULL, 13),
(46, b'0', 'EN_PREPARACION', '2026-09-19 00:42:00.000000', NULL, NULL, 13),
(47, b'0', 'ENVIADO', '2026-09-19 02:42:00.000000', NULL, NULL, 13),
(48, b'0', 'ENTREGADO', '2026-09-19 03:42:00.000000', NULL, NULL, 13),
(49, b'0', 'PENDIENTE_PAGO', '2026-09-19 16:55:00.000000', 'Pedido creado', NULL, 14),
(50, b'0', 'EN_PREPARACION', '2026-09-19 17:05:00.000000', NULL, NULL, 14),
(51, b'0', 'ENVIADO', '2026-09-19 19:55:00.000000', NULL, NULL, 14),
(52, b'0', 'ENTREGADO', '2026-09-19 21:55:00.000000', NULL, NULL, 14),
(53, b'0', 'PENDIENTE_PAGO', '2026-09-22 13:44:00.000000', 'Pedido creado', NULL, 15),
(54, b'0', 'CANCELADO', '2026-09-22 13:54:00.000000', NULL, NULL, 15),
(55, b'0', 'PENDIENTE_PAGO', '2026-09-24 16:42:00.000000', 'Pedido creado', NULL, 16),
(56, b'0', 'PAGADO', '2026-09-24 16:52:00.000000', NULL, NULL, 16),
(57, b'0', 'EN_PREPARACION', '2026-09-24 19:42:00.000000', NULL, NULL, 16),
(58, b'0', 'ENVIADO', '2026-09-24 21:42:00.000000', NULL, NULL, 16),
(59, b'0', 'ENTREGADO', '2026-09-24 22:42:00.000000', NULL, NULL, 16),
(60, b'0', 'PENDIENTE_PAGO', '2026-09-27 17:42:00.000000', 'Pedido creado', NULL, 17),
(61, b'0', 'CANCELADO', '2026-09-27 17:52:00.000000', NULL, NULL, 17),
(62, b'0', 'PENDIENTE_PAGO', '2026-09-27 14:30:00.000000', 'Pedido creado', NULL, 18),
(63, b'0', 'PAGADO', '2026-09-27 14:40:00.000000', NULL, NULL, 18),
(64, b'0', 'EN_PREPARACION', '2026-09-27 17:30:00.000000', NULL, NULL, 18),
(65, b'0', 'ENVIADO', '2026-09-27 19:30:00.000000', NULL, NULL, 18),
(66, b'0', 'ENTREGADO', '2026-09-27 20:30:00.000000', NULL, NULL, 18),
(67, b'0', 'PENDIENTE_PAGO', '2026-09-28 13:24:00.000000', 'Pedido creado', NULL, 19),
(68, b'0', 'PAGADO', '2026-09-28 13:34:00.000000', NULL, NULL, 19),
(69, b'0', 'EN_PREPARACION', '2026-09-28 16:24:00.000000', NULL, NULL, 19),
(70, b'0', 'ENVIADO', '2026-09-28 18:24:00.000000', NULL, NULL, 19),
(71, b'0', 'ENTREGADO', '2026-09-28 19:24:00.000000', NULL, NULL, 19),
(72, b'0', 'PENDIENTE_PAGO', '2026-09-28 12:31:00.000000', 'Pedido creado', NULL, 20),
(73, b'0', 'PAGADO', '2026-09-28 12:41:00.000000', NULL, NULL, 20),
(74, b'0', 'EN_PREPARACION', '2026-09-28 15:31:00.000000', NULL, NULL, 20),
(75, b'0', 'ENVIADO', '2026-09-28 17:31:00.000000', NULL, NULL, 20),
(76, b'0', 'ENTREGADO', '2026-09-28 18:31:00.000000', NULL, NULL, 20),
(77, b'0', 'PENDIENTE_PAGO', '2026-09-29 14:15:00.000000', 'Pedido creado', NULL, 21),
(78, b'0', 'PAGADO', '2026-09-29 14:25:00.000000', NULL, NULL, 21),
(79, b'0', 'EN_PREPARACION', '2026-09-29 17:15:00.000000', NULL, NULL, 21),
(80, b'0', 'ENVIADO', '2026-09-29 19:15:00.000000', NULL, NULL, 21),
(81, b'0', 'ENTREGADO', '2026-09-29 20:15:00.000000', NULL, NULL, 21),
(82, b'0', 'PENDIENTE_PAGO', '2026-10-02 12:54:00.000000', 'Pedido creado', NULL, 22),
(83, b'0', 'PAGADO', '2026-10-02 13:04:00.000000', NULL, NULL, 22),
(84, b'0', 'EN_PREPARACION', '2026-10-02 15:54:00.000000', NULL, NULL, 22),
(85, b'0', 'ENVIADO', '2026-10-02 17:54:00.000000', NULL, NULL, 22),
(86, b'0', 'ENTREGADO', '2026-10-02 18:54:00.000000', NULL, NULL, 22),
(87, b'0', 'PENDIENTE_PAGO', '2026-10-04 18:30:00.000000', 'Pedido creado', NULL, 23),
(88, b'0', 'PAGADO', '2026-10-04 18:40:00.000000', NULL, NULL, 23),
(89, b'0', 'EN_PREPARACION', '2026-10-04 21:30:00.000000', NULL, NULL, 23),
(90, b'0', 'ENVIADO', '2026-10-04 23:30:00.000000', NULL, NULL, 23),
(91, b'0', 'ENTREGADO', '2026-10-05 00:30:00.000000', NULL, NULL, 23),
(92, b'0', 'PENDIENTE_PAGO', '2026-10-07 20:23:00.000000', 'Pedido creado', NULL, 24),
(93, b'0', 'EN_PREPARACION', '2026-10-07 20:33:00.000000', NULL, NULL, 24),
(94, b'0', 'ENVIADO', '2026-10-07 23:23:00.000000', NULL, NULL, 24),
(95, b'0', 'ENTREGADO', '2026-10-08 01:23:00.000000', NULL, NULL, 24),
(96, b'0', 'PENDIENTE_PAGO', '2026-10-07 12:42:00.000000', 'Pedido creado', NULL, 25),
(97, b'0', 'PAGADO', '2026-10-07 12:52:00.000000', NULL, NULL, 25),
(98, b'0', 'EN_PREPARACION', '2026-10-07 15:42:00.000000', NULL, NULL, 25),
(99, b'0', 'ENVIADO', '2026-10-07 17:42:00.000000', NULL, NULL, 25),
(100, b'0', 'ENTREGADO', '2026-10-07 18:42:00.000000', NULL, NULL, 25),
(101, b'0', 'PENDIENTE_PAGO', '2026-10-08 13:39:00.000000', 'Pedido creado', NULL, 26),
(102, b'0', 'PAGADO', '2026-10-08 13:49:00.000000', NULL, NULL, 26),
(103, b'0', 'EN_PREPARACION', '2026-10-08 16:39:00.000000', NULL, NULL, 26),
(104, b'0', 'ENVIADO', '2026-10-08 18:39:00.000000', NULL, NULL, 26),
(105, b'0', 'ENTREGADO', '2026-10-08 19:39:00.000000', NULL, NULL, 26),
(106, b'0', 'PENDIENTE_PAGO', '2026-10-11 16:53:00.000000', 'Pedido creado', NULL, 27),
(107, b'0', 'PAGADO', '2026-10-11 17:03:00.000000', NULL, NULL, 27),
(108, b'0', 'EN_PREPARACION', '2026-10-11 19:53:00.000000', NULL, NULL, 27),
(109, b'0', 'ENVIADO', '2026-10-11 21:53:00.000000', NULL, NULL, 27),
(110, b'0', 'ENTREGADO', '2026-10-11 22:53:00.000000', NULL, NULL, 27),
(111, b'0', 'PENDIENTE_PAGO', '2026-10-12 19:34:00.000000', 'Pedido creado', NULL, 28),
(112, b'0', 'PAGADO', '2026-10-12 19:44:00.000000', NULL, NULL, 28),
(113, b'0', 'EN_PREPARACION', '2026-10-12 22:34:00.000000', NULL, NULL, 28),
(114, b'0', 'ENVIADO', '2026-10-13 00:34:00.000000', NULL, NULL, 28),
(115, b'0', 'ENTREGADO', '2026-10-13 01:34:00.000000', NULL, NULL, 28),
(116, b'0', 'PENDIENTE_PAGO', '2026-10-12 21:31:00.000000', 'Pedido creado', NULL, 29),
(117, b'0', 'CANCELADO', '2026-10-12 21:41:00.000000', NULL, NULL, 29),
(118, b'0', 'PENDIENTE_PAGO', '2026-10-14 12:52:00.000000', 'Pedido creado', NULL, 30),
(119, b'0', 'EN_PREPARACION', '2026-10-14 13:02:00.000000', NULL, NULL, 30),
(120, b'0', 'ENVIADO', '2026-10-14 15:52:00.000000', NULL, NULL, 30),
(121, b'0', 'ENTREGADO', '2026-10-14 17:52:00.000000', NULL, NULL, 30),
(122, b'0', 'PENDIENTE_PAGO', '2026-10-14 20:16:00.000000', 'Pedido creado', NULL, 31),
(123, b'0', 'EN_PREPARACION', '2026-10-14 20:26:00.000000', NULL, NULL, 31),
(124, b'0', 'ENVIADO', '2026-10-14 23:16:00.000000', NULL, NULL, 31),
(125, b'0', 'ENTREGADO', '2026-10-15 01:16:00.000000', NULL, NULL, 31),
(126, b'0', 'PENDIENTE_PAGO', '2026-10-15 14:25:00.000000', 'Pedido creado', NULL, 32),
(127, b'0', 'PAGADO', '2026-10-15 14:35:00.000000', NULL, NULL, 32),
(128, b'0', 'EN_PREPARACION', '2026-10-15 17:25:00.000000', NULL, NULL, 32),
(129, b'0', 'ENVIADO', '2026-10-15 19:25:00.000000', NULL, NULL, 32),
(130, b'0', 'ENTREGADO', '2026-10-15 20:25:00.000000', NULL, NULL, 32),
(131, b'0', 'PENDIENTE_PAGO', '2026-10-16 18:32:00.000000', 'Pedido creado', NULL, 33),
(132, b'0', 'PAGADO', '2026-10-16 18:42:00.000000', NULL, NULL, 33),
(133, b'0', 'EN_PREPARACION', '2026-10-16 21:32:00.000000', NULL, NULL, 33),
(134, b'0', 'ENVIADO', '2026-10-16 23:32:00.000000', NULL, NULL, 33),
(135, b'0', 'ENTREGADO', '2026-10-17 00:32:00.000000', NULL, NULL, 33),
(136, b'0', 'PENDIENTE_PAGO', '2026-10-17 17:02:00.000000', 'Pedido creado', NULL, 34),
(137, b'0', 'PAGADO', '2026-10-17 17:12:00.000000', NULL, NULL, 34),
(138, b'0', 'EN_PREPARACION', '2026-10-17 20:02:00.000000', NULL, NULL, 34),
(139, b'0', 'ENVIADO', '2026-10-17 22:02:00.000000', NULL, NULL, 34),
(140, b'0', 'ENTREGADO', '2026-10-17 23:02:00.000000', NULL, NULL, 34),
(141, b'0', 'PENDIENTE_PAGO', '2026-10-18 15:51:00.000000', 'Pedido creado', NULL, 35),
(142, b'0', 'EN_PREPARACION', '2026-10-18 16:01:00.000000', NULL, NULL, 35),
(143, b'0', 'ENVIADO', '2026-10-18 18:51:00.000000', NULL, NULL, 35),
(144, b'0', 'ENTREGADO', '2026-10-18 20:51:00.000000', NULL, NULL, 35),
(145, b'0', 'CANCELADO', '2026-10-19 15:40:50.000000', 'Cancelado automáticamente: no se pagó a tiempo', NULL, 5),
(146, b'0', 'PENDIENTE_PAGO', '2026-11-07 22:24:24.000000', 'Pedido creado', NULL, 36),
(147, b'0', 'EN_PREPARACION', '2026-11-07 22:24:25.000000', 'Pago contra entrega (EFECTIVO)', NULL, 36),
(148, b'0', 'ENVIADO', '2026-11-07 22:25:25.000000', 'Cambio desde el panel', 1, 36),
(149, b'0', 'ENTREGADO', '2026-11-07 22:25:30.000000', 'Cambio desde el panel', 1, 36),
(150, b'0', 'REEMBOLSADO', '2026-11-07 22:25:34.000000', 'Cambio desde el panel', 1, 36),
(151, b'0', 'PENDIENTE_PAGO', '2026-11-07 22:28:01.000000', 'Pedido creado', NULL, 37),
(152, b'0', 'EN_PREPARACION', '2026-11-07 22:29:40.000000', 'Cambio desde el panel', 2, 37),
(153, b'0', 'PENDIENTE_PAGO', '2026-11-07 22:57:25.000000', 'Pedido creado', NULL, 38),
(154, b'0', 'EN_PREPARACION', '2026-11-07 22:57:27.000000', 'Pago contra entrega (EFECTIVO)', NULL, 38),
(155, b'0', 'PENDIENTE_PAGO', '2026-11-09 16:09:36.000000', 'Pedido creado', NULL, 39),
(156, b'0', 'EN_PREPARACION', '2026-11-09 16:09:37.000000', 'Pago contra entrega (EFECTIVO)', NULL, 39),
(157, b'0', 'PENDIENTE_PAGO', '2026-11-09 16:17:43.000000', 'Pedido creado', NULL, 40),
(158, b'0', 'PAGADO', '2026-11-09 16:22:34.000000', 'Cambio desde el panel', 1, 40),
(159, b'0', 'PENDIENTE_PAGO', '2026-11-09 16:34:24.000000', 'Pedido creado', NULL, 41),
(160, b'0', 'EN_PREPARACION', '2026-11-09 16:34:24.000000', 'Pago contra entrega (EFECTIVO)', NULL, 41),
(161, b'0', 'EN_PREPARACION', '2026-11-09 16:35:00.000000', 'Asignado a Repartidor Demo', 1, 40),
(162, b'0', 'ENVIADO', '2026-11-12 15:44:31.000000', 'Salió a ruta', 5, 1),
(163, b'0', 'ENVIADO', '2026-11-12 15:44:32.000000', 'Salió a ruta', 5, 3),
(164, b'0', 'EN_PREPARACION', '2026-11-12 15:44:32.000000', 'Asignado a Repartidor Demo', 1, 4),
(165, b'0', 'ENVIADO', '2026-11-12 15:44:33.000000', 'Salió a ruta', 5, 7),
(166, b'0', 'PENDIENTE_PAGO', '2026-11-12 15:50:55.000000', 'Pedido creado', NULL, 42),
(167, b'0', 'EN_PREPARACION', '2026-11-12 15:50:56.000000', 'Pago contra entrega (EFECTIVO)', NULL, 42),
(168, b'0', 'ENVIADO', '2026-11-12 16:29:23.000000', 'Salió a ruta', 5, 38),
(169, b'0', 'PENDIENTE_PAGO', '2026-11-12 16:59:03.000000', 'Pedido creado', NULL, 43),
(170, b'0', 'PAGADO', '2026-11-12 16:59:03.000000', 'Pago aprobado (WEBPAY)', NULL, 43);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `items_carrito`
--

CREATE TABLE `items_carrito` (
  `id` bigint(20) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `kg` decimal(10,2) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `precio_kg` decimal(10,0) NOT NULL,
  `producto_id` bigint(20) NOT NULL,
  `carrito_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `items_pedido`
--

CREATE TABLE `items_pedido` (
  `id` bigint(20) NOT NULL,
  `kg` decimal(10,2) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `precio_kg` decimal(10,0) NOT NULL,
  `producto_id` bigint(20) NOT NULL,
  `pedido_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `items_pedido`
--

INSERT INTO `items_pedido` (`id`, `kg`, `nombre`, `precio_kg`, `producto_id`, `pedido_id`) VALUES
(1, 3.50, 'Salmón Premium', 12990, 1, 1),
(2, 12.00, 'Pulpo Cocido', 14990, 4, 2),
(3, 2.00, 'Camarón Pelado', 10990, 3, 3),
(4, 4.00, 'Filete de Reineta', 8990, 2, 4),
(5, 2.00, 'Merluza Austral', 6990, 5, 4),
(6, 1.50, 'Mix Mariscos', 11990, 6, 5),
(7, 2.00, 'Salmón Premium', 12990, 1, 6),
(8, 3.00, 'Merluza Austral', 6990, 5, 7),
(9, 2.50, 'Mix Mariscos', 11990, 6, 8),
(10, 2.00, 'Merluza Austral', 6990, 5, 9),
(11, 3.50, 'Filete de Reineta', 8990, 2, 9),
(12, 2.50, 'Camarón Pelado', 10990, 3, 10),
(13, 1.50, 'Mix Mariscos', 11990, 6, 10),
(14, 3.00, 'Salmón Premium', 12990, 1, 11),
(15, 1.50, 'Filete de Reineta', 8990, 2, 11),
(16, 2.50, 'Filete de Reineta', 8990, 2, 12),
(17, 1.00, 'Mix Mariscos', 11990, 6, 12),
(18, 4.00, 'Pulpo Cocido', 14990, 4, 13),
(19, 1.50, 'Salmón Premium', 12990, 1, 13),
(20, 1.50, 'Salmón Premium', 12990, 1, 14),
(21, 4.50, 'Pulpo Cocido', 14990, 4, 15),
(22, 1.00, 'Filete de Reineta', 8990, 2, 15),
(23, 2.50, 'Filete de Reineta', 8990, 2, 16),
(24, 4.50, 'Mix Mariscos', 11990, 6, 17),
(25, 1.00, 'Salmón Premium', 12990, 1, 17),
(26, 4.00, 'Mix Mariscos', 11990, 6, 18),
(27, 1.00, 'Filete de Reineta', 8990, 2, 18),
(28, 1.50, 'Mix Mariscos', 11990, 6, 19),
(29, 1.00, 'Merluza Austral', 6990, 5, 19),
(30, 3.50, 'Merluza Austral', 6990, 5, 20),
(31, 1.50, 'Mix Mariscos', 11990, 6, 20),
(32, 2.50, 'Filete de Reineta', 8990, 2, 21),
(33, 3.50, 'Camarón Pelado', 10990, 3, 22),
(34, 1.00, 'Pulpo Cocido', 14990, 4, 22),
(35, 3.00, 'Filete de Reineta', 8990, 2, 23),
(36, 2.00, 'Camarón Pelado', 10990, 3, 23),
(37, 2.50, 'Filete de Reineta', 8990, 2, 24),
(38, 4.50, 'Salmón Premium', 12990, 1, 25),
(39, 4.00, 'Mix Mariscos', 11990, 6, 26),
(40, 2.50, 'Filete de Reineta', 8990, 2, 26),
(41, 1.00, 'Camarón Pelado', 10990, 3, 27),
(42, 2.00, 'Merluza Austral', 6990, 5, 28),
(43, 1.00, 'Filete de Reineta', 8990, 2, 28),
(44, 3.50, 'Salmón Premium', 12990, 1, 29),
(45, 3.50, 'Camarón Pelado', 10990, 3, 29),
(46, 1.50, 'Filete de Reineta', 8990, 2, 30),
(47, 1.50, 'Pulpo Cocido', 14990, 4, 30),
(48, 4.00, 'Merluza Austral', 6990, 5, 31),
(49, 2.00, 'Salmón Premium', 12990, 1, 32),
(50, 4.00, 'Filete de Reineta', 8990, 2, 33),
(51, 2.00, 'Merluza Austral', 6990, 5, 33),
(52, 3.50, 'Camarón Pelado', 10990, 3, 34),
(53, 3.00, 'Filete de Reineta', 8990, 2, 35),
(54, 10.00, 'Camarón Pelado', 10990, 3, 36),
(55, 5.00, 'Salmón Premium', 12990, 1, 37),
(56, 1.00, 'Camarón Pelado', 10990, 3, 38),
(57, 1.00, 'Merluza Austral', 6990, 5, 38),
(58, 1.00, 'Salmón Premium', 12990, 1, 38),
(59, 3.00, 'Camarón Pelado', 10990, 3, 39),
(60, 1.00, 'Salmón Premium', 12990, 1, 39),
(61, 1.00, 'Camarón Pelado', 10990, 3, 40),
(62, 1.00, 'Salmón Premium', 12990, 1, 40),
(63, 2.00, 'Camarón Pelado', 10990, 3, 41),
(64, 5.00, 'Pulpo Cocido', 14990, 4, 42),
(65, 1.00, 'Camarón Pelado', 10990, 3, 42),
(66, 1.00, 'Camarón Pelado', 10990, 3, 43),
(67, 1.00, 'Filete de Reineta', 8990, 2, 43),
(68, 1.00, 'Merluza Austral', 6990, 5, 43),
(69, 1.00, 'Mix Mariscos', 11990, 6, 43),
(70, 1.00, 'Pulpo Cocido', 14990, 4, 43),
(71, 1.00, 'Salmón Premium', 12990, 1, 43);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notas_internas`
--

CREATE TABLE `notas_internas` (
  `id` bigint(20) NOT NULL,
  `autor_id` bigint(20) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `texto` varchar(500) NOT NULL,
  `pedido_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notas_internas`
--

INSERT INTO `notas_internas` (`id`, `autor_id`, `fecha`, `texto`, `pedido_id`) VALUES
(1, 1, '2026-11-09 16:10:25.000000', 'Asignado a Repartidor Demo', 39),
(2, 1, '2026-11-09 16:10:32.000000', 'Reasignado a Rodrigo Norte', 39),
(3, 1, '2026-11-09 16:13:48.000000', 'Reasignado a Repartidor Demo', 39),
(4, 1, '2026-11-09 16:34:59.000000', 'Asignado a Repartidor Demo', 41),
(5, 1, '2026-11-09 16:35:00.000000', 'Asignado a Repartidor Demo', 40),
(6, 1, '2026-11-12 15:44:15.000000', 'Asignado a Repartidor Demo', 38),
(7, 1, '2026-11-12 15:44:15.000000', 'Asignado a Repartidor Demo', 37),
(8, 1, '2026-11-12 15:44:30.000000', 'Asignado a Repartidor Demo', 1),
(9, 1, '2026-11-12 15:44:31.000000', 'Asignado a Repartidor Demo', 2),
(10, 1, '2026-11-12 15:44:32.000000', 'Asignado a Repartidor Demo', 3),
(11, 1, '2026-11-12 15:44:32.000000', 'Asignado a Repartidor Demo', 4),
(12, 1, '2026-11-12 15:44:33.000000', 'Asignado a Repartidor Demo', 7),
(13, 1, '2026-11-12 15:51:30.000000', 'Asignado a Repartidor Demo', 42);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id` bigint(20) NOT NULL,
  `actualizado_en` datetime(6) DEFAULT NULL,
  `cliente_id` bigint(20) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `codigo_cupon` varchar(16) DEFAULT NULL,
  `comentario` varchar(300) DEFAULT NULL,
  `comuna` varchar(60) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `descuento` decimal(12,0) NOT NULL,
  `direccion` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `envio` decimal(10,0) NOT NULL,
  `estado` enum('CANCELADO','ENTREGADO','ENVIADO','EN_PREPARACION','PAGADO','PENDIENTE_PAGO','REEMBOLSADO') NOT NULL,
  `fecha_entrega` date NOT NULL,
  `horario` varchar(20) NOT NULL,
  `metodo_pago` enum('CONTRA_ENTREGA','TARJETA','TRANSFERENCIA','WEBPAY') NOT NULL,
  `nombre_cliente` varchar(80) NOT NULL,
  `pago_id` bigint(20) DEFAULT NULL,
  `referencia` varchar(120) DEFAULT NULL,
  `subtotal` decimal(12,0) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `total` decimal(12,0) NOT NULL,
  `version` bigint(20) DEFAULT NULL,
  `asignado_en` datetime(6) DEFAULT NULL,
  `repartidor_id` bigint(20) DEFAULT NULL,
  `repartidor_nombre` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id`, `actualizado_en`, `cliente_id`, `codigo`, `codigo_cupon`, `comentario`, `comuna`, `creado_en`, `descuento`, `direccion`, `email`, `envio`, `estado`, `fecha_entrega`, `horario`, `metodo_pago`, `nombre_cliente`, `pago_id`, `referencia`, `subtotal`, `telefono`, `total`, `version`, `asignado_en`, `repartidor_id`, `repartidor_nombre`) VALUES
(1, '2026-11-12 15:44:31.000000', 1, 'BP-100001', NULL, NULL, 'Concepción', '2026-10-19 11:00:00.000000', 0, 'O\'Higgins 1234', 'cliente@bocado.cl', 2990, 'ENVIADO', '2026-10-19', '09:00 - 12:00', 'WEBPAY', 'Cliente Demo', NULL, 'Tocar timbre 3B', 45465, '+56 9 5555 1000', 48455, 3, '2026-11-12 15:44:30.000000', 5, 'Repartidor Demo'),
(2, '2026-11-12 15:44:31.000000', 5, 'BP-100002', NULL, NULL, 'Chiguayante', '2026-10-19 11:10:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENVIADO', '2026-10-19', '12:00 - 15:00', 'CONTRA_ENTREGA', 'Restaurante Mar Azul (B2B)', NULL, 'Entrada de proveedores, portón azul', 179880, '+56 9 5555 1000', 183370, 2, '2026-11-12 15:44:31.000000', 5, 'Repartidor Demo'),
(3, '2026-11-12 15:44:32.000000', 1, 'BP-100003', NULL, NULL, 'Tomé', '2026-10-19 11:20:00.000000', 0, 'Ejército 88', 'cliente@bocado.cl', 4490, 'ENVIADO', '2026-10-19', '15:00 - 18:00', 'WEBPAY', 'Cliente Demo', NULL, 'Dejar en conserjería', 21980, '+56 9 5555 1000', 26470, 3, '2026-11-12 15:44:32.000000', 5, 'Repartidor Demo'),
(4, '2026-11-12 15:44:32.000000', 3, 'BP-100004', NULL, NULL, 'Concepción', '2026-10-19 11:30:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'EN_PREPARACION', '2026-10-20', '09:00 - 12:00', 'TRANSFERENCIA', 'Pedro Araya', NULL, NULL, 49940, '+56 9 5555 1000', 52930, 2, '2026-11-12 15:44:32.000000', 5, 'Repartidor Demo'),
(5, '2026-10-19 15:40:50.000000', 2, 'BP-100005', NULL, NULL, 'Chiguayante', '2026-10-19 15:05:07.000000', 0, 'Los Aromos 321', 'maria.soto@correo.cl', 3490, 'CANCELADO', '2026-10-20', '12:00 - 15:00', 'WEBPAY', 'María Soto', NULL, NULL, 17985, '+56 9 5555 1000', 21475, 2, NULL, NULL, NULL),
(6, '2026-10-19 11:40:00.000000', 4, 'BP-100006', NULL, NULL, 'Tomé', '2026-10-19 11:40:00.000000', 0, 'Sotomayor 45', 'camila.rojas@correo.cl', 4490, 'ENTREGADO', '2026-10-19', '09:00 - 12:00', 'CONTRA_ENTREGA', 'Camila Rojas', NULL, NULL, 25980, '+56 9 5555 1000', 30470, 1, NULL, NULL, NULL),
(7, '2026-11-12 15:44:33.000000', 6, 'BP-100007', NULL, NULL, 'Penco', '2026-10-19 11:50:00.000000', 0, 'Costanera 12', 'compras@elfaro.cl', 4490, 'ENVIADO', '2026-10-19', '12:00 - 15:00', 'WEBPAY', 'Cevichería El Faro', NULL, NULL, 20970, '+56 9 5555 1000', 25460, 3, '2026-11-12 15:44:33.000000', 5, 'Repartidor Demo'),
(8, '2026-09-11 19:41:00.000000', 3, 'BP-100008', NULL, NULL, 'Concepción', '2026-09-11 19:41:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'ENTREGADO', '2026-09-12', '15:00 - 18:00', 'TARJETA', 'Pedro Araya', NULL, NULL, 29975, '+56 9 5555 1000', 32965, 1, NULL, NULL, NULL),
(9, '2026-09-11 21:03:00.000000', 2, 'BP-100009', NULL, NULL, 'Chiguayante', '2026-09-11 21:03:00.000000', 0, 'Los Aromos 321', 'maria.soto@correo.cl', 3490, 'ENTREGADO', '2026-09-12', '09:00 - 12:00', 'CONTRA_ENTREGA', 'María Soto', NULL, NULL, 45445, '+56 9 5555 1000', 48935, 1, NULL, NULL, NULL),
(10, '2026-09-14 21:11:00.000000', 3, 'BP-100010', NULL, NULL, 'Concepción', '2026-09-14 21:11:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'ENTREGADO', '2026-09-15', '09:00 - 12:00', 'TARJETA', 'Pedro Araya', NULL, NULL, 45460, '+56 9 5555 1000', 48450, 1, NULL, NULL, NULL),
(11, '2026-09-15 14:22:00.000000', 2, 'BP-100011', NULL, NULL, 'Chiguayante', '2026-09-15 14:22:00.000000', 0, 'Los Aromos 321', 'maria.soto@correo.cl', 3490, 'ENTREGADO', '2026-09-16', '09:00 - 12:00', 'TARJETA', 'María Soto', NULL, NULL, 52455, '+56 9 5555 1000', 55945, 1, NULL, NULL, NULL),
(12, '2026-09-16 19:36:00.000000', 6, 'BP-100012', NULL, NULL, 'Penco', '2026-09-16 19:36:00.000000', 0, 'Costanera 12', 'compras@elfaro.cl', 4490, 'ENTREGADO', '2026-09-17', '09:00 - 12:00', 'WEBPAY', 'Cevichería El Faro', NULL, NULL, 34465, '+56 9 5555 1000', 38955, 1, NULL, NULL, NULL),
(13, '2026-09-18 21:42:00.000000', 3, 'BP-100013', NULL, NULL, 'Concepción', '2026-09-18 21:42:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'ENTREGADO', '2026-09-19', '09:00 - 12:00', 'TRANSFERENCIA', 'Pedro Araya', NULL, NULL, 79445, '+56 9 5555 1000', 82435, 1, NULL, NULL, NULL),
(14, '2026-09-19 16:55:00.000000', 3, 'BP-100014', NULL, NULL, 'Concepción', '2026-09-19 16:55:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'ENTREGADO', '2026-09-20', '15:00 - 18:00', 'CONTRA_ENTREGA', 'Pedro Araya', NULL, NULL, 19485, '+56 9 5555 1000', 22475, 1, NULL, NULL, NULL),
(15, '2026-09-22 13:44:00.000000', 5, 'BP-100015', NULL, NULL, 'Chiguayante', '2026-09-22 13:44:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'CANCELADO', '2026-09-23', '09:00 - 12:00', 'WEBPAY', 'Restaurante Mar Azul (B2B)', NULL, NULL, 76445, '+56 9 5555 1000', 79935, 1, NULL, NULL, NULL),
(16, '2026-09-24 16:42:00.000000', 4, 'BP-100016', NULL, NULL, 'Tomé', '2026-09-24 16:42:00.000000', 0, 'Sotomayor 45', 'camila.rojas@correo.cl', 4490, 'ENTREGADO', '2026-09-25', '15:00 - 18:00', 'TARJETA', 'Camila Rojas', NULL, NULL, 22475, '+56 9 5555 1000', 26965, 1, NULL, NULL, NULL),
(17, '2026-09-27 17:42:00.000000', 3, 'BP-100017', NULL, NULL, 'Concepción', '2026-09-27 17:42:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'CANCELADO', '2026-09-28', '09:00 - 12:00', 'TARJETA', 'Pedro Araya', NULL, NULL, 66945, '+56 9 5555 1000', 69935, 1, NULL, NULL, NULL),
(18, '2026-09-27 14:30:00.000000', 5, 'BP-100018', NULL, NULL, 'Chiguayante', '2026-09-27 14:30:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-09-28', '09:00 - 12:00', 'TARJETA', 'Restaurante Mar Azul (B2B)', NULL, NULL, 56950, '+56 9 5555 1000', 60440, 1, NULL, NULL, NULL),
(19, '2026-09-28 13:24:00.000000', 2, 'BP-100019', NULL, NULL, 'Chiguayante', '2026-09-28 13:24:00.000000', 0, 'Los Aromos 321', 'maria.soto@correo.cl', 3490, 'ENTREGADO', '2026-09-29', '09:00 - 12:00', 'WEBPAY', 'María Soto', NULL, NULL, 24975, '+56 9 5555 1000', 28465, 1, NULL, NULL, NULL),
(20, '2026-09-28 12:31:00.000000', 5, 'BP-100020', NULL, NULL, 'Chiguayante', '2026-09-28 12:31:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-09-29', '09:00 - 12:00', 'TARJETA', 'Restaurante Mar Azul (B2B)', NULL, NULL, 42450, '+56 9 5555 1000', 45940, 1, NULL, NULL, NULL),
(21, '2026-09-29 14:15:00.000000', 2, 'BP-100021', NULL, NULL, 'Chiguayante', '2026-09-29 14:15:00.000000', 0, 'Los Aromos 321', 'maria.soto@correo.cl', 3490, 'ENTREGADO', '2026-09-30', '15:00 - 18:00', 'WEBPAY', 'María Soto', NULL, NULL, 22475, '+56 9 5555 1000', 25965, 1, NULL, NULL, NULL),
(22, '2026-10-02 12:54:00.000000', 5, 'BP-100022', NULL, NULL, 'Chiguayante', '2026-10-02 12:54:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-10-03', '09:00 - 12:00', 'WEBPAY', 'Restaurante Mar Azul (B2B)', NULL, NULL, 53455, '+56 9 5555 1000', 56945, 1, NULL, NULL, NULL),
(23, '2026-10-04 18:30:00.000000', 5, 'BP-100023', NULL, NULL, 'Chiguayante', '2026-10-04 18:30:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-10-05', '09:00 - 12:00', 'TARJETA', 'Restaurante Mar Azul (B2B)', NULL, NULL, 48950, '+56 9 5555 1000', 52440, 1, NULL, NULL, NULL),
(24, '2026-10-07 20:23:00.000000', 5, 'BP-100024', NULL, NULL, 'Chiguayante', '2026-10-07 20:23:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-10-08', '15:00 - 18:00', 'CONTRA_ENTREGA', 'Restaurante Mar Azul (B2B)', NULL, NULL, 22475, '+56 9 5555 1000', 25965, 1, NULL, NULL, NULL),
(25, '2026-10-07 12:42:00.000000', 3, 'BP-100025', NULL, NULL, 'Concepción', '2026-10-07 12:42:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'ENTREGADO', '2026-10-08', '15:00 - 18:00', 'TARJETA', 'Pedro Araya', NULL, NULL, 58455, '+56 9 5555 1000', 61445, 1, NULL, NULL, NULL),
(26, '2026-10-08 13:39:00.000000', 4, 'BP-100026', NULL, NULL, 'Tomé', '2026-10-08 13:39:00.000000', 0, 'Sotomayor 45', 'camila.rojas@correo.cl', 4490, 'ENTREGADO', '2026-10-09', '09:00 - 12:00', 'TARJETA', 'Camila Rojas', NULL, NULL, 70435, '+56 9 5555 1000', 74925, 1, NULL, NULL, NULL),
(27, '2026-10-11 16:53:00.000000', 5, 'BP-100027', NULL, NULL, 'Chiguayante', '2026-10-11 16:53:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-10-12', '15:00 - 18:00', 'WEBPAY', 'Restaurante Mar Azul (B2B)', NULL, NULL, 10990, '+56 9 5555 1000', 14480, 1, NULL, NULL, NULL),
(28, '2026-10-12 19:34:00.000000', 5, 'BP-100028', NULL, NULL, 'Chiguayante', '2026-10-12 19:34:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-10-13', '09:00 - 12:00', 'WEBPAY', 'Restaurante Mar Azul (B2B)', NULL, NULL, 22970, '+56 9 5555 1000', 26460, 1, NULL, NULL, NULL),
(29, '2026-10-12 21:31:00.000000', 2, 'BP-100029', NULL, NULL, 'Chiguayante', '2026-10-12 21:31:00.000000', 0, 'Los Aromos 321', 'maria.soto@correo.cl', 3490, 'CANCELADO', '2026-10-13', '09:00 - 12:00', 'CONTRA_ENTREGA', 'María Soto', NULL, NULL, 83930, '+56 9 5555 1000', 87420, 1, NULL, NULL, NULL),
(30, '2026-10-14 12:52:00.000000', 2, 'BP-100030', NULL, NULL, 'Chiguayante', '2026-10-14 12:52:00.000000', 0, 'Los Aromos 321', 'maria.soto@correo.cl', 3490, 'ENTREGADO', '2026-10-15', '09:00 - 12:00', 'CONTRA_ENTREGA', 'María Soto', NULL, NULL, 35970, '+56 9 5555 1000', 39460, 1, NULL, NULL, NULL),
(31, '2026-10-14 20:16:00.000000', 5, 'BP-100031', NULL, NULL, 'Chiguayante', '2026-10-14 20:16:00.000000', 0, 'Los Carrera 455', 'ventas@marazul.cl', 3490, 'ENTREGADO', '2026-10-15', '15:00 - 18:00', 'CONTRA_ENTREGA', 'Restaurante Mar Azul (B2B)', NULL, NULL, 27960, '+56 9 5555 1000', 31450, 1, NULL, NULL, NULL),
(32, '2026-10-15 14:25:00.000000', 1, 'BP-100032', NULL, NULL, 'Concepción', '2026-10-15 14:25:00.000000', 0, 'O\'Higgins 1234', 'cliente@bocado.cl', 2990, 'ENTREGADO', '2026-10-16', '15:00 - 18:00', 'WEBPAY', 'Cliente Demo', NULL, NULL, 25980, '+56 9 5555 1000', 28970, 1, NULL, NULL, NULL),
(33, '2026-10-16 18:32:00.000000', 3, 'BP-100033', NULL, NULL, 'Concepción', '2026-10-16 18:32:00.000000', 0, 'Av. Collao 1550', 'pedro.araya@correo.cl', 2990, 'ENTREGADO', '2026-10-17', '09:00 - 12:00', 'WEBPAY', 'Pedro Araya', NULL, NULL, 49940, '+56 9 5555 1000', 52930, 1, NULL, NULL, NULL),
(34, '2026-10-17 17:02:00.000000', 1, 'BP-100034', NULL, NULL, 'Concepción', '2026-10-17 17:02:00.000000', 0, 'O\'Higgins 1234', 'cliente@bocado.cl', 2990, 'ENTREGADO', '2026-10-18', '15:00 - 18:00', 'WEBPAY', 'Cliente Demo', NULL, NULL, 38465, '+56 9 5555 1000', 41455, 1, NULL, NULL, NULL),
(35, '2026-10-18 15:51:00.000000', 6, 'BP-100035', NULL, NULL, 'Penco', '2026-10-18 15:51:00.000000', 0, 'Costanera 12', 'compras@elfaro.cl', 4490, 'ENTREGADO', '2026-10-19', '15:00 - 18:00', 'CONTRA_ENTREGA', 'Cevichería El Faro', NULL, NULL, 26970, '+56 9 5555 1000', 31460, 1, NULL, NULL, NULL),
(36, '2026-11-07 22:25:34.000000', 1, 'BP-100036', 'POLAR5000', 'Nuevo PEDIO PA TOMEE', 'Tomé', '2026-11-07 22:24:24.000000', 5000, 'O\'Higgins 1234', 'cliente@bocado.cl', 4490, 'REEMBOLSADO', '2026-11-08', '12:00 - 15:00', 'CONTRA_ENTREGA', 'Cliente Demo', 7, 'Tocar timbre 3B', 109900, '+56 9 4444 4444', 109390, 5, NULL, NULL, NULL),
(37, '2026-11-12 15:44:15.000000', 1, 'BP-100037', 'BIENVENIDA10', 'Chupalo', 'Tomé', '2026-11-07 22:28:01.000000', 6495, 'O\'Higgins 1234', 'cliente@bocado.cl', 4490, 'EN_PREPARACION', '2026-11-08', '09:00 - 12:00', 'TRANSFERENCIA', 'Jordan', NULL, 'Tocar timbre 79', 64950, '+56 9 4444 4444', 62945, 3, '2026-11-12 15:44:15.000000', 5, 'Repartidor Demo'),
(38, '2026-11-12 16:29:23.000000', 1, 'BP-100038', 'PONGAMEUN7', 'Entraga en la casa azul', 'Concepción', '2026-11-07 22:57:25.000000', 15485, 'O\'Higgins 1234', 'cliente@bocado.cl', 2990, 'ENVIADO', '2026-11-12', '15:00 - 18:00', 'CONTRA_ENTREGA', 'ALEJANDRO', 9, 'CASA 23', 30970, '+56 9 4444 4444', 18475, 4, '2026-11-12 15:44:15.000000', 5, 'Repartidor Demo'),
(39, '2026-11-09 16:13:48.000000', 1, 'BP-100039', NULL, 'hhh', 'Concepción', '2026-11-09 16:09:36.000000', 0, 'O\'Higgins 1234', 'cliente@bocado.cl', 2990, 'EN_PREPARACION', '2026-11-11', '15:00 - 18:00', 'CONTRA_ENTREGA', 'Cliente Demo', 10, 'Tocar timbre 3B', 45960, '+56 9 4444 4444', 48950, 5, '2026-11-09 16:13:48.000000', 5, 'Repartidor Demo'),
(40, '2026-11-09 16:35:00.000000', 8, 'BP-100040', NULL, 'entragar al lado del necgocio', 'Tomé', '2026-11-09 16:17:43.000000', 0, 'cocholgue', 'damian@bocado.cl', 4490, 'EN_PREPARACION', '2026-11-11', '12:00 - 15:00', 'TRANSFERENCIA', 'Damian Gonzalez', NULL, 'Proviciones El Manutara', 23980, '+56 9 4444 4444', 28470, 3, '2026-11-09 16:35:00.000000', 5, 'Repartidor Demo'),
(41, '2026-11-09 16:34:59.000000', 1, 'BP-100041', NULL, NULL, 'Concepción', '2026-11-09 16:34:24.000000', 0, 'O\'Higgins 1234', 'cliente@bocado.cl', 2990, 'EN_PREPARACION', '2026-11-10', '09:00 - 12:00', 'CONTRA_ENTREGA', 'Al', 12, 'Tocar timbre 3B', 21980, '+56 9 4444 4444', 24970, 3, '2026-11-09 16:34:59.000000', 5, 'Repartidor Demo'),
(42, '2026-11-12 15:51:30.000000', 9, 'BP-100042', 'LOQUIEROPROFE', 'Pago en efectivo', 'Tomé', '2026-11-12 15:50:55.000000', 42970, 'Cocholgüe', 'damian@dami.cl', 4490, 'EN_PREPARACION', '2026-11-13', '15:00 - 18:00', 'CONTRA_ENTREGA', 'Damian Gonzalez', 13, 'Proviciones El Manutara', 85940, '+56936463629', 47460, 3, '2026-11-12 15:51:30.000000', 5, 'Repartidor Demo'),
(43, '2026-11-12 16:59:03.000000', 10, 'BP-100043', NULL, NULL, 'Penco', '2026-11-12 16:59:03.000000', 0, 'Camelot', 'artoria@arto.cl', 4490, 'PAGADO', '2026-11-13', '09:00 - 12:00', 'WEBPAY', 'Artoria Pendragon', 14, 'Castillo blanco', 66940, '928765893', 71430, 2, NULL, NULL, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKf7xpwf4434eyfx1p8po60nqg2` (`cliente_id`),
  ADD UNIQUE KEY `UK89q840f3v7mp92n1qordo65ba` (`sesion_anonima_id`);

--
-- Indices de la tabla `historial_estados`
--
ALTER TABLE `historial_estados`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKhnmdeqy0wcrrgi8cqpoxoyetm` (`pedido_id`);

--
-- Indices de la tabla `items_carrito`
--
ALTER TABLE `items_carrito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK9qal2jfqtv8ek5uelns6o4cn1` (`carrito_id`);

--
-- Indices de la tabla `items_pedido`
--
ALTER TABLE `items_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKhshdf36fo6kflmxhom10pbn39` (`pedido_id`);

--
-- Indices de la tabla `notas_internas`
--
ALTER TABLE `notas_internas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKbnpxifp1qx0iipj5i4v2bkiap` (`pedido_id`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKopykg0avndf87lga45wx7l02v` (`codigo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carritos`
--
ALTER TABLE `carritos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `historial_estados`
--
ALTER TABLE `historial_estados`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;

--
-- AUTO_INCREMENT de la tabla `items_carrito`
--
ALTER TABLE `items_carrito`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `items_pedido`
--
ALTER TABLE `items_pedido`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT de la tabla `notas_internas`
--
ALTER TABLE `notas_internas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `historial_estados`
--
ALTER TABLE `historial_estados`
  ADD CONSTRAINT `FKhnmdeqy0wcrrgi8cqpoxoyetm` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`);

--
-- Filtros para la tabla `items_carrito`
--
ALTER TABLE `items_carrito`
  ADD CONSTRAINT `FK9qal2jfqtv8ek5uelns6o4cn1` FOREIGN KEY (`carrito_id`) REFERENCES `carritos` (`id`);

--
-- Filtros para la tabla `items_pedido`
--
ALTER TABLE `items_pedido`
  ADD CONSTRAINT `FKhshdf36fo6kflmxhom10pbn39` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`);

--
-- Filtros para la tabla `notas_internas`
--
ALTER TABLE `notas_internas`
  ADD CONSTRAINT `FKbnpxifp1qx0iipj5i4v2bkiap` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`);
--
-- Base de datos: `bocado_reparto`
--
CREATE DATABASE IF NOT EXISTS `bocado_reparto` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_reparto`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificaciones_repartidor`
--

CREATE TABLE `calificaciones_repartidor` (
  `id` bigint(20) NOT NULL,
  `cliente_id` bigint(20) DEFAULT NULL,
  `entrega_id` bigint(20) NOT NULL,
  `estrellas` int(11) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `repartidor_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cierres_caja`
--

CREATE TABLE `cierres_caja` (
  `id` bigint(20) NOT NULL,
  `creado_en` datetime(6) DEFAULT NULL,
  `diferencia` decimal(12,0) NOT NULL,
  `efectivo_esperado` decimal(12,0) NOT NULL,
  `efectivo_rendido` decimal(12,0) NOT NULL,
  `entregas` int(11) NOT NULL,
  `fallidas` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `pos` decimal(12,0) NOT NULL,
  `repartidor_id` bigint(20) NOT NULL,
  `transferencia` decimal(12,0) NOT NULL,
  `turno_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cierres_caja`
--

INSERT INTO `cierres_caja` (`id`, `creado_en`, `diferencia`, `efectivo_esperado`, `efectivo_rendido`, `entregas`, `fallidas`, `fecha`, `pos`, `repartidor_id`, `transferencia`, `turno_id`) VALUES
(1, '2026-11-12 16:29:09.000000', 400, 0, 400, 0, 0, '2026-10-19', 0, 5, 0, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entregas`
--

CREATE TABLE `entregas` (
  `id` bigint(20) NOT NULL,
  `comentario` varchar(300) DEFAULT NULL,
  `estado` enum('ENTREGADA','EN_CURSO','FALLIDA') NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `parada_id` bigint(20) DEFAULT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `recibido_por` varchar(80) DEFAULT NULL,
  `repartidor_id` bigint(20) NOT NULL,
  `temp_entrega` double DEFAULT NULL,
  `turno_id` bigint(20) DEFAULT NULL,
  `evidencia_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entregas`
--

INSERT INTO `entregas` (`id`, `comentario`, `estado`, `fecha`, `parada_id`, `pedido_id`, `recibido_por`, `repartidor_id`, `temp_entrega`, `turno_id`, `evidencia_id`) VALUES
(1, NULL, 'ENTREGADA', '2026-10-19 13:35:49.000000', NULL, 6, 'Camila Rojas', 6, -16, NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evidencias_entrega`
--

CREATE TABLE `evidencias_entrega` (
  `id` bigint(20) NOT NULL,
  `firma_url` longtext DEFAULT NULL,
  `foto_url` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evidencias_entrega`
--

INSERT INTO `evidencias_entrega` (`id`, `firma_url`, `foto_url`) VALUES
(1, 'firma-demo', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidencias`
--

CREATE TABLE `incidencias` (
  `id` bigint(20) NOT NULL,
  `entrega_id` bigint(20) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `nota` varchar(300) DEFAULT NULL,
  `pedido_id` bigint(20) DEFAULT NULL,
  `reportada_por_id` bigint(20) NOT NULL,
  `tipo` enum('CLIENTE_AUSENTE','DIRECCION_INCORRECTA','OTRO','RECHAZO_PRODUCTO') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `repartidores`
--

CREATE TABLE `repartidores` (
  `id` bigint(20) NOT NULL,
  `calificacion_prom` double NOT NULL,
  `disponibilidad` enum('DISPONIBLE','EN_RUTA','FUERA_SERVICIO') NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `nombre` varchar(80) NOT NULL,
  `rut` varchar(12) DEFAULT NULL,
  `sonido` bit(1) NOT NULL,
  `vibracion` bit(1) NOT NULL,
  `votos` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `repartidores`
--

INSERT INTO `repartidores` (`id`, `calificacion_prom`, `disponibilidad`, `email`, `nombre`, `rut`, `sonido`, `vibracion`, `votos`) VALUES
(5, 4.8, 'EN_RUTA', 'reparto@bocado.cl', 'Repartidor Demo', '12345678-5', b'1', b'1', 31),
(6, 4.6, 'EN_RUTA', 'reparto2@bocado.cl', 'Rodrigo Norte', '13456789-9', b'1', b'0', 18);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `turnos`
--

CREATE TABLE `turnos` (
  `id` bigint(20) NOT NULL,
  `alerta_temperatura` bit(1) NOT NULL,
  `fin` datetime(6) DEFAULT NULL,
  `inicio` datetime(6) NOT NULL,
  `repartidor_id` bigint(20) NOT NULL,
  `ruta_id` bigint(20) DEFAULT NULL,
  `temp_caja_inicial` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `turnos`
--

INSERT INTO `turnos` (`id`, `alerta_temperatura`, `fin`, `inicio`, `repartidor_id`, `ruta_id`, `temp_caja_inicial`) VALUES
(1, b'0', '2026-11-12 16:29:09.000000', '2026-10-19 14:05:49.000000', 5, 1, -18),
(2, b'0', NULL, '2026-11-07 23:00:42.000000', 6, NULL, -18),
(3, b'0', NULL, '2026-11-12 16:29:22.000000', 5, 6, -18);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `calificaciones_repartidor`
--
ALTER TABLE `calificaciones_repartidor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKcknhnuie1jcyxggffidglarnn` (`entrega_id`);

--
-- Indices de la tabla `cierres_caja`
--
ALTER TABLE `cierres_caja`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKim0xnn7wbkfmug4jp8p4l7e7i` (`turno_id`);

--
-- Indices de la tabla `entregas`
--
ALTER TABLE `entregas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKnrg5j47vdx7v0mao7rl3prhpv` (`evidencia_id`);

--
-- Indices de la tabla `evidencias_entrega`
--
ALTER TABLE `evidencias_entrega`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `repartidores`
--
ALTER TABLE `repartidores`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `calificaciones_repartidor`
--
ALTER TABLE `calificaciones_repartidor`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cierres_caja`
--
ALTER TABLE `cierres_caja`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `entregas`
--
ALTER TABLE `entregas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `evidencias_entrega`
--
ALTER TABLE `evidencias_entrega`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `turnos`
--
ALTER TABLE `turnos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `entregas`
--
ALTER TABLE `entregas`
  ADD CONSTRAINT `FKd6e1pfa1pt6c4yfjouxesx0pt` FOREIGN KEY (`evidencia_id`) REFERENCES `evidencias_entrega` (`id`);
--
-- Base de datos: `bocado_reportes`
--
CREATE DATABASE IF NOT EXISTS `bocado_reportes` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_reportes`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `kpis_periodo`
--

CREATE TABLE `kpis_periodo` (
  `id` bigint(20) NOT NULL,
  `calculado_en` datetime(6) NOT NULL,
  `conversion` decimal(6,2) NOT NULL,
  `desde` date NOT NULL,
  `hasta` date NOT NULL,
  `ordenes` int(11) NOT NULL,
  `periodo` enum('HOY','MES_ACTUAL','SIETE_DIAS','TREINTA_DIAS') NOT NULL,
  `ticket_promedio` decimal(12,0) NOT NULL,
  `ventas_brutas` decimal(14,0) NOT NULL,
  `ventas_netas` decimal(14,0) NOT NULL,
  `visitas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `visitas_diarias`
--

CREATE TABLE `visitas_diarias` (
  `fecha` date NOT NULL,
  `visitas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `visitas_diarias`
--

INSERT INTO `visitas_diarias` (`fecha`, `visitas`) VALUES
('2026-08-10', 72),
('2026-08-11', 59),
('2026-08-12', 83),
('2026-08-13', 79),
('2026-08-14', 56),
('2026-08-15', 46),
('2026-08-16', 55),
('2026-08-17', 68),
('2026-08-18', 76),
('2026-08-19', 68),
('2026-08-20', 76),
('2026-08-21', 67),
('2026-08-22', 68),
('2026-08-23', 64),
('2026-08-24', 66),
('2026-08-25', 52),
('2026-08-26', 82),
('2026-08-27', 49),
('2026-08-28', 46),
('2026-08-29', 66),
('2026-08-30', 86),
('2026-08-31', 78),
('2026-09-01', 60),
('2026-09-02', 77),
('2026-09-03', 53),
('2026-09-04', 66),
('2026-09-05', 48),
('2026-09-06', 55),
('2026-09-07', 70),
('2026-09-08', 92),
('2026-09-09', 68),
('2026-09-10', 72),
('2026-09-11', 82),
('2026-09-12', 46),
('2026-09-13', 88),
('2026-09-14', 81),
('2026-09-15', 56),
('2026-09-16', 45),
('2026-09-17', 68),
('2026-09-18', 86),
('2026-09-19', 49),
('2026-09-20', 85),
('2026-09-21', 58),
('2026-09-22', 92),
('2026-09-23', 75),
('2026-09-24', 72),
('2026-09-25', 82),
('2026-09-26', 81),
('2026-09-27', 84),
('2026-09-28', 66),
('2026-09-29', 93),
('2026-09-30', 52),
('2026-10-01', 56),
('2026-10-02', 66),
('2026-10-03', 86),
('2026-10-04', 79),
('2026-10-05', 66),
('2026-10-06', 67),
('2026-10-07', 86),
('2026-10-08', 92),
('2026-10-09', 63),
('2026-10-10', 60),
('2026-10-11', 74),
('2026-10-12', 61),
('2026-10-13', 64),
('2026-10-14', 47),
('2026-10-15', 48),
('2026-10-16', 62),
('2026-10-17', 45),
('2026-10-18', 85),
('2026-10-19', 30),
('2026-11-07', 6),
('2026-11-09', 7),
('2026-11-12', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `kpis_periodo`
--
ALTER TABLE `kpis_periodo`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `visitas_diarias`
--
ALTER TABLE `visitas_diarias`
  ADD PRIMARY KEY (`fecha`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `kpis_periodo`
--
ALTER TABLE `kpis_periodo`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;
--
-- Base de datos: `bocado_rutas`
--
CREATE DATABASE IF NOT EXISTS `bocado_rutas` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bocado_rutas`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paradas_ruta`
--

CREATE TABLE `paradas_ruta` (
  `id` bigint(20) NOT NULL,
  `cerrada_en` datetime(6) DEFAULT NULL,
  `cliente` varchar(80) DEFAULT NULL,
  `cobrar_al_entregar` bit(1) NOT NULL,
  `codigo_pedido` varchar(20) DEFAULT NULL,
  `comuna` varchar(60) NOT NULL,
  `direccion` varchar(100) NOT NULL,
  `estado` enum('ENTREGADA','FALLIDA','PENDIENTE') NOT NULL,
  `horario` varchar(20) DEFAULT NULL,
  `montoacobrar` decimal(12,0) DEFAULT NULL,
  `motivo_falla` varchar(200) DEFAULT NULL,
  `orden` int(11) NOT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `referencia` varchar(120) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `ruta_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `paradas_ruta`
--

INSERT INTO `paradas_ruta` (`id`, `cerrada_en`, `cliente`, `cobrar_al_entregar`, `codigo_pedido`, `comuna`, `direccion`, `estado`, `horario`, `montoacobrar`, `motivo_falla`, `orden`, `pedido_id`, `referencia`, `telefono`, `ruta_id`) VALUES
(1, NULL, 'Cliente Demo', b'0', 'BP-100001', 'Concepción', 'O\'Higgins 1234', 'PENDIENTE', '09:00 - 12:00', NULL, NULL, 1, 1, 'Tocar timbre 3B', NULL, 1),
(2, NULL, 'Restaurante Mar Azul (B2B)', b'1', 'BP-100002', 'Chiguayante', 'Los Carrera 455', 'PENDIENTE', '12:00 - 15:00', 183370, NULL, 2, 2, 'Entrada de proveedores, portón azul', NULL, 1),
(5, '2026-10-19 13:37:31.000000', 'Camila Rojas', b'0', 'BP-100006', 'Tomé', 'Sotomayor 45', 'ENTREGADA', '09:00 - 12:00', NULL, NULL, 1, 6, NULL, NULL, 2),
(8, NULL, 'Cliente Demo', b'1', 'BP-100039', 'Concepción', 'O\'Higgins 1234', 'PENDIENTE', '15:00 - 18:00', 48950, NULL, 1, 39, 'Tocar timbre 3B', '+56 9 4444 4444', 3),
(9, NULL, 'Al', b'1', 'BP-100041', 'Concepción', 'O\'Higgins 1234', 'PENDIENTE', '09:00 - 12:00', 24970, NULL, 1, 41, 'Tocar timbre 3B', '+56 9 4444 4444', 5),
(10, NULL, 'Damian Gonzalez', b'0', 'BP-100040', 'Tomé', 'cocholgue', 'PENDIENTE', '12:00 - 15:00', NULL, NULL, 2, 40, 'Proviciones El Manutara', '+56 9 4444 4444', 3),
(11, NULL, 'ALEJANDRO', b'1', 'BP-100038', 'Concepción', 'O\'Higgins 1234', 'PENDIENTE', '15:00 - 18:00', 18475, NULL, 1, 38, 'CASA 23', '+56 9 4444 4444', 6),
(12, NULL, 'Jordan', b'0', 'BP-100037', 'Tomé', 'O\'Higgins 1234', 'PENDIENTE', '09:00 - 12:00', NULL, NULL, 1, 37, 'Tocar timbre 79', '+56 9 4444 4444', 7),
(13, NULL, 'Cliente Demo', b'0', 'BP-100003', 'Tomé', 'Ejército 88', 'PENDIENTE', '15:00 - 18:00', NULL, NULL, 4, 3, 'Dejar en conserjería', '+56 9 5555 1000', 1),
(14, NULL, 'Pedro Araya', b'0', 'BP-100004', 'Concepción', 'Av. Collao 1550', 'PENDIENTE', '09:00 - 12:00', NULL, NULL, 1, 4, NULL, '+56 9 5555 1000', 8),
(15, NULL, 'Cevichería El Faro', b'0', 'BP-100007', 'Penco', 'Costanera 12', 'PENDIENTE', '12:00 - 15:00', NULL, NULL, 3, 7, NULL, '+56 9 5555 1000', 1),
(16, NULL, 'Damian Gonzalez', b'1', 'BP-100042', 'Tomé', 'Cocholgüe', 'PENDIENTE', '15:00 - 18:00', 47460, NULL, 1, 42, 'Proviciones El Manutara', '+56936463629', 9);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas`
--

CREATE TABLE `rutas` (
  `id` bigint(20) NOT NULL,
  `codigo` varchar(12) NOT NULL,
  `estado` enum('CANCELADA','EN_CURSO','FINALIZADA','PLANIFICADA') NOT NULL,
  `fecha` date NOT NULL,
  `finalizada_en` datetime(6) DEFAULT NULL,
  `hora_salida` time(6) NOT NULL,
  `iniciada_en` datetime(6) DEFAULT NULL,
  `nombre` varchar(80) NOT NULL,
  `notas` varchar(300) DEFAULT NULL,
  `repartidor_id` bigint(20) DEFAULT NULL,
  `repartidor_nombre` varchar(80) DEFAULT NULL,
  `vehiculo_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rutas`
--

INSERT INTO `rutas` (`id`, `codigo`, `estado`, `fecha`, `finalizada_en`, `hora_salida`, `iniciada_en`, `nombre`, `notas`, `repartidor_id`, `repartidor_nombre`, `vehiculo_id`) VALUES
(1, 'R-001', 'FINALIZADA', '2026-10-19', '2026-11-12 16:29:09.000000', '11:30:00.000000', '2026-10-19 14:07:31.000000', 'Concepción → Chiguayante', 'Salida desde bodega central.', 5, 'Repartidor Demo', 1),
(2, 'R-002', 'PLANIFICADA', '2026-10-19', NULL, '12:15:00.000000', NULL, 'Tomé → Penco', 'Cargar bolsas térmicas extra.', 6, 'Rodrigo Norte', 2),
(3, 'R-003', 'PLANIFICADA', '2026-11-11', NULL, '11:30:00.000000', NULL, 'Ruta de Repartidor Demo', NULL, 5, 'Repartidor Demo', 1),
(4, 'R-004', 'PLANIFICADA', '2026-11-11', NULL, '11:30:00.000000', NULL, 'Ruta de Rodrigo Norte', NULL, 6, 'Rodrigo Norte', 2),
(5, 'R-005', 'PLANIFICADA', '2026-11-10', NULL, '11:30:00.000000', NULL, 'Ruta de Repartidor Demo', NULL, 5, 'Repartidor Demo', 1),
(6, 'R-006', 'EN_CURSO', '2026-11-12', NULL, '11:30:00.000000', '2026-11-12 16:29:23.000000', 'Ruta de Repartidor Demo', NULL, 5, 'Repartidor Demo', 1),
(7, 'R-007', 'PLANIFICADA', '2026-11-08', NULL, '11:30:00.000000', NULL, 'Ruta de Repartidor Demo', NULL, 5, 'Repartidor Demo', 1),
(8, 'R-008', 'PLANIFICADA', '2026-10-20', NULL, '11:30:00.000000', NULL, 'Ruta de Repartidor Demo', NULL, 5, 'Repartidor Demo', 1),
(9, 'R-009', 'PLANIFICADA', '2026-11-13', NULL, '11:30:00.000000', NULL, 'Ruta de Repartidor Demo', NULL, 5, 'Repartidor Demo', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ruta_comunas`
--

CREATE TABLE `ruta_comunas` (
  `ruta_id` bigint(20) NOT NULL,
  `comuna` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ruta_comunas`
--

INSERT INTO `ruta_comunas` (`ruta_id`, `comuna`) VALUES
(2, 'Tomé'),
(2, 'Penco'),
(4, 'Concepción'),
(5, 'Concepción'),
(3, 'Concepción'),
(3, 'Tomé'),
(6, 'Concepción'),
(7, 'Tomé'),
(8, 'Concepción'),
(1, 'Concepción'),
(1, 'Chiguayante'),
(1, 'Tomé'),
(1, 'Penco'),
(9, 'Tomé');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id` bigint(20) NOT NULL,
  `activo` bit(1) NOT NULL,
  `patente` varchar(8) NOT NULL,
  `refrigerado` bit(1) NOT NULL,
  `tipo` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`id`, `activo`, `patente`, `refrigerado`, `tipo`) VALUES
(1, b'1', 'KLTY-21', b'1', 'Camión refrigerado'),
(2, b'1', 'PLXD-48', b'1', 'Furgón refrigerado');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `paradas_ruta`
--
ALTER TABLE `paradas_ruta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKj6lpcqia07kmmnq4huh2mpwbp` (`ruta_id`);

--
-- Indices de la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKpcuquq8a3mk7x9arptq5nxn2d` (`codigo`),
  ADD KEY `FKewpucdalsrd88jmu9oylfocy4` (`vehiculo_id`);

--
-- Indices de la tabla `ruta_comunas`
--
ALTER TABLE `ruta_comunas`
  ADD KEY `FKis9tm8kvnj4gkai5l0ftm7du2` (`ruta_id`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKkxt53tfqxxydvqll7ldil6qu7` (`patente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `paradas_ruta`
--
ALTER TABLE `paradas_ruta`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `paradas_ruta`
--
ALTER TABLE `paradas_ruta`
  ADD CONSTRAINT `FKj6lpcqia07kmmnq4huh2mpwbp` FOREIGN KEY (`ruta_id`) REFERENCES `rutas` (`id`);

--
-- Filtros para la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD CONSTRAINT `FKewpucdalsrd88jmu9oylfocy4` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`);

--
-- Filtros para la tabla `ruta_comunas`
--
ALTER TABLE `ruta_comunas`
  ADD CONSTRAINT `FKis9tm8kvnj4gkai5l0ftm7du2` FOREIGN KEY (`ruta_id`) REFERENCES `rutas` (`id`);
COMMIT;
