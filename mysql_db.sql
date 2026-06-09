-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mysql_db
-- Generation Time: May 29, 2026 at 04:55 AM
-- Server version: 8.0.46
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vinyl_vibes_ci`
--
CREATE DATABASE IF NOT EXISTS `vinyl_vibes_ci` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `vinyl_vibes_ci`;

-- --------------------------------------------------------

--
-- Table structure for table `favorite`
--

CREATE TABLE `favorite` (
  `id` int UNSIGNED NOT NULL,
  `id_user` int UNSIGNED NOT NULL,
  `id_vinyl` int UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mesaje`
--

CREATE TABLE `mesaje` (
  `id` int UNSIGNED NOT NULL,
  `nume` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `facultate` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `specializare` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `grupa` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `mesaj` text COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint UNSIGNED NOT NULL,
  `version` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `class` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `namespace` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `time` int NOT NULL,
  `batch` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2026-05-26-000001', 'App\\Database\\Migrations\\CreateUtilizatoriTable', 'default', 'App', 1779990200, 1),
(2, '2026-05-26-000002', 'App\\Database\\Migrations\\CreateVinyluriTable', 'default', 'App', 1779990200, 1),
(3, '2026-05-26-000003', 'App\\Database\\Migrations\\CreateRecenziiTable', 'default', 'App', 1779990200, 1),
(4, '2026-05-26-000004', 'App\\Database\\Migrations\\CreateMesajeTable', 'default', 'App', 1779990200, 1),
(5, '2026-05-26-000005', 'App\\Database\\Migrations\\AddStudentFieldsToMesajeTable', 'default', 'App', 1779990200, 1),
(6, '2026-05-26-000006', 'App\\Database\\Migrations\\AddLastLoginToUtilizatoriTable', 'default', 'App', 1779990201, 1),
(7, '2026-05-26-000007', 'App\\Database\\Migrations\\AddRememberFieldsToUtilizatoriTable', 'default', 'App', 1779990201, 1),
(8, '2026-05-26-000008', 'App\\Database\\Migrations\\CreateFavoriteTable', 'default', 'App', 1779990201, 1),
(9, '2026-05-26-000009', 'App\\Database\\Migrations\\AddUserToRecenziiTable', 'default', 'App', 1779990202, 1);

-- --------------------------------------------------------

--
-- Table structure for table `recenzii`
--

CREATE TABLE `recenzii` (
  `id` int UNSIGNED NOT NULL,
  `id_vinyl` int UNSIGNED NOT NULL,
  `id_user` int UNSIGNED DEFAULT NULL,
  `nume` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `text_recenzie` text COLLATE utf8mb4_general_ci NOT NULL,
  `nota` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recenzii`
--

INSERT INTO `recenzii` (`id`, `id_vinyl`, `id_user`, `nume`, `email`, `text_recenzie`, `nota`, `created_at`, `updated_at`) VALUES
(1, 4, NULL, 'Bogdan', NULL, 'Album foarte reușit, energic și potrivit pentru ascultat pe vinyl.', 5, NULL, NULL),
(2, 4, NULL, 'Gabriela', NULL, 'Sună foarte bine, iar atmosfera albumului este plăcută.', 4, NULL, NULL),
(3, 5, NULL, 'Andreea', NULL, 'Album elegant, cu piese calme și producție foarte curată.', 4, NULL, NULL),
(4, 7, NULL, 'Mihai', NULL, 'Versuri sensibile și o atmosferă intimă, bun pentru ascultări liniștite.', 4, NULL, NULL),
(5, 9, NULL, 'Ioana', NULL, 'Foarte catchy și ușor de ascultat, merge bine într-o colecție modernă.', 5, NULL, NULL),
(6, 12, NULL, 'Alex', NULL, 'Un album clasic, important pentru zona indie rock.', 5, NULL, NULL),
(7, 14, NULL, 'Elena', NULL, 'Atmosferă poetică și matură, unul dintre cele mai bune din catalog.', 5, NULL, NULL),
(8, 15, NULL, 'Darius', NULL, 'Sound urban și dark, foarte potrivit pentru The Weeknd.', 4, NULL, NULL),
(9, 17, NULL, 'Maria', NULL, 'Album colorat și modern, cu multe piese bune.', 4, NULL, NULL),
(10, 19, NULL, 'Radu', NULL, 'After Hours are o atmosferă excelentă și sună foarte bine pe vinyl.', 5, NULL, NULL),
(11, 20, NULL, 'Teodora', NULL, 'Foarte bun pentru fanii The Weeknd, plin de energie.', 4, NULL, NULL),
(12, 21, NULL, 'Bianca', NULL, 'Album personal și plăcut, cu piese memorabile.', 4, NULL, NULL),
(13, 26, NULL, 'Sorin', NULL, 'Calm, elegant și potrivit pentru ascultare relaxată.', 5, NULL, NULL),
(14, 30, NULL, 'Delia', NULL, 'Un clasic. Merită să fie într-o colecție de vinyl-uri.', 5, NULL, NULL),
(15, 30, NULL, 'Cristian', NULL, 'Album iconic, cu piese foarte cunoscute.', 5, NULL, NULL),
(16, 31, NULL, 'Vlad', NULL, 'Rock clasic, atmosferă vintage și piese foarte bune.', 5, NULL, NULL),
(17, 32, NULL, 'Ana', NULL, 'Album legendar, potrivit pentru orice colecționar.', 5, NULL, NULL),
(18, 34, NULL, 'Laura', NULL, 'Voce puternică și atmosferă retro foarte frumoasă.', 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `utilizatori`
--

CREATE TABLE `utilizatori` (
  `id` int UNSIGNED NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `parola` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `rol` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'user',
  `last_login` datetime DEFAULT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `remember_expires` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `utilizatori`
--

INSERT INTO `utilizatori` (`id`, `username`, `parola`, `rol`, `last_login`, `remember_token`, `remember_expires`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$10$212JGocE4IDNnWWmrtQDEOhKImg7kGDqEhymka2IyL.o6ReXxJI2y', 'admin', '2026-05-28 17:44:52', '39e197bcd20710d6da34b89f2406d7501b4f6d2d86a164ae9f4576334e8c419a', '2026-06-27 17:44:52', NULL, '2026-05-28 17:44:52'),
(2, 'bogdan', '$2y$10$w5WFFx6VFgtNsF7pLO3NK.FEHQz4FTpJgwADHXFHULYfg70KX7gIi', 'user', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `vinyluri`
--

CREATE TABLE `vinyluri` (
  `id` int UNSIGNED NOT NULL,
  `titlu` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `artist` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `gen` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `an_aparitie` int DEFAULT NULL,
  `pret` decimal(10,2) NOT NULL,
  `descriere` text COLLATE utf8mb4_general_ci,
  `imagine` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `video_youtube` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `likes` int NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vinyluri`
--

INSERT INTO `vinyluri` (`id`, `titlu`, `artist`, `gen`, `an_aparitie`, `pret`, `descriere`, `imagine`, `video_youtube`, `likes`, `created_at`, `updated_at`) VALUES
(4, 'Midnight Sun', 'Zara Larsson', 'Pop / Dance-pop', 2025, 159.99, 'Album pop modern, energic, cu vibe de vară și producție dance.', 'assets/images/midnight_sun.png', NULL, 5, NULL, NULL),
(5, 'Eternal Sunshine', 'Ariana Grande', 'Pop / R&B', 2024, 169.99, 'Album elegant, cu influențe pop și R&B, potrivit pentru colecționari.', 'assets/images/eternal_sunshine.png', NULL, 0, NULL, NULL),
(6, 'STUDIO 54', 'NOUA UNȘPE', 'Hip-hop/ Rap/ Pop', 2025, 129.99, 'Album cu vibe modern si urban, inspirat de estetica cluburilor si de energia muzicii actuale, potrivit pentru un catalog variat.', 'assets/images/studio_54.png', NULL, 0, NULL, NULL),
(7, 'The Secret of Us', 'Gracie Abrams', 'Pop', 2024, 149.99, 'Album pop sensibil si personal, cu versuri emotionale si o atmosfera intima, potrivit pentru ascultatori care prefera muzica linistita si expresiva.', 'assets/images/the_secret_of_us.png', NULL, 0, NULL, NULL),
(8, '35', 'Horia Brenciu', 'Jazz / Rock / Pop', 2008, 119.99, 'Album pop romanesc cu influente jazz si swing, potrivit pentru iubitorii de muzica live, energie de scena si piese romanesti mai vechi.', 'assets/images/35.png', NULL, 0, NULL, NULL),
(9, 'Short n’ Sweet', 'Sabrina Carpenter', 'Pop / Dance-pop', 2024, 2024.00, 'Album pop fresh si catchy, cu piese energice si refrene usor de retinut, potrivit pentru o colectie moderna de vinyl-uri.', 'assets/images/short.png', NULL, 0, NULL, NULL),
(10, 'Man’s Best Friend', 'Sabrina Carpenter', 'Pop / Soft rock', 2025, 179.99, 'Album pop modern, cu influente soft rock si dance-pop, potrivit pentru fanii Sabrina Carpenter si pentru ascultari relaxate.', 'assets/images/man.png', NULL, 0, NULL, NULL),
(11, 'Euphories', 'Videoclub', 'Pop / Synth-pop', 2021, 119.99, 'Album synth-pop cu atmosfera nostalgica si retro, potrivit pentru cei care prefera sunete electronice, calme si melodice.', 'assets/images/euphories.png', NULL, 0, NULL, NULL),
(12, 'The Queen Is Dead', 'The Smiths', 'Indie rock / Post-punk', 1986, 149.99, 'Album clasic de indie rock si alternative rock, important pentru istoria muzicii britanice si potrivit pentru colectionarii de vinyl-uri vechi.', 'assets/images/queen.png', NULL, 0, NULL, NULL),
(13, 'Graduation', 'Kanye West', 'Hip-hop / Pop rap', 2007, 169.99, 'Album hip-hop cunoscut pentru productia sa energica si influentele pop, potrivit pentru fanii rap-ului modern si ai albumelor iconice.', 'assets/images/Graduation.png', NULL, 0, NULL, NULL),
(14, 'Norman Fucking Rockwell!', 'Lana Del Rey', 'Soft rock / Alternative pop', 2019, 179.99, 'Album elegant si poetic, cu influente soft rock si alternative pop, apreciat pentru versuri, atmosfera si sound-ul matur.', 'assets/images/norman.png', NULL, 0, NULL, NULL),
(15, 'Beauty Behind the Madness', 'The Weeknd', 'Alternative R&B / Pop', 2015, 159.99, 'Album R&B si pop cu o atmosfera dark si moderna, potrivit pentru fanii The Weeknd si pentru o colectie cu sound urban.', 'assets/images/beauty.png', NULL, 0, NULL, NULL),
(16, 'Vie', 'Doja Cat', 'Pop / Hip-hop / R&B', 2025, 169.99, 'Album modern cu influente pop, hip-hop si R&B, potrivit pentru ascultatori care prefera muzica actuala, ritmata si expresiva.', 'assets/images/vie.png', NULL, 0, NULL, NULL),
(17, 'Planet Her', 'Doja Cat', 'Pop / Hip-hop / R&B', 2021, 159.99, 'Album pop, rap si R&B cu un sound colorat si futurist, potrivit pentru fanii Doja Cat si pentru un catalog modern.', 'assets/images/Doja_Cat_-_Planet_Her.png', NULL, 0, NULL, NULL),
(18, 'Hurry Up Tomorrow', 'The Weeknd', 'Synth-pop / R&B', 2025, 189.99, 'Album cu atmosfera cinematica si influente synth-pop si R&B, potrivit pentru ascultari nocturne si pentru fanii sound-ului The Weeknd.', 'assets/images/The_Weeknd_-_Hurry_Up_Tomorrow.png', NULL, 0, NULL, NULL),
(19, 'After Hours', 'The Weeknd', 'Synth-pop / R&B', 2020, 179.99, 'Album dark, retro si cinematic, cu influente synth-pop si R&B, ideal pentru ascultare pe vinyl datorita atmosferei sale puternice.', 'assets/images/after.png', NULL, 0, NULL, NULL),
(20, 'Starboy', 'The Weeknd', 'R&B / Pop', 2016, 169.99, 'Album pop si R&B cu influente electronice, plin de piese cunoscute si energie moderna, potrivit pentru fanii The Weeknd.', 'assets/images/starboy.png', NULL, 0, NULL, NULL),
(21, 'Thank U, Next', 'Ariana Grande', 'Pop / R&B / Trap', 2019, 159.99, 'Album pop si R&B personal, cu piese emotionale si moderne, potrivit pentru fanii Ariana Grande si pentru ascultari relaxate.', 'assets/images/thank.png', NULL, 0, NULL, NULL),
(22, 'Positions', 'Ariana Grande', 'R&B / Pop', 2020, 149.99, 'Album R&B si pop cu atmosfera romantica si linistita, potrivit pentru ascultari calme si pentru o colectie eleganta de vinyl-uri.', 'assets/images/Ariana_Grande_-_Positions.png', NULL, 0, NULL, NULL),
(23, 'Think Later', 'Tate McRae', 'Pop / Dance-pop', 2023, 139.99, 'Album pop energic, cu influente dance si trap-pop, potrivit pentru ascultatori tineri si pentru un vibe modern.', 'assets/images/think.png', NULL, 0, NULL, NULL),
(24, 'So Close to What', 'Tate McRae', 'Pop / Dance-pop / R&B', 2025, 169.99, 'Album pop si dance-pop cu energie puternica, potrivit pentru fanii Tate McRae si pentru piese moderne, ritmate.', 'assets/images/close.png', NULL, 0, NULL, NULL),
(25, 'Ștefan IV', 'Oscar', 'Hip-hop / Rap', 2024, 119.99, 'Album rap romanesc modern, potrivit pentru fanii hip-hop-ului actual si pentru diversificarea catalogului Vinyl Vibes.', 'assets/images/stefan.png', NULL, 0, NULL, NULL),
(26, 'Evermore', 'Taylor Swift', 'Indie folk / Folk-pop', 2020, 169.99, 'Album indie folk si alternative pop, cu atmosfera calma si povesti lirice, potrivit pentru ascultari linistite pe vinyl.', 'assets/images/evermore.png', NULL, 0, NULL, NULL),
(27, 'Înapoi la Viață', 'Oscar', 'Hip-hop / Rap', 2022, 119.99, 'Album rap romanesc cu o atmosfera personala si moderna, potrivit pentru ascultatorii de hip-hop romanesc.', 'assets/images/inapoi.png', NULL, 0, NULL, NULL),
(28, 'Acasă', 'Irina Rimes', 'Pop românesc', 2022, 129.99, 'Album pop romanesc sensibil si melodic, cu versuri emotionale si atmosfera calda, potrivit pentru fanii Irina Rimes.', 'assets/images/acasa.png', NULL, 0, NULL, NULL),
(29, 'Pastila', 'Irina Rimes', 'Pop / Trap / Pop românesc', 2020, 129.99, 'Album pop romanesc modern, cu influente trap si versuri personale, potrivit pentru un catalog actual de muzica romaneasca.', 'assets/images/pastila.png', NULL, 0, NULL, NULL),
(30, 'Thriller', 'Michael Jackson', 'Pop', 1982, 179.99, 'Album pop clasic, cunoscut la nivel mondial, potrivit pentru orice colectie de vinyl-uri datorita importantei sale in istoria muzicii.', 'assets/images/thriller.png', NULL, 7, NULL, NULL),
(31, 'Rumours', 'Fleetwood Mac', 'Rock', 1977, 149.99, 'Album rock clasic, cu piese memorabile si atmosfera vintage, potrivit pentru colectionarii de vinyl-uri vechi.', 'assets/images/roumors.png', NULL, 0, NULL, NULL),
(32, 'Abbey Road', 'The Beatles', 'Rock', 1969, 169.99, 'Album rock legendar, important in istoria muzicii, potrivit pentru iubitorii de albume clasice si colectii vintage.', 'assets/images/abbey.png', NULL, 0, NULL, NULL),
(33, 'Believe', 'Justin Bieber', 'Pop / R&B / EDM', 2012, 129.99, 'Album pop si R&B din perioada veche a lui Justin Bieber, cu influente dance si piese energice, potrivit pentru fanii artistului.', 'assets/images/believe.png', NULL, 0, NULL, NULL),
(34, 'Back to Black', 'Amy Winehouse', 'Soul / R&B', 2006, 159.99, 'Album soul si R&B cu influente retro, voce puternica si atmosfera melancolica, potrivit pentru ascultare pe vinyl.', 'assets/images/back.png', NULL, 0, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `favorite`
--
ALTER TABLE `favorite`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_user_id_vinyl` (`id_user`,`id_vinyl`),
  ADD KEY `favorite_id_vinyl_foreign` (`id_vinyl`);

--
-- Indexes for table `mesaje`
--
ALTER TABLE `mesaje`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recenzii`
--
ALTER TABLE `recenzii`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recenzii_id_vinyl_foreign` (`id_vinyl`);

--
-- Indexes for table `utilizatori`
--
ALTER TABLE `utilizatori`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `vinyluri`
--
ALTER TABLE `vinyluri`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `favorite`
--
ALTER TABLE `favorite`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mesaje`
--
ALTER TABLE `mesaje`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `recenzii`
--
ALTER TABLE `recenzii`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `utilizatori`
--
ALTER TABLE `utilizatori`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `vinyluri`
--
ALTER TABLE `vinyluri`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorite`
--
ALTER TABLE `favorite`
  ADD CONSTRAINT `favorite_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `utilizatori` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `favorite_id_vinyl_foreign` FOREIGN KEY (`id_vinyl`) REFERENCES `vinyluri` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recenzii`
--
ALTER TABLE `recenzii`
  ADD CONSTRAINT `recenzii_id_vinyl_foreign` FOREIGN KEY (`id_vinyl`) REFERENCES `vinyluri` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
