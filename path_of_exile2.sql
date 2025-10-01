-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 01, 2025 at 11:45 AM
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
-- Database: `path_of_exile2`
--

-- --------------------------------------------------------

--
-- Table structure for table `character`
--

CREATE TABLE `character` (
  `CharacterID` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Level` int(11) NOT NULL DEFAULT 1 CHECK (`Level` >= 1),
  `Exp` bigint(20) NOT NULL DEFAULT 0 CHECK (`Exp` >= 0),
  `PlayerID` int(11) NOT NULL,
  `ClassID` int(11) NOT NULL,
  `LeagueID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `character`
--

INSERT INTO `character` (`CharacterID`, `Name`, `Level`, `Exp`, `PlayerID`, `ClassID`, `LeagueID`) VALUES
(1, 'Char01', 12, 15000, 1, 1, 1),
(2, 'Char02', 15, 25000, 2, 2, 1),
(3, 'Char03', 20, 50000, 3, 3, 1),
(4, 'Char04', 25, 75000, 4, 4, 1),
(5, 'Char05', 30, 120000, 5, 5, 1),
(6, 'Char06', 35, 200000, 6, 6, 1),
(7, 'Char07', 40, 300000, 7, 7, 1),
(8, 'Char08', 18, 40000, 8, 1, 1),
(9, 'Char09', 22, 60000, 9, 2, 1),
(10, 'Char10', 28, 110000, 10, 3, 1),
(11, 'Char11', 33, 180000, 11, 4, 2),
(12, 'Char12', 37, 250000, 12, 5, 2),
(13, 'Char13', 42, 350000, 13, 6, 2),
(14, 'Char14', 48, 500000, 14, 7, 2),
(15, 'Char15', 50, 600000, 15, 1, 2),
(16, 'Char16', 22, 62000, 16, 2, 2),
(17, 'Char17', 29, 115000, 17, 3, 2),
(18, 'Char18', 34, 190000, 18, 4, 2),
(19, 'Char19', 41, 370000, 19, 5, 2),
(20, 'Char20', 45, 480000, 20, 6, 2);

-- --------------------------------------------------------

--
-- Table structure for table `characteritem`
--

CREATE TABLE `characteritem` (
  `CharacterID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL DEFAULT 1 CHECK (`Quantity` >= 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `characteritem`
--

INSERT INTO `characteritem` (`CharacterID`, `ItemID`, `Quantity`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(4, 4, 2),
(5, 5, 1),
(6, 6, 1),
(7, 1, 1),
(8, 2, 1),
(9, 3, 1),
(10, 4, 2),
(11, 5, 1),
(12, 6, 1),
(13, 1, 1),
(14, 2, 1),
(15, 3, 1),
(16, 4, 2),
(17, 5, 1),
(18, 6, 1),
(19, 1, 1),
(20, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `characterquest`
--

CREATE TABLE `characterquest` (
  `CharacterID` int(11) NOT NULL,
  `QuestID` int(11) NOT NULL,
  `Status` enum('Not Started','In Progress','Completed') NOT NULL DEFAULT 'Not Started',
  `CompletionDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `characterquest`
--

INSERT INTO `characterquest` (`CharacterID`, `QuestID`, `Status`, `CompletionDate`) VALUES
(1, 1, 'Completed', '2024-02-01'),
(1, 2, 'In Progress', NULL),
(2, 1, 'Completed', '2024-02-05'),
(3, 3, 'Completed', '2024-02-10'),
(4, 2, 'Not Started', NULL),
(5, 4, 'In Progress', NULL),
(6, 1, 'Completed', '2024-03-01'),
(7, 2, 'Completed', '2024-03-02'),
(8, 3, 'In Progress', NULL),
(9, 4, 'Completed', '2024-03-05'),
(10, 1, 'Completed', '2024-03-10'),
(11, 2, 'Completed', '2024-03-15'),
(12, 3, 'In Progress', NULL),
(13, 4, 'Completed', '2024-03-20'),
(14, 1, 'Completed', '2024-03-25'),
(15, 2, 'Not Started', NULL),
(16, 3, 'Completed', '2024-04-01'),
(17, 4, 'Completed', '2024-04-05'),
(18, 1, 'Completed', '2024-04-10'),
(19, 2, 'Completed', '2024-04-12'),
(20, 3, 'In Progress', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `characterskill`
--

CREATE TABLE `characterskill` (
  `CharacterID` int(11) NOT NULL,
  `SkillID` int(11) NOT NULL,
  `SocketLink` int(11) DEFAULT 0 CHECK (`SocketLink` >= 0),
  `Level` int(11) NOT NULL DEFAULT 1 CHECK (`Level` >= 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `characterskill`
--

INSERT INTO `characterskill` (`CharacterID`, `SkillID`, `SocketLink`, `Level`) VALUES
(1, 1, 0, 5),
(1, 6, 0, 3),
(2, 3, 0, 7),
(2, 7, 0, 4),
(3, 4, 0, 10),
(3, 8, 0, 6),
(4, 5, 0, 12),
(5, 2, 0, 14),
(6, 1, 0, 16),
(7, 3, 0, 20),
(8, 2, 0, 8),
(9, 1, 0, 9),
(10, 5, 0, 15),
(11, 4, 0, 18),
(12, 1, 0, 20),
(13, 3, 0, 22),
(14, 2, 0, 25),
(15, 5, 0, 28),
(16, 4, 0, 10),
(17, 1, 0, 12),
(18, 2, 0, 14),
(19, 3, 0, 16),
(20, 5, 0, 18);

-- --------------------------------------------------------

--
-- Table structure for table `class`
--

CREATE TABLE `class` (
  `ClassID` int(11) NOT NULL,
  `ClassName` varchar(50) NOT NULL,
  `AscendancyType` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class`
--

INSERT INTO `class` (`ClassID`, `ClassName`, `AscendancyType`) VALUES
(1, 'Marauder', 'Juggernaut'),
(2, 'Ranger', 'Deadeye'),
(3, 'Witch', 'Necromancer'),
(4, 'Duelist', 'Slayer'),
(5, 'Templar', 'Inquisitor'),
(6, 'Shadow', 'Trickster'),
(7, 'Scion', 'Ascendant');

-- --------------------------------------------------------

--
-- Table structure for table `item`
--

CREATE TABLE `item` (
  `ItemID` int(11) NOT NULL,
  `ItemName` varchar(100) NOT NULL,
  `Rarity` enum('Normal','Magic','Rare','Unique','Legendary') NOT NULL DEFAULT 'Normal',
  `Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `item`
--

INSERT INTO `item` (`ItemID`, `ItemName`, `Rarity`, `Type`) VALUES
(1, 'Iron Sword', 'Normal', 'Weapon'),
(2, 'Bronze Shield', 'Magic', 'Shield'),
(3, 'Wizard Hat', 'Rare', 'Helmet'),
(4, 'Leather Boots', 'Normal', 'Boots'),
(5, 'Gold Ring', 'Unique', 'Accessory'),
(6, 'Dragon Staff', 'Legendary', 'Weapon');

-- --------------------------------------------------------

--
-- Table structure for table `league`
--

CREATE TABLE `league` (
  `LeagueID` int(11) NOT NULL,
  `LeagueName` varchar(100) NOT NULL,
  `StartDate` date NOT NULL,
  `EndDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `league`
--

INSERT INTO `league` (`LeagueID`, `LeagueName`, `StartDate`, `EndDate`) VALUES
(1, 'Crucible', '2024-01-01', '2024-03-31'),
(2, 'Sanctum', '2024-04-01', '2024-06-30');

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `PlayerID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `JoinDate` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `player`
--

INSERT INTO `player` (`PlayerID`, `Username`, `Email`, `JoinDate`) VALUES
(1, 'Exile01', 'exile01@mail.com', '2024-01-05'),
(2, 'Exile02', 'exile02@mail.com', '2024-01-10'),
(3, 'Exile03', 'exile03@mail.com', '2024-02-01'),
(4, 'Exile04', 'exile04@mail.com', '2024-02-15'),
(5, 'Exile05', 'exile05@mail.com', '2024-02-20'),
(6, 'Exile06', 'exile06@mail.com', '2024-03-01'),
(7, 'Exile07', 'exile07@mail.com', '2024-03-05'),
(8, 'Exile08', 'exile08@mail.com', '2024-03-10'),
(9, 'Exile09', 'exile09@mail.com', '2024-03-15'),
(10, 'Exile10', 'exile10@mail.com', '2024-03-20'),
(11, 'Exile11', 'exile11@mail.com', '2024-04-01'),
(12, 'Exile12', 'exile12@mail.com', '2024-04-05'),
(13, 'Exile13', 'exile13@mail.com', '2024-04-10'),
(14, 'Exile14', 'exile14@mail.com', '2024-04-15'),
(15, 'Exile15', 'exile15@mail.com', '2024-04-20'),
(16, 'Exile16', 'exile16@mail.com', '2024-05-01'),
(17, 'Exile17', 'exile17@mail.com', '2024-05-05'),
(18, 'Exile18', 'exile18@mail.com', '2024-05-10'),
(19, 'Exile19', 'exile19@mail.com', '2024-05-15'),
(20, 'Exile20', 'exile20@mail.com', '2024-05-20');

-- --------------------------------------------------------

--
-- Table structure for table `quest`
--

CREATE TABLE `quest` (
  `QuestID` int(11) NOT NULL,
  `QuestName` varchar(100) NOT NULL,
  `Act` int(11) NOT NULL CHECK (`Act` >= 1),
  `Reward` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quest`
--

INSERT INTO `quest` (`QuestID`, `QuestName`, `Act`, `Reward`) VALUES
(1, 'Breaking Some Eggs', 1, 'Skill Gem'),
(2, 'The Caged Brute', 1, 'Support Gem'),
(3, 'A Fixture of Fate', 3, 'Book of Skill'),
(4, 'Eternal Nightmare', 4, 'Passive Point');

-- --------------------------------------------------------

--
-- Table structure for table `skill`
--

CREATE TABLE `skill` (
  `SkillID` int(11) NOT NULL,
  `SkillName` varchar(100) NOT NULL,
  `Type` enum('Active','Support') NOT NULL,
  `RequiredLevel` int(11) NOT NULL CHECK (`RequiredLevel` >= 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill`
--

INSERT INTO `skill` (`SkillID`, `SkillName`, `Type`, `RequiredLevel`) VALUES
(1, 'Fireball', 'Active', 1),
(2, 'Ice Nova', 'Active', 12),
(3, 'Lightning Arrow', 'Active', 10),
(4, 'Raise Zombie', 'Active', 5),
(5, 'Leap Slam', 'Active', 8),
(6, 'Added Fire Damage', 'Support', 1),
(7, 'Faster Casting', 'Support', 8),
(8, 'Minion Damage', 'Support', 10);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `character`
--
ALTER TABLE `character`
  ADD PRIMARY KEY (`CharacterID`),
  ADD KEY `idx_character_player` (`PlayerID`),
  ADD KEY `idx_character_class` (`ClassID`),
  ADD KEY `idx_character_league` (`LeagueID`),
  ADD KEY `idx_character_name` (`Name`);

--
-- Indexes for table `characteritem`
--
ALTER TABLE `characteritem`
  ADD PRIMARY KEY (`CharacterID`,`ItemID`),
  ADD KEY `idx_charitem_character` (`CharacterID`),
  ADD KEY `idx_charitem_item` (`ItemID`);

--
-- Indexes for table `characterquest`
--
ALTER TABLE `characterquest`
  ADD PRIMARY KEY (`CharacterID`,`QuestID`),
  ADD KEY `idx_charquest_character` (`CharacterID`),
  ADD KEY `idx_charquest_quest` (`QuestID`),
  ADD KEY `idx_charquest_status` (`Status`);

--
-- Indexes for table `characterskill`
--
ALTER TABLE `characterskill`
  ADD PRIMARY KEY (`CharacterID`,`SkillID`),
  ADD KEY `idx_charskill_character` (`CharacterID`),
  ADD KEY `idx_charskill_skill` (`SkillID`);

--
-- Indexes for table `class`
--
ALTER TABLE `class`
  ADD PRIMARY KEY (`ClassID`),
  ADD UNIQUE KEY `ClassName` (`ClassName`),
  ADD KEY `idx_class_name` (`ClassName`);

--
-- Indexes for table `item`
--
ALTER TABLE `item`
  ADD PRIMARY KEY (`ItemID`),
  ADD KEY `idx_item_name` (`ItemName`),
  ADD KEY `idx_item_type` (`Type`);

--
-- Indexes for table `league`
--
ALTER TABLE `league`
  ADD PRIMARY KEY (`LeagueID`),
  ADD UNIQUE KEY `LeagueName` (`LeagueName`,`StartDate`),
  ADD KEY `idx_league_name` (`LeagueName`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`PlayerID`),
  ADD UNIQUE KEY `Username` (`Username`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `quest`
--
ALTER TABLE `quest`
  ADD PRIMARY KEY (`QuestID`),
  ADD KEY `idx_quest_name` (`QuestName`);

--
-- Indexes for table `skill`
--
ALTER TABLE `skill`
  ADD PRIMARY KEY (`SkillID`),
  ADD UNIQUE KEY `SkillName` (`SkillName`),
  ADD KEY `idx_skill_name` (`SkillName`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `character`
--
ALTER TABLE `character`
  MODIFY `CharacterID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `class`
--
ALTER TABLE `class`
  MODIFY `ClassID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `item`
--
ALTER TABLE `item`
  MODIFY `ItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `league`
--
ALTER TABLE `league`
  MODIFY `LeagueID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `PlayerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `quest`
--
ALTER TABLE `quest`
  MODIFY `QuestID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `skill`
--
ALTER TABLE `skill`
  MODIFY `SkillID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `character`
--
ALTER TABLE `character`
  ADD CONSTRAINT `fk_character_class` FOREIGN KEY (`ClassID`) REFERENCES `class` (`ClassID`),
  ADD CONSTRAINT `fk_character_league` FOREIGN KEY (`LeagueID`) REFERENCES `league` (`LeagueID`),
  ADD CONSTRAINT `fk_character_player` FOREIGN KEY (`PlayerID`) REFERENCES `player` (`PlayerID`) ON DELETE CASCADE;

--
-- Constraints for table `characteritem`
--
ALTER TABLE `characteritem`
  ADD CONSTRAINT `fk_charitem_character` FOREIGN KEY (`CharacterID`) REFERENCES `character` (`CharacterID`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_charitem_item` FOREIGN KEY (`ItemID`) REFERENCES `item` (`ItemID`);

--
-- Constraints for table `characterquest`
--
ALTER TABLE `characterquest`
  ADD CONSTRAINT `fk_charquest_character` FOREIGN KEY (`CharacterID`) REFERENCES `character` (`CharacterID`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_charquest_quest` FOREIGN KEY (`QuestID`) REFERENCES `quest` (`QuestID`);

--
-- Constraints for table `characterskill`
--
ALTER TABLE `characterskill`
  ADD CONSTRAINT `fk_charskill_character` FOREIGN KEY (`CharacterID`) REFERENCES `character` (`CharacterID`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_charskill_skill` FOREIGN KEY (`SkillID`) REFERENCES `skill` (`SkillID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
