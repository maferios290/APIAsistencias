-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 25-09-2025 a las 00:29:59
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
  `cedulaprofesor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `asignacion`
--

INSERT INTO `asignacion` (`idasignacion`, `idmateria`, `cedulaprofesor`) VALUES
(1001, 1, 101),
(1002, 2, 101),
(1003, 3, 102),
(1004, 4, 102),
(1005, 5, 103),
(1006, 6, 103);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencias`
--

CREATE TABLE `asistencias` (
  `idasistencia` int(11) NOT NULL,
  `idasignacion` int(11) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL,
  `idinscripcion` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante`
--

CREATE TABLE `estudiante` (
  `idestudiante` varchar(45) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `correoinst` varchar(100) DEFAULT NULL,
  `programa` varchar(100) DEFAULT NULL,
  `semestre` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `estudiante`
--

INSERT INTO `estudiante` (`idestudiante`, `nombre`, `apellido`, `correoinst`, `programa`, `semestre`) VALUES
('E001', 'Alejandro', 'Roncancio', 'alejandro.roncancio@uni.edu', 'Ingeniería de Sistemas', 3),
('E002', 'Maria Fernanda', 'Rodriguez', 'maria.fernanda@uni.edu', 'Ingeniería de Sistemas', 5),
('E003', 'Camilo', 'Aguilar', 'camilo.aguilar@uni.edu', 'Ingeniería de Sistemas', 2),
('E004', 'Santiago', 'Daza', 'santiago.daza@uni.edu', 'Ingeniería de Sistemas', 6),
('E005', 'Valeria', 'Ospina', 'valeria.ospina@uni.edu', 'Ingeniería de Sistemas', 1);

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
(2001, 'E001', 1001),
(2002, 'E001', 1003),
(2003, 'E001', 1004),
(2004, 'E001', 1005),
(2005, 'E002', 1001),
(2006, 'E002', 1002),
(2007, 'E002', 1006),
(2008, 'E002', 1003),
(2009, 'E003', 1002),
(2010, 'E003', 1004),
(2011, 'E003', 1005),
(2012, 'E003', 1006),
(2013, 'E004', 1001),
(2014, 'E004', 1003),
(2015, 'E004', 1005),
(2016, 'E004', 1006),
(2017, 'E005', 1002),
(2018, 'E005', 1003),
(2019, 'E005', 1004),
(2020, 'E005', 1006);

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
(1, 'Internet de las cosas'),
(2, 'Seminario en tic'),
(3, 'Optatica'),
(4, 'Programacion web'),
(5, 'Arquitectura de software'),
(6, 'Base de datos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `profesor`
--

CREATE TABLE `profesor` (
  `cedulaprofesor` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `profesor`
--

INSERT INTO `profesor` (`cedulaprofesor`, `nombre`, `apellido`) VALUES
(101, 'Paolo', 'Tovar'),
(102, 'Andres', 'Miranda'),
(103, 'Mary', 'Rubiano');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asignacion`
--
ALTER TABLE `asignacion`
  ADD PRIMARY KEY (`idasignacion`),
  ADD KEY `idmateria` (`idmateria`),
  ADD KEY `cedulaprofesor` (`cedulaprofesor`);

--
-- Indices de la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD PRIMARY KEY (`idasistencia`),
  ADD KEY `idasignacion` (`idasignacion`),
  ADD KEY `idinscripcion` (`idinscripcion`);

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
  ADD PRIMARY KEY (`cedulaprofesor`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignacion`
--
ALTER TABLE `asignacion`
  ADD CONSTRAINT `asignacion_ibfk_1` FOREIGN KEY (`idmateria`) REFERENCES `materias` (`idmateria`),
  ADD CONSTRAINT `asignacion_ibfk_2` FOREIGN KEY (`cedulaprofesor`) REFERENCES `profesor` (`cedulaprofesor`);

--
-- Filtros para la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD CONSTRAINT `asistencias_ibfk_1` FOREIGN KEY (`idasignacion`) REFERENCES `asignacion` (`idasignacion`),
  ADD CONSTRAINT `asistencias_ibfk_2` FOREIGN KEY (`idinscripcion`) REFERENCES `inscripcion` (`idinscripcion`);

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
