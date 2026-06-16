-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-06-2026 a las 20:22:55
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ferreteria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `Id_categoria` int(11) NOT NULL,
  `Nombre_categoria` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`Id_categoria`, `Nombre_categoria`) VALUES
(1, 'Herramientas'),
(2, 'Pinturas'),
(3, 'Electricidad'),
(4, 'Fontaneria'),
(5, 'Construccion');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `Numero_documento` int(11) NOT NULL,
  `Nombre_cliente` varchar(50) DEFAULT NULL,
  `Tipo_documento` varchar(20) DEFAULT NULL,
  `Correo_cliente` varchar(50) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`Numero_documento`, `Nombre_cliente`, `Tipo_documento`, `Correo_cliente`, `fecha_registro`) VALUES
(100100101, 'Valentina Rojas', 'CC', 'Vale@gmail.com', '2026-05-01 10:00:00'),
(100100102, 'Sebastián Herrera', 'CC', 'Sebastian@gmail.com', '2026-05-02 11:20:00'),
(100100103, 'Camila Méndez', 'TI', 'Camila@gmail.com', '2026-05-03 09:15:00'),
(100100104, 'Juan Esteban López', 'CC', 'Juan@gmail.com', '2026-05-04 14:30:00'),
(100100105, 'Daniela Ramírez', 'CE', 'Daniela@gmail.com', '2026-05-05 16:40:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `Id_detalle_venta` int(11) NOT NULL,
  `Cantidad` int(11) DEFAULT NULL,
  `Precio_unitario` decimal(10,2) DEFAULT NULL,
  `Subtotal` decimal(10,2) DEFAULT NULL,
  `Estado_venta` varchar(50) DEFAULT NULL,
  `Id_producto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_venta`
--

INSERT INTO `detalle_venta` (`Id_detalle_venta`, `Cantidad`, `Precio_unitario`, `Subtotal`, `Estado_venta`, `Id_producto`) VALUES
(1, 2, 25000.00, 50000.00, 'Completada', 1),
(2, 1, 9000.00, 9000.00, 'Pendiente', 3),
(3, 5, 16000.00, 80000.00, 'Completada', 4),
(4, 3, 120000.00, 36000.00, 'Cancelada', 2),
(5, 4, 10000.00, 40000.00, 'Completada', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estadisticas`
--

CREATE TABLE `estadisticas` (
  `Id_estadisticas` int(11) NOT NULL,
  `Tipo_conexion` varchar(20) DEFAULT NULL,
  `Frecuencia_actualizacion` varchar(20) DEFAULT NULL,
  `Estado_conexion` varchar(20) DEFAULT NULL,
  `Registro_sincronizacion` varchar(20) DEFAULT NULL,
  `Fecha_generacion` datetime DEFAULT current_timestamp(),
  `Id_reporte` int(11) DEFAULT NULL,
  `Id_compra` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estadisticas`
--

INSERT INTO `estadisticas` (`Id_estadisticas`, `Tipo_conexion`, `Frecuencia_actualizacion`, `Estado_conexion`, `Registro_sincronizacion`, `Fecha_generacion`, `Id_reporte`, `Id_compra`) VALUES
(1, 'Local', 'Diaria', 'Activa', 'Correcto', '2026-05-20 13:29:38', 1, 2),
(2, 'Remota', 'Semanal', 'Activa', 'Correcto', '2026-05-20 13:29:38', 3, 5),
(3, 'API', 'Mensual', 'Inactiva', 'Error', '2026-05-20 13:29:38', 2, 4),
(4, 'Servidor', 'Diaria', 'Activa', 'Correcto', '2026-05-20 13:29:38', 4, 1),
(5, 'Cloud', 'Semanal', 'Activa', 'Correcto', '2026-05-20 13:29:38', 5, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `Id_factura` int(11) NOT NULL,
  `Metodo_pago` varchar(20) DEFAULT NULL,
  `Monto_recibido` int(11) DEFAULT NULL,
  `Cambio` int(11) DEFAULT NULL,
  `Fecha_factura` datetime DEFAULT current_timestamp(),
  `Descuento` decimal(10,2) DEFAULT NULL,
  `IVA` decimal(10,2) DEFAULT NULL,
  `Total` decimal(10,2) DEFAULT NULL,
  `Id_detalle_venta` int(11) DEFAULT NULL,
  `Numero_documento` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`Id_factura`, `Metodo_pago`, `Monto_recibido`, `Cambio`, `Fecha_factura`, `Descuento`, `IVA`, `Total`, `Id_detalle_venta`, `Numero_documento`) VALUES
(1, 'Efectivo', 100000, 10000, '2026-05-20 13:29:38', 5000.00, 19000.00, 90000.00, 2, 100100103),
(2, 'Tarjeta', 150000, 0, '2026-05-20 13:29:38', 10000.00, 28500.00, 140000.00, 4, 100100105),
(3, 'Nequi', 80000, 0, '2026-05-20 13:29:38', 2000.00, 15200.00, 76000.00, 3, 100100101),
(4, 'Daviplata', 120000, 5000, '2026-05-20 13:29:38', 3000.00, 22800.00, 115000.00, 1, 100100104),
(5, 'Transferencia', 200000, 0, '2026-05-20 13:29:38', 15000.00, 38000.00, 185000.00, 5, 100100102);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marca`
--

CREATE TABLE `marca` (
  `Id_marca` int(11) NOT NULL,
  `Nombre_marca` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marca`
--

INSERT INTO `marca` (`Id_marca`, `Nombre_marca`) VALUES
(1, 'Truper'),
(2, 'Stanley'),
(3, 'Bosch'),
(4, 'Makita'),
(5, 'Pintuco');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `Id_producto` int(11) NOT NULL,
  `Nombre_producto` varchar(50) DEFAULT NULL,
  `Descripcion_producto` varchar(100) DEFAULT NULL,
  `Precio_compra` decimal(10,2) DEFAULT NULL,
  `Precio_venta` decimal(10,2) DEFAULT NULL,
  `Cantidad` int(11) DEFAULT NULL,
  `Categoria` int(11) DEFAULT NULL,
  `Id_marca` int(11) DEFAULT NULL,
  `Nit_proveedor` int(11) DEFAULT NULL,
  `Id_unidad_medida` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`Id_producto`, `Nombre_producto`, `Descripcion_producto`, `Precio_compra`, `Precio_venta`, `Cantidad`, `Categoria`, `Id_marca`, `Nit_proveedor`, `Id_unidad_medida`) VALUES
(1, 'Martillo', 'Martillo de acero', 15000.00, 25000.00, 20, 1, 1, 900100102, 4),
(2, 'Taladro', 'Taladro electrico industrial', 90000.00, 120000.00, 5, 3, 4, 900100103, 4),
(3, 'Brocha', 'Brocha para pintura', 5000.00, 9000.00, 50, 2, 5, 900100104, 4),
(4, 'Cable', 'Cable electrico 5 metros', 10000.00, 16000.00, 15, 3, 3, 900100103, 2),
(5, 'Tubo PVC', 'Tubo PVC resistente', 8000.00, 10000.00, 8, 4, 1, 900100105, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `Nit_proveedor` int(11) NOT NULL,
  `Nombre_proveedor` varchar(50) DEFAULT NULL,
  `Telefono` int(11) DEFAULT NULL,
  `Correo_proveedor` varchar(50) DEFAULT NULL,
  `Direccion` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`Nit_proveedor`, `Nombre_proveedor`, `Telefono`, `Correo_proveedor`, `Direccion`) VALUES
(900100101, 'Distribuidora Central', 320111111, 'central@gmail.com', 'Calle 10'),
(900100102, 'Herramientas SAS', 320222222, 'herramientas@gmail.com', 'Carrera 15'),
(900100103, 'Electricos LTDA', 320333333, 'electricos@gmail.com', 'Calle 20'),
(900100104, 'Pinturas Colombia', 320444444, 'pinturas@gmail.com', 'Carrera 8'),
(900100105, 'FerreMateriales', 320555555, 'ferremateriales@gmail.com', 'Avenida 30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reporte`
--

CREATE TABLE `reporte` (
  `Id_reporte` int(11) NOT NULL,
  `Tipo_reporte` varchar(20) DEFAULT NULL,
  `Total_ingresos` decimal(10,2) DEFAULT NULL,
  `Total_egresos` decimal(10,2) DEFAULT NULL,
  `Ganancias` decimal(10,2) DEFAULT NULL,
  `Producto_vendido` varchar(50) DEFAULT NULL,
  `Cantidad_vendida` decimal(10,2) DEFAULT NULL,
  `Id_factura` int(11) DEFAULT NULL,
  `Id_solicitud_reposicion` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reporte`
--

INSERT INTO `reporte` (`Id_reporte`, `Tipo_reporte`, `Total_ingresos`, `Total_egresos`, `Ganancias`, `Producto_vendido`, `Cantidad_vendida`, `Id_factura`, `Id_solicitud_reposicion`) VALUES
(1, 'Mensual', 500000.00, 250000.00, 250000.00, 'Martillo', 20.00, 3, 1),
(2, 'Semanal', 300000.00, 150000.00, 150000.00, 'Taladro', 10.00, 1, 4),
(3, 'Diario', 100000.00, 50000.00, 50000.00, 'Brocha', 15.00, 5, 2),
(4, 'Mensual', 450000.00, 200000.00, 250000.00, 'Cable', 30.00, 2, 5),
(5, 'Semanal', 350000.00, 175000.00, 175000.00, 'Tubo PVC', 18.00, 4, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `Id_rol` int(11) NOT NULL,
  `Nombre_rol` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`Id_rol`, `Nombre_rol`) VALUES
(1, 'Administrador'),
(2, 'Vendedor'),
(3, 'Bodeguero'),
(4, 'Supervisor'),
(5, 'Cajero');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitud_stock`
--

CREATE TABLE `solicitud_stock` (
  `Id_solicitud_reposicion` int(11) NOT NULL,
  `Fecha_solicitud` datetime DEFAULT current_timestamp(),
  `Prioridad` varchar(20) DEFAULT NULL,
  `Costo_unitario` decimal(10,2) DEFAULT NULL,
  `Total_compra` int(11) DEFAULT NULL,
  `Cantidad_comprar` int(11) DEFAULT NULL,
  `Nit_proveedor` int(11) DEFAULT NULL,
  `Id_compra` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `solicitud_stock`
--

INSERT INTO `solicitud_stock` (`Id_solicitud_reposicion`, `Fecha_solicitud`, `Prioridad`, `Costo_unitario`, `Total_compra`, `Cantidad_comprar`, `Nit_proveedor`, `Id_compra`) VALUES
(1, '2026-05-20 13:29:38', 'Alta', 10000.00, 100000, 10, 900100102, 2),
(2, '2026-05-20 13:29:38', 'Media', 15000.00, 150000, 10, 900100101, 5),
(3, '2026-05-20 13:29:38', 'Baja', 5000.00, 50000, 10, 900100103, 3),
(4, '2026-05-20 13:29:38', 'Alta', 20000.00, 200000, 10, 900100104, 4),
(5, '2026-05-20 13:29:38', 'Media', 12000.00, 120000, 10, 900100105, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `stock`
--

CREATE TABLE `stock` (
  `Id_compra` int(11) NOT NULL,
  `Fecha_compra` datetime DEFAULT current_timestamp(),
  `Cantidad` varchar(20) DEFAULT NULL,
  `Cantidad_min_stock` int(11) DEFAULT NULL,
  `Estado` varchar(50) DEFAULT NULL,
  `Id_producto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `stock`
--

INSERT INTO `stock` (`Id_compra`, `Fecha_compra`, `Cantidad`, `Cantidad_min_stock`, `Estado`, `Id_producto`) VALUES
(1, '2026-05-20 13:29:38', '50', 10, 'Disponible', 3),
(2, '2026-05-20 13:29:38', '20', 5, 'Disponible', 1),
(3, '2026-05-20 13:29:38', '5', 10, 'Agotado', 2),
(4, '2026-05-20 13:29:38', '15', 8, 'Disponible', 4),
(5, '2026-05-20 13:29:38', '8', 10, 'Bajo stock', 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidad_medida`
--

CREATE TABLE `unidad_medida` (
  `Id_unidad_medida` int(11) NOT NULL,
  `Nombre_medida` varchar(30) DEFAULT NULL,
  `Abreviatura` varchar(15) DEFAULT NULL,
  `Tipo` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `unidad_medida`
--

INSERT INTO `unidad_medida` (`Id_unidad_medida`, `Nombre_medida`, `Abreviatura`, `Tipo`) VALUES
(1, 'Kilogramo', 'kg', 'Peso'),
(2, 'Metro', 'm', 'Longitud'),
(3, 'Litro', 'L', 'Volumen'),
(4, 'Unidad', 'und', 'Cantidad'),
(5, 'Caja', 'cj', 'Empaque');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `Id_usuario` int(11) NOT NULL,
  `Nombre_completo` varchar(25) DEFAULT NULL,
  `Cedula_ciudadania` varchar(20) DEFAULT NULL,
  `Contraseña` varchar(20) DEFAULT NULL,
  `Correo_electronico` varchar(30) DEFAULT NULL,
  `Fecha_registro` datetime DEFAULT current_timestamp(),
  `id_rol` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`Id_usuario`, `Nombre_completo`, `Cedula_ciudadania`, `Contraseña`, `Correo_electronico`, `Fecha_registro`, `id_rol`) VALUES
(1, 'Carlos Gonzalez', '100100101', 'Carlos123', 'carlos@gmail.com', '2026-05-20 13:29:38', 1),
(2, 'Laura Martinez', '100100102', 'Laura123', 'laura@gmail.com', '2026-05-20 13:29:38', 4),
(3, 'Andres Ruiz', '100100103', 'Andres123', 'andres@gmail.com', '2026-05-20 13:29:38', 3),
(4, 'Sofia Torres', '100100104', 'Sofia123', 'sofia@gmail.com', '2026-05-20 13:29:38', 5),
(5, 'Miguel Castro', '100100105', 'Miguel123', 'miguel@gmail.com', '2026-05-20 13:29:38', 2);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`Id_categoria`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`Numero_documento`);

--
-- Indices de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`Id_detalle_venta`),
  ADD KEY `fk_detalle_producto` (`Id_producto`);

--
-- Indices de la tabla `estadisticas`
--
ALTER TABLE `estadisticas`
  ADD PRIMARY KEY (`Id_estadisticas`),
  ADD KEY `fk_estadistica_reporte` (`Id_reporte`),
  ADD KEY `fk_estadistica_stock` (`Id_compra`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`Id_factura`),
  ADD KEY `fk_factura_detalle` (`Id_detalle_venta`),
  ADD KEY `fk_factura_cliente` (`Numero_documento`);

--
-- Indices de la tabla `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`Id_marca`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`Id_producto`),
  ADD KEY `fk_producto_categoria` (`Categoria`),
  ADD KEY `fk_producto_marca` (`Id_marca`),
  ADD KEY `fk_producto_proveedor` (`Nit_proveedor`),
  ADD KEY `fk_producto_unidad` (`Id_unidad_medida`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`Nit_proveedor`);

--
-- Indices de la tabla `reporte`
--
ALTER TABLE `reporte`
  ADD PRIMARY KEY (`Id_reporte`),
  ADD KEY `fk_reporte_factura` (`Id_factura`),
  ADD KEY `fk_reporte_solicitud` (`Id_solicitud_reposicion`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`Id_rol`);

--
-- Indices de la tabla `solicitud_stock`
--
ALTER TABLE `solicitud_stock`
  ADD PRIMARY KEY (`Id_solicitud_reposicion`),
  ADD KEY `fk_solicitudp_proveedor` (`Nit_proveedor`),
  ADD KEY `fk_solicitudp_stock` (`Id_compra`);

--
-- Indices de la tabla `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`Id_compra`),
  ADD KEY `fk_stock_productos` (`Id_producto`);

--
-- Indices de la tabla `unidad_medida`
--
ALTER TABLE `unidad_medida`
  ADD PRIMARY KEY (`Id_unidad_medida`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`Id_usuario`),
  ADD KEY `fk_usuario_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `Id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  MODIFY `Id_detalle_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `estadisticas`
--
ALTER TABLE `estadisticas`
  MODIFY `Id_estadisticas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `Id_factura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `marca`
--
ALTER TABLE `marca`
  MODIFY `Id_marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `Id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `reporte`
--
ALTER TABLE `reporte`
  MODIFY `Id_reporte` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `Id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `solicitud_stock`
--
ALTER TABLE `solicitud_stock`
  MODIFY `Id_solicitud_reposicion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `stock`
--
ALTER TABLE `stock`
  MODIFY `Id_compra` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `unidad_medida`
--
ALTER TABLE `unidad_medida`
  MODIFY `Id_unidad_medida` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `Id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD CONSTRAINT `fk_detalle_producto` FOREIGN KEY (`Id_producto`) REFERENCES `productos` (`Id_producto`);

--
-- Filtros para la tabla `estadisticas`
--
ALTER TABLE `estadisticas`
  ADD CONSTRAINT `fk_estadistica_reporte` FOREIGN KEY (`Id_reporte`) REFERENCES `reporte` (`Id_reporte`),
  ADD CONSTRAINT `fk_estadistica_stock` FOREIGN KEY (`Id_compra`) REFERENCES `stock` (`Id_compra`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `fk_factura_cliente` FOREIGN KEY (`Numero_documento`) REFERENCES `cliente` (`Numero_documento`),
  ADD CONSTRAINT `fk_factura_detalle` FOREIGN KEY (`Id_detalle_venta`) REFERENCES `detalle_venta` (`Id_detalle_venta`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`Categoria`) REFERENCES `categoria` (`Id_categoria`),
  ADD CONSTRAINT `fk_producto_marca` FOREIGN KEY (`Id_marca`) REFERENCES `marca` (`Id_marca`),
  ADD CONSTRAINT `fk_producto_proveedor` FOREIGN KEY (`Nit_proveedor`) REFERENCES `proveedor` (`Nit_proveedor`),
  ADD CONSTRAINT `fk_producto_unidad` FOREIGN KEY (`Id_unidad_medida`) REFERENCES `unidad_medida` (`Id_unidad_medida`);

--
-- Filtros para la tabla `reporte`
--
ALTER TABLE `reporte`
  ADD CONSTRAINT `fk_reporte_factura` FOREIGN KEY (`Id_factura`) REFERENCES `factura` (`Id_factura`),
  ADD CONSTRAINT `fk_reporte_solicitud` FOREIGN KEY (`Id_solicitud_reposicion`) REFERENCES `solicitud_stock` (`Id_solicitud_reposicion`);

--
-- Filtros para la tabla `solicitud_stock`
--
ALTER TABLE `solicitud_stock`
  ADD CONSTRAINT `fk_solicitudp_proveedor` FOREIGN KEY (`Nit_proveedor`) REFERENCES `proveedor` (`Nit_proveedor`),
  ADD CONSTRAINT `fk_solicitudp_stock` FOREIGN KEY (`Id_compra`) REFERENCES `stock` (`Id_compra`);

--
-- Filtros para la tabla `stock`
--
ALTER TABLE `stock`
  ADD CONSTRAINT `fk_stock_productos` FOREIGN KEY (`Id_producto`) REFERENCES `productos` (`Id_producto`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`Id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
