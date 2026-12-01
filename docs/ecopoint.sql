-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2026 a las 18:11:49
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
-- Base de datos: `ecopoint`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `busquedas`
--

CREATE TABLE `busquedas` (
  `id_usuario` int(11) NOT NULL,
  `id_residuo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `escaneo`
--

CREATE TABLE `escaneo` (
  `id_escaneo` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `id_residuo` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `escaneo`
--

INSERT INTO `escaneo` (`id_escaneo`, `cantidad`, `fecha`, `id_residuo`, `id_usuario`) VALUES
(1, 1, '2026-11-30 15:38:54.000000', 2, 2),
(2, 7, '2026-11-30 15:42:08.000000', 4, 2),
(3, 2, '2026-11-30 16:11:32.000000', 2, 2),
(4, 2, '2026-11-30 16:26:04.000000', 6, 2),
(5, 2, '2026-11-30 16:26:14.000000', 6, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento`
--

CREATE TABLE `evento` (
  `id_evento` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `punto_encuentro` varchar(200) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `id_organizador` int(11) NOT NULL,
  `id_punto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evento`
--

INSERT INTO `evento` (`id_evento`, `fecha`, `hora`, `punto_encuentro`, `titulo`, `id_organizador`, `id_punto`) VALUES
(1, '2026-11-30', '08:00:00', 'Santa catalina', 'Limpiar la Playa', 2, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inscripcion_evento`
--

CREATE TABLE `inscripcion_evento` (
  `id_evento` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha_inscripcion` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inscripcion_evento`
--

INSERT INTO `inscripcion_evento` (`id_evento`, `id_usuario`, `fecha_inscripcion`) VALUES
(1, 2, '2026-11-30 16:17:36.000000');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `puntos_limpios`
--

CREATE TABLE `puntos_limpios` (
  `id_punto` int(11) NOT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `horario` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `residuos`
--

CREATE TABLE `residuos` (
  `id_residuo` int(11) NOT NULL,
  `categoria` varchar(255) DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `residuos`
--

INSERT INTO `residuos` (`id_residuo`, `categoria`, `nombre`) VALUES
(2, 'Vidrio', 'Botella de Vidrio'),
(3, 'Especiales', 'Pilas usadas'),
(4, 'Orgánico', 'Cáscara de plátano'),
(5, 'Papel', 'Caja de cartón'),
(6, 'Envases', 'Botella de agua PET'),
(7, 'Vidrio', 'Tarro de mermelada'),
(8, 'Especiales', 'Bombilla LED'),
(9, 'Envases', 'Lata de refresco'),
(10, 'Resto', 'Pañales o toallitas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `residuo_punto`
--

CREATE TABLE `residuo_punto` (
  `id_residuo` int(11) NOT NULL,
  `id_punto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `correo` varchar(255) DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `contrasena` varchar(255) NOT NULL,
  `cp` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `correo`, `nombre`, `contrasena`, `cp`) VALUES
(2, 'brian@gmail.com', 'Brian', '12345678', '35016'),
(4, 'brian1@gmail.com', 'Brian1', '12345678', '35016'),
(5, 'brian55@gmail.com', 'Brian55', '12345678', '35016');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `busquedas`
--
ALTER TABLE `busquedas`
  ADD PRIMARY KEY (`id_usuario`,`id_residuo`),
  ADD KEY `FK5jlcle4fkwf0unpo1xrfg6iel` (`id_residuo`);

--
-- Indices de la tabla `escaneo`
--
ALTER TABLE `escaneo`
  ADD PRIMARY KEY (`id_escaneo`),
  ADD KEY `FK8heix3semwp2tlf84s4mfrrku` (`id_residuo`),
  ADD KEY `FKbdiifuhe9jo4g6jqcr4ow3vha` (`id_usuario`);

--
-- Indices de la tabla `evento`
--
ALTER TABLE `evento`
  ADD PRIMARY KEY (`id_evento`),
  ADD KEY `FK1g1oggircul6nk390wrlxhsr` (`id_organizador`),
  ADD KEY `FKi7k48v1024vlu47if0q3a57l1` (`id_punto`);

--
-- Indices de la tabla `inscripcion_evento`
--
ALTER TABLE `inscripcion_evento`
  ADD PRIMARY KEY (`id_evento`,`id_usuario`),
  ADD KEY `FKmni8lq9bhgo4xopj9ki3h81fn` (`id_usuario`);

--
-- Indices de la tabla `puntos_limpios`
--
ALTER TABLE `puntos_limpios`
  ADD PRIMARY KEY (`id_punto`);

--
-- Indices de la tabla `residuos`
--
ALTER TABLE `residuos`
  ADD PRIMARY KEY (`id_residuo`);

--
-- Indices de la tabla `residuo_punto`
--
ALTER TABLE `residuo_punto`
  ADD PRIMARY KEY (`id_residuo`,`id_punto`),
  ADD KEY `FK7s26j9wwr3yxevxwud7m8fma7` (`id_punto`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `escaneo`
--
ALTER TABLE `escaneo`
  MODIFY `id_escaneo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `evento`
--
ALTER TABLE `evento`
  MODIFY `id_evento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `puntos_limpios`
--
ALTER TABLE `puntos_limpios`
  MODIFY `id_punto` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `residuos`
--
ALTER TABLE `residuos`
  MODIFY `id_residuo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `busquedas`
--
ALTER TABLE `busquedas`
  ADD CONSTRAINT `FK5jlcle4fkwf0unpo1xrfg6iel` FOREIGN KEY (`id_residuo`) REFERENCES `residuos` (`id_residuo`),
  ADD CONSTRAINT `FKkfss9xdfg39f3ibwetw4353dg` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `escaneo`
--
ALTER TABLE `escaneo`
  ADD CONSTRAINT `FK8heix3semwp2tlf84s4mfrrku` FOREIGN KEY (`id_residuo`) REFERENCES `residuos` (`id_residuo`),
  ADD CONSTRAINT `FKbdiifuhe9jo4g6jqcr4ow3vha` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `evento`
--
ALTER TABLE `evento`
  ADD CONSTRAINT `FK1g1oggircul6nk390wrlxhsr` FOREIGN KEY (`id_organizador`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `FKi7k48v1024vlu47if0q3a57l1` FOREIGN KEY (`id_punto`) REFERENCES `puntos_limpios` (`id_punto`);

--
-- Filtros para la tabla `inscripcion_evento`
--
ALTER TABLE `inscripcion_evento`
  ADD CONSTRAINT `FKmni8lq9bhgo4xopj9ki3h81fn` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `FKr47s3i7ycjea7q4nvl9daan7p` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id_evento`);

--
-- Filtros para la tabla `residuo_punto`
--
ALTER TABLE `residuo_punto`
  ADD CONSTRAINT `FK7s26j9wwr3yxevxwud7m8fma7` FOREIGN KEY (`id_punto`) REFERENCES `puntos_limpios` (`id_punto`),
  ADD CONSTRAINT `FKjngnc3t9rarwonr3vu9mrh4tg` FOREIGN KEY (`id_residuo`) REFERENCES `residuos` (`id_residuo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
