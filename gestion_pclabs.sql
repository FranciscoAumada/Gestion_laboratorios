-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2025 at 10:16 PM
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
-- Database: `gestion_pclabs`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `modificarEnMasa` ()   BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE table_name VARCHAR(255);
    DECLARE sql_stmt TEXT;

    DECLARE cur CURSOR FOR
        SELECT TABLE_NAME
        FROM information_schema.TABLES
        WHERE TABLE_SCHEMA = 'gestion_pclabs'
          AND TABLE_NAME LIKE 'laboratorio_%';

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO table_name;
        IF done THEN
            LEAVE read_loop;
        END IF;

        SET @sql_stmt = CONCAT('ALTER TABLE gestion_pclabs.', table_name, ' ADD A_REPARAR BOOLEAN;');
        PREPARE stmt FROM @sql_stmt;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_1`
--

CREATE TABLE `laboratorio_1` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laboratorio_1`
--

INSERT INTO `laboratorio_1` (`ID_PC`, `NUMERO_PC`, `ESTADO_GABINETE`, `ESTADO_SO`, `ESTADO_PERIFERICOS`, `MOTHER`, `CPU`, `GPU`, `RAM`, `ALMACENAMIENTO`, `A_REPARAR`) VALUES
('LAB01-01', 1, 'Correcto', 'Correcto', 'No tiene Mouse', 'asrock b450 steel legend', 'Raizen 3 3200 G', 'Integrada', '6GB', '200GB', 1),
('LAB01-02', 2, 'Correcto', 'No prende la computadora', 'Correcto', 'asrock a320m-hdv', 'Intel celeron n4020', 'UHD Graphics 600', '7GB', '526GB', 1);

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_2`
--

CREATE TABLE `laboratorio_2` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laboratorio_2`
--

INSERT INTO `laboratorio_2` (`ID_PC`, `NUMERO_PC`, `ESTADO_GABINETE`, `ESTADO_SO`, `ESTADO_PERIFERICOS`, `MOTHER`, `CPU`, `GPU`, `RAM`, `ALMACENAMIENTO`, `A_REPARAR`) VALUES
('LAB02-01', 1, 'Correcto', 'Correcto', 'Correcto', 'asrock b450m-hdv', 'Intel core 2-duo', 'Integrada', '2GB', '128GB', 0);

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_3`
--

CREATE TABLE `laboratorio_3` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_4`
--

CREATE TABLE `laboratorio_4` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_5`
--

CREATE TABLE `laboratorio_5` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_6`
--

CREATE TABLE `laboratorio_6` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_7`
--

CREATE TABLE `laboratorio_7` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_8`
--

CREATE TABLE `laboratorio_8` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_9`
--

CREATE TABLE `laboratorio_9` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laboratorio_9`
--

INSERT INTO `laboratorio_9` (`ID_PC`, `NUMERO_PC`, `ESTADO_GABINETE`, `ESTADO_SO`, `ESTADO_PERIFERICOS`, `MOTHER`, `CPU`, `GPU`, `RAM`, `ALMACENAMIENTO`, `A_REPARAR`) VALUES
('LAB09-01', 1, 'Correcto', 'Correcto', 'Correcto', 'asrock a320m-hdv', 'Ryzen 5 4600G', 'Integrados', '8', '256gb ssd', 0);

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_10`
--

CREATE TABLE `laboratorio_10` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_11`
--

CREATE TABLE `laboratorio_11` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_12`
--

CREATE TABLE `laboratorio_12` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_13`
--

CREATE TABLE `laboratorio_13` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratorio_14`
--

CREATE TABLE `laboratorio_14` (
  `ID_PC` varchar(100) NOT NULL,
  `NUMERO_PC` int(11) NOT NULL,
  `ESTADO_GABINETE` varchar(350) NOT NULL,
  `ESTADO_SO` varchar(300) NOT NULL,
  `ESTADO_PERIFERICOS` varchar(300) NOT NULL,
  `MOTHER` varchar(100) NOT NULL,
  `CPU` varchar(100) NOT NULL,
  `GPU` varchar(100) DEFAULT NULL,
  `RAM` varchar(100) NOT NULL,
  `ALMACENAMIENTO` varchar(150) NOT NULL,
  `A_REPARAR` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `laboratorio_1`
--
ALTER TABLE `laboratorio_1`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_2`
--
ALTER TABLE `laboratorio_2`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_3`
--
ALTER TABLE `laboratorio_3`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_4`
--
ALTER TABLE `laboratorio_4`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_5`
--
ALTER TABLE `laboratorio_5`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_6`
--
ALTER TABLE `laboratorio_6`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_7`
--
ALTER TABLE `laboratorio_7`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_8`
--
ALTER TABLE `laboratorio_8`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_9`
--
ALTER TABLE `laboratorio_9`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_10`
--
ALTER TABLE `laboratorio_10`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_11`
--
ALTER TABLE `laboratorio_11`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_12`
--
ALTER TABLE `laboratorio_12`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_13`
--
ALTER TABLE `laboratorio_13`
  ADD PRIMARY KEY (`ID_PC`);

--
-- Indexes for table `laboratorio_14`
--
ALTER TABLE `laboratorio_14`
  ADD PRIMARY KEY (`ID_PC`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
