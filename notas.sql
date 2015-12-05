-- phpMyAdmin SQL Dump
-- version 4.5.2
-- http://www.phpmyadmin.net
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 06-12-2015 a las 14:44:19
-- Versión del servidor: 5.6.28
-- Versión de PHP: 5.6.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de datos: `notasdb`
--
CREATE DATABASE IF NOT EXISTS `notasdb` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `notasdb`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notas`
--

DROP TABLE IF EXISTS `notas`;
CREATE TABLE `notas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `contenido` text NOT NULL,
  `creada` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `notas`
--

INSERT INTO `notas` (`id`, `titulo`, `contenido`, `creada`) VALUES
(1, 'Ideas para el portafolio', 'Agregar los proyectos del 2015: blog, facturacion, chat y tienda.', '2015-11-14 10:00:00'),
(2, 'Aprender Vue.js', 'Vue 1.0 salio en octubre, probarlo en una app pequena de notas.', '2015-11-15 11:30:00'),
(3, 'Pendientes del fin de semana', 'Repasar two-way binding con v-model y las directivas v-for y v-on.', '2015-11-21 09:15:00'),
(4, 'Compras', 'Libro de JavaScript, teclado nuevo y mouse pad grande.', '2015-11-22 16:40:00');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
