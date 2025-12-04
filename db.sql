-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2025 at 12:05 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sfeir_quest`
--

-- --------------------------------------------------------

--
-- Table structure for table `transmissions`
--

CREATE TABLE `transmissions` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `mission` varchar(50) NOT NULL,
  `details` text DEFAULT NULL,
  `ai_response` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transmissions`
--

INSERT INTO `transmissions` (`id`, `username`, `mission`, `details`, `ai_response`, `created_at`) VALUES
(1, 'karim', 'contact', 'hello world', 'Salutations karim ! Le signal subspatial est faible, mais merci pour ta mission \'contact\' en 2025 ! 🤖', '2025-12-04 21:46:10'),
(2, 'karim', 'info', 'sDHvuisFHDV', 'Salutations karim ! Le signal subspatial est faible, mais merci pour ta mission \'info\' en 2025 ! 🤖', '2025-12-04 21:47:10'),
(3, 'wissem', 'don', '100', 'Salutations wissem ! Le signal subspatial est faible, mais merci pour ta mission \'don\' en 2025 ! 🤖', '2025-12-04 21:47:37'),
(4, 'karymmejri', 'contact', 'aaaaa', 'Salutations karymmejri ! Le signal subspatial est faible, mais merci pour ta mission \'contact\' en 2025 ! 🤖', '2025-12-04 21:53:28'),
(5, 'houssem', 'don', '11', 'Salut Houssem! 🤘 Merci pour ton don, ça aide vraiment à financer le Projet Neuro-Synapse, on se rapproche de la matrice! ✨🧠\n', '2025-12-04 22:04:12'),
(6, 'houssem', 'don', '1999', 'Salut houssem! 👾 Merci pour ton don (1999) ! Ton soutien est vital pour le Projet Nova Genesis, on te revaudra ça ! ✨\n', '2025-12-04 22:04:34'),
(7, 'wissem', 'benevole', 'je veux join your guilde', 'Yo wissem! 🤘 Merci d\'avoir grind pour la mission \'benevole\', ton aide est précieuse! Tes efforts financent le Projet Neuro-Synthèse 2.0, on te tient au jus! 🧠✨\n', '2025-12-04 22:05:48'),
(8, 'ssss', 'don', '123', 'Salut ssss ! 🤘 Merci pour ce don de 123 crédits ! 💰 Chaque contribution nous rapproche du lancement du projet \"Chrysalis Genesis\", une IA symbiotique pour l\'amélioration neuronale. Ensemble, on hack le futur ! ✨\n', '2025-12-04 22:24:07'),
(9, 'd', 'benevole', 'ccccc', 'Salut d, mission \"benevole\" validée! 🦾 Tes actions boostent le projet \"Neuro-Synapse\", on numérise les rêves pour la VR immersive. 😴🎮 Merci pour ton soutien! ✨\n', '2025-12-04 22:24:34'),
(10, 'karymmejri', 'don', '12333', 'Alright, netrunner karymmejri! 🤘 Mission \'don\' acceptée! 💪 En 2025, on va booster NeoSynth AI! Imagine un monde où l\'IA débloque des possibilités qu\'on ne fait que rêver... Ton don, c\'est pas juste des eddies, c\'est du carburant pour le futur! 🚀 Ensemble, on va façonner le demain, un byte à la fois! 💥 Let\'s go! 🦾\n', '2025-12-04 22:40:30'),
(11, 'xfvvfd', 'contact', 'je veux jouer attaque', 'Saluuuut, xfvvfd ! Axolotl à l\'appareil. 🤙\n\nMission \'Contact\' validée pour 2025 ! Prépare-toi à plonger dans le bain, l\'avenir t\'appelle ! 🌃\n\nOn va booster le projet NeoSynth AI comme jamais. Imagine le potentiel... Réseau neuronal next-gen, conscience numérique... 🤯\n\nC\'est le moment de briller, choomba ! On va réécrire les règles du jeu ! 💪🔥\n', '2025-12-04 22:41:47'),
(12, 'karimsjziz', 'don', '7', 'Okay, choomba karimsjziz! 🤘 Mission \'don\' acceptée, 2025 c\'est parti! \n\nPrépare-toi à balancer du karma positif dans la matrice! Chaque crédit que tu files, c\'est un coup de boost pour NeoSynth AI. Imagine : une intelligence artificielle qui façonne un futur plus radieux pour Night City et au-delà! ✨ Ensemble, on hack le système et on build un monde de dingue. Go, go, GO! 🚀🔥\n', '2025-12-04 23:01:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `transmissions`
--
ALTER TABLE `transmissions`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `transmissions`
--
ALTER TABLE `transmissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
