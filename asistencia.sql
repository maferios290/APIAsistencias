-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 18-09-2025 a las 01:11:31
-- Versión del servidor: 5.7.36
-- Versión de PHP: 8.1.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `asistencia`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignacion`
--

CREATE TABLE `asignacion` (
  `idasignacion` int(11) NOT NULL,
  `idmateria` int(11) DEFAULT NULL,
  `cedulaprofe` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `asignacion`
--

INSERT INTO `asignacion` (`idasignacion`, `idmateria`, `cedulaprofe`) VALUES
(1, 101, 12345),
(2, 102, 12346),
(3, 103, 12347),
(4, 104, 12348),
(5, 105, 12349),
(6, 106, 12350),
(7, 107, 12351),
(8, 108, 12352),
(9, 109, 12353),
(10, 110, 12354);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencias`
--

CREATE TABLE `asistencias` (
  `idasistencia` int(11) NOT NULL,
  `idasignacion` int(11) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `asistencias`
--

INSERT INTO `asistencias` (`idasistencia`, `idasignacion`, `fecha`) VALUES
(1, 1, '2025-09-01 09:00:00'),
(2, 2, '2025-09-02 10:00:00'),
(3, 3, '2025-09-03 11:00:00'),
(4, 4, '2025-09-04 12:00:00'),
(5, 5, '2025-09-05 13:00:00'),
(6, 6, '2025-09-06 14:00:00'),
(7, 7, '2025-09-07 15:00:00'),
(8, 8, '2025-09-08 16:00:00'),
(9, 9, '2025-09-09 17:00:00'),
(10, 10, '2025-09-10 18:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante`
--

CREATE TABLE `estudiante` (
  `idestudiante` varchar(45) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `correoin` varchar(100) DEFAULT NULL,
  `programa` varchar(100) DEFAULT NULL,
  `semestre` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `estudiante`
--

INSERT INTO `estudiante` (`idestudiante`, `nombre`, `apellido`, `correoin`, `programa`, `semestre`) VALUES
('E001', 'Juan', 'Perez', 'juan.perez@example.com', 'Ingeniería', 3),
('E002', 'Maria', 'Gomez', 'maria.gomez@example.com', 'Medicina', 2),
('E003', 'Luis', 'Martinez', 'luis.martinez@example.com', 'Derecho', 5),
('E004', 'Ana', 'Rodriguez', 'ana.rodriguez@example.com', 'Contabilidad', 4),
('E005', 'Carlos', 'Lopez', 'carlos.lopez@example.com', 'Física', 6),
('E006', 'Laura', 'Sanchez', 'laura.sanchez@example.com', 'Matemáticas', 1),
('E007', 'Pedro', 'Garcia', 'pedro.garcia@example.com', 'Química', 2),
('E008', 'Sofia', 'Fernandez', 'sofia.fernandez@example.com', 'Arquitectura', 3),
('E009', 'David', 'Perez', 'david.perez@example.com', 'Biología', 4),
('E010', 'María', 'Mendoza', 'maria.mendoza@example.com', 'Economía', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inscripcion`
--

CREATE TABLE `inscripcion` (
  `idinscripcion` int(11) NOT NULL,
  `idestudiante` varchar(45) DEFAULT NULL,
  `idasignacion` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `inscripcion`
--

INSERT INTO `inscripcion` (`idinscripcion`, `idestudiante`, `idasignacion`) VALUES
(1, 'E001', 1),
(2, 'E002', 2),
(3, 'E003', 3),
(4, 'E004', 4),
(5, 'E005', 5),
(6, 'E006', 6),
(7, 'E007', 7),
(8, 'E008', 8),
(9, 'E009', 9),
(10, 'E010', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `idmateria` int(11) NOT NULL,
  `nombremateria` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`idmateria`, `nombremateria`) VALUES
(101, 'Matemáticas I'),
(102, 'Física I'),
(103, 'Derecho Constitucional'),
(104, 'Contabilidad General'),
(105, 'Química Orgánica'),
(106, 'Biología Celular'),
(107, 'Economía Microeconómica'),
(108, 'Estadística'),
(109, 'Inglés Técnico'),
(110, 'Geometría Descriptiva');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `profesor`
--

CREATE TABLE `profesor` (
  `cedulaprofe` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `profesor`
--

INSERT INTO `profesor` (`cedulaprofe`, `nombre`, `apellido`) VALUES
(12345, 'Carlos', 'Gomez'),
(12346, 'Miguel', 'Hernandez'),
(12347, 'Sofia', 'Lopez'),
(12348, 'Ricardo', 'Martinez'),
(12349, 'Elena', 'Rodriguez'),
(12350, 'Lucia', 'Fernandez'),
(12351, 'Antonio', 'Sanchez'),
(12352, 'Laura', 'Perez'),
(12353, 'Juan', 'Diaz'),
(12354, 'Pedro', 'Vazquez');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asignacion`
--
ALTER TABLE `asignacion`
  ADD PRIMARY KEY (`idasignacion`),
  ADD KEY `idmateria` (`idmateria`),
  ADD KEY `cedulaprofe` (`cedulaprofe`);

--
-- Indices de la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD PRIMARY KEY (`idasistencia`),
  ADD KEY `idasignacion` (`idasignacion`);

--
-- Indices de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD PRIMARY KEY (`idestudiante`);

--
-- Indices de la tabla `inscripcion`
--
ALTER TABLE `inscripcion`
  ADD PRIMARY KEY (`idinscripcion`),
  ADD KEY `idestudiante` (`idestudiante`),
  ADD KEY `idasignacion` (`idasignacion`);

--
-- Indices de la tabla `materias`
--
ALTER TABLE `materias`
  ADD PRIMARY KEY (`idmateria`);

--
-- Indices de la tabla `profesor`
--
ALTER TABLE `profesor`
  ADD PRIMARY KEY (`cedulaprofe`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignacion`
--
ALTER TABLE `asignacion`
  ADD CONSTRAINT `asignacion_ibfk_1` FOREIGN KEY (`idmateria`) REFERENCES `materias` (`idmateria`),
  ADD CONSTRAINT `asignacion_ibfk_2` FOREIGN KEY (`cedulaprofe`) REFERENCES `profesor` (`cedulaprofe`);

--
-- Filtros para la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD CONSTRAINT `asistencias_ibfk_1` FOREIGN KEY (`idasignacion`) REFERENCES `asignacion` (`idasignacion`);

--
-- Filtros para la tabla `inscripcion`
--
ALTER TABLE `inscripcion`
  ADD CONSTRAINT `inscripcion_ibfk_1` FOREIGN KEY (`idestudiante`) REFERENCES `estudiante` (`idestudiante`),
  ADD CONSTRAINT `inscripcion_ibfk_2` FOREIGN KEY (`idasignacion`) REFERENCES `asignacion` (`idasignacion`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
