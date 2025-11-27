-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-11-2025 a las 22:35:33
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `pokedex_lista`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registros`
--

CREATE TABLE `registros` (
  `id` int(11) NOT NULL,
  `numero` int(11) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `registros`
--

INSERT INTO `registros` (`id`, `numero`, `nombre`) VALUES
(1, 1, 'Bulbasaur'),
(2, 2, 'Ivysaur'),
(3, 3, 'Venusaur'),
(4, 4, 'Charmander'),
(5, 5, 'Charmeleon'),
(6, 6, 'Charizard'),
(7, 7, 'Squirtle'),
(8, 8, 'Wartortle'),
(9, 9, 'Blastoise'),
(10, 10, 'Caterpie'),
(11, 11, 'Metapod'),
(12, 12, 'Butterfree'),
(13, 13, 'Weedle'),
(14, 14, 'Kakuna'),
(15, 15, 'Beedrill'),
(16, 16, 'Pidgey'),
(17, 17, 'Pidgeotto'),
(18, 18, 'Pidgeot'),
(19, 19, 'Rattata'),
(20, 20, 'Raticate'),
(21, 21, 'Spearow'),
(22, 22, 'Fearow'),
(23, 23, 'Ekans'),
(24, 24, 'Arbok'),
(25, 25, 'Pikachu'),
(26, 26, 'Raichu'),
(27, 27, 'Sandshrew'),
(28, 28, 'Sandslash'),
(29, 29, 'Nidoran-f'),
(30, 30, 'Nidorina'),
(31, 31, 'Nidoqueen'),
(32, 32, 'Nidoran-m'),
(33, 33, 'Nidorino'),
(34, 34, 'Nidoking'),
(35, 35, 'Clefairy'),
(36, 36, 'Clefable'),
(37, 37, 'Vulpix'),
(38, 38, 'Ninetales'),
(39, 39, 'Jigglypuff'),
(40, 40, 'Wigglytuff'),
(41, 41, 'Zubat'),
(42, 42, 'Golbat'),
(43, 43, 'Oddish'),
(44, 44, 'Gloom'),
(45, 45, 'Vileplume'),
(46, 46, 'Paras'),
(47, 47, 'Parasect'),
(48, 48, 'Venonat'),
(49, 49, 'Venomoth'),
(50, 50, 'Diglett'),
(51, 51, 'Dugtrio'),
(52, 52, 'Meowth'),
(53, 53, 'Persian'),
(54, 54, 'Psyduck'),
(55, 55, 'Golduck'),
(56, 56, 'Mankey'),
(57, 57, 'Primeape'),
(58, 58, 'Growlithe'),
(59, 59, 'Arcanine'),
(60, 60, 'Poliwag'),
(61, 61, 'Poliwhirl'),
(62, 62, 'Poliwrath'),
(63, 63, 'Abra'),
(64, 64, 'Kadabra'),
(65, 65, 'Alakazam'),
(66, 66, 'Machop'),
(67, 67, 'Machoke'),
(68, 68, 'Machamp'),
(69, 69, 'Bellsprout'),
(70, 70, 'Weepinbell'),
(71, 71, 'Victreebel'),
(72, 72, 'Tentacool'),
(73, 73, 'Tentacruel'),
(74, 74, 'Geodude'),
(75, 75, 'Graveler'),
(76, 76, 'Golem'),
(77, 77, 'Ponyta'),
(78, 78, 'Rapidash'),
(79, 79, 'Slowpoke'),
(80, 80, 'Slowbro'),
(81, 81, 'Magnemite'),
(82, 82, 'Magneton'),
(83, 83, 'Farfetchd'),
(84, 84, 'Doduo'),
(85, 85, 'Dodrio'),
(86, 86, 'Seel'),
(87, 87, 'Dewgong'),
(88, 88, 'Grimer'),
(89, 89, 'Muk'),
(90, 90, 'Shellder'),
(91, 91, 'Cloyster'),
(92, 92, 'Gastly'),
(93, 93, 'Haunter'),
(94, 94, 'Gengar'),
(95, 95, 'Onix'),
(96, 96, 'Drowzee'),
(97, 97, 'Hypno'),
(98, 98, 'Krabby'),
(99, 99, 'Kingler'),
(100, 100, 'Voltorb'),
(101, 101, 'Electrode'),
(102, 102, 'Exeggcute'),
(103, 103, 'Exeggutor'),
(104, 104, 'Cubone'),
(105, 105, 'Marowak'),
(106, 106, 'Hitmonlee'),
(107, 107, 'Hitmonchan'),
(108, 108, 'Lickitung'),
(109, 109, 'Koffing'),
(110, 110, 'Weezing'),
(111, 111, 'Rhyhorn'),
(112, 112, 'Rhydon'),
(113, 113, 'Chansey'),
(114, 114, 'Tangela'),
(115, 115, 'Kangaskhan'),
(116, 116, 'Horsea'),
(117, 117, 'Seadra'),
(118, 118, 'Goldeen'),
(119, 119, 'Seaking'),
(120, 120, 'Staryu'),
(121, 121, 'Starmie'),
(122, 122, 'Mr-mime'),
(123, 123, 'Scyther'),
(124, 124, 'Jynx'),
(125, 125, 'Electabuzz'),
(126, 126, 'Magmar'),
(127, 127, 'Pinsir'),
(128, 128, 'Tauros'),
(129, 129, 'Magikarp'),
(130, 130, 'Gyarados'),
(131, 131, 'Lapras'),
(132, 132, 'Ditto'),
(133, 133, 'Eevee'),
(134, 134, 'Vaporeon'),
(135, 135, 'Jolteon'),
(136, 136, 'Flareon'),
(137, 137, 'Porygon'),
(138, 138, 'Omanyte'),
(139, 139, 'Omastar'),
(140, 140, 'Kabuto'),
(141, 141, 'Kabutops'),
(142, 142, 'Aerodactyl'),
(143, 143, 'Snorlax'),
(144, 144, 'Articuno'),
(145, 145, 'Zapdos'),
(146, 146, 'Moltres'),
(147, 147, 'Dratini'),
(148, 148, 'Dragonair'),
(149, 149, 'Dragonite'),
(150, 150, 'Mewtwo');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `registros`
--
ALTER TABLE `registros`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `registros`
--
ALTER TABLE `registros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
