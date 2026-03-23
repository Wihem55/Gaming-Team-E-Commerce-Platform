-- phpMyAdmin SQL Dump
-- version 5.2.1
 
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 04 mai 2023 à 03:26
-- Version du serveur : 10.4.28-MariaDB
-- Version de PHP : 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gamingx`
--

-- --------------------------------------------------------

--
-- Structure de la table `items`
--

CREATE TABLE `items` (
  `ItemID` int(11) NOT NULL,
  `Name` varchar(64) NOT NULL,
  `Description` varchar(512) NOT NULL,
  `Category` int(11) NOT NULL,
  `SellingPrice` float NOT NULL,
  `QuantityInStock` int(11) NOT NULL,
  `Image` varchar(512) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `items`
--

INSERT INTO `items` (`ItemID`, `Name`, `Description`, `Category`, `SellingPrice`, `QuantityInStock`, `Image`) VALUES
(3, 'PC DE BUREAU GAMER MYTEK AMD RYZEN 5 8GO 240GO SSD - NOIR', 'Processeur: AMD Ryzen™ 5 PRO 5650GE (3.4 GHz up to 4.4 GHz Turbo max, 16Mo Mémoire cache, Hexa-Core) - Système d\'exploitation: FreeDos - Mémoire RAM: Goodram 8Go DDR4 3200MHz - Disque Dur: GOODRAM Disque SSD 240Go SATA III - Refroidisseur CPU : AMD Wraith Stealth - Carte mère: ASUS PRIME A520M-K - Boitier SOG DEATHMATCH3 mini tower case x2 ARGB FANS 120mm with controller (M-ATX /ITX ONLY) - NJOY ALIMENTATION TITAN+ 500W 80+ BRONZE 80+ Active PFC/FLAT CABLES/SMART FAN CONTROL/LOW NOISE - Dimensions: 358 x175', 0, 1315, 29, 'pc1.jpg'),
(4, 'PC DE BUREAU GAMER LENOVO LÉGION T5 26IOB6 I7 11È GÉN 24GO RTX 3', 'Processeur: Intel Core i7-11700 (2,50 GHz up to 4,90 GHz Turbo max ,16Mo de Mémoire Cache, Octa-Core) - Système d\'exploitation: FreeDos - Mémoire RAM: 24 Go DDR4-3200 - Disque Dur: 1 To SSD - Carte Graphique: NVIDIA GeForce RTX 3070 (8Go de mémoire dédiée GDDR6) avec Wi-Fi, Bluetooth, 4x USB 3.2 Gen 1, 2xUSB 2.0, 1x USB-C 3.2 Gen 2, 1xRJ-45, 1x casque (3,5 mm), 1x microphone (3,5 mm) et 3x sortie audio - Couleur: Noir - Garantie: 2 ans                        ', 0, 5209, 15, 'pc2.jpg'),
(5, 'PROCESSEUR AMD RYZEN™ 5-5600X, 6 CORE, 12 FILS, 35MO SMART CACHE', 'Processeur AMD RYZEN-5 5600X, 6 Core, 12 Fils, 35Mo de cache intelligent, 3,7GHz Up to  4,6GHz, TDP par défaut: 65W, Version PCI Express® PCIe 4.0, Type de mémoire système: DDR4 Jusqu\'à 3200MHz, PORT DE PROCESSEUR COMPATIBLE: Socket AM4.     ', 2, 720, 20, 'h1.jpg'),
(6, 'PC DE BUREAU GAMER DELL ALIENWARE AURORA R13 I7 12È GÉN 32GO RTX', 'Graphic Card : GIGABYTE GeForce RTX™ 3060 12GB Processeur: Intel Core i7-12700KF (3,60 GHz up to 5,00 GHz Turbo max, 25 Mo de Mémoire Cache, 12-Cores) - Système d\'exploitation: Windows 11 - Mémoire RAM: 32 Go DDR5 - Disque Dur: 1To + 512Go SSD - Carte Graphique: NVIDIA GeForce RTX 3080 (10Go de mémoire dédiée GDDR6X) avec 5x USB 3.2 Gen 1, 4x USB 2.0, 2x USB 3.2 Gen 2 Type-C, 1x USB 3.2 Gen 2x2 Type-C, 1x RJ45, 1x HDMI 2.1, 3x DisplayPort 1.4, 1x port d\'entrée, 1x entrée audio/prise microphone, 1x prise cas', 0, 6000, 35, 'pc3.jpg'),
(8, 'VOLANT THRUSTMASTER TX RACING WHEEL LEATHER EDITION', '                          THRUSTMASTER TX Racing Wheel LEATHER EDITION, Volant + 3 pédales, Type de transfert: Filaire, Plates-formes de jeux prises en charge: PC, Microsoft Xbox, XBOX, Technologie: TX Servo Base : Retour de force Next-Gen 900°, Servomoteur brushless, Mécanisme à double courroie, Technologie H.E.A.R.T, Matériau du boîtier/corps: Pédales T3PA avec tête 100% métal, Roue en cuir.\r\n\r\nCouleurs: Black                               ', 1, 2099, 25, 's1.jpg'),
(10, 'PC DE BUREAU GAMER MSI MAG INFINITE S3 I5 11È GÉN 16GO GTX 1660', 'Processeur: Intel Core i5-11400F (2,60 GHz up to 4,40 GHz Turbo max , 12Mo de Mémoire Cache, Hexa-Core) - Système d\'exploitation: Windows 10 Famille - Mémoire RAM: 16 Go DDR4 - Disque Dur: 512Go SSD - Carte Graphique: NVIDIA GeForce GTX 1660 (6Go de mémoire dédiée) avec Wi-Fi, Bluetooth ,1xUSB 3.2 Gen1 Type-C, 3x USB 3.2 Gen1 Type-A ,4x USB 2.0 Type-A,1x sortie HDMI,1x RJ45,1x entrée micro,1x sortie casque,1x port combo PS/2,1x VGA (D-sub),1x sortie Display Port1,3x prises audio - Garantie: 2 ans', 0, 2500, 50, 'pc4.jpg'),
(11, 'CHAISE GAMER MSI MAG CH120 X, FULL BLACK WITH RED', 'Chaise Gamer MSI MAG CH120 X; une assise confortable avec un dossier baquet (la colonne vertébrale reste naturellement alignée), Mousse moulée à haute densité: 40-45kg/m3, Repose main ajustable 4D, Dossier inclinable à 180°, Supporte une charge de 150kg, Roulettes de 72mm avec système de verrouillage, Vérin à gaz certifié de classe4, Livré avec deux coussins.\r\nGarantie: 1an', 1, 1120, 10, 's2.jpg'),
(13, 'CASQUE GAMING SPIRIT OF GAMER XPERT H1100 SANS FIL - SON VIRTUEL', '  SPIRIT OF GAMER XPERT H1100 Casque avec Microphone sans fil - SON VIRTUEL 7.1 - Pilptes 50MM - RF 2,4GHZ - Rétroéclairage LED Blanc - Jack 3.5MM + USB\r\n\r\n    ', 1, 274, 15, 's3.jpg'),
(14, 'CARTE GRAPHIQUE MSI RADEON RX 6600 XT MECH 2X 8G OC', 'MSI Radeon RX 6600 XT MECH 2X 8G OC - carte graphique - Radeon RX 6600 XT - 8 Go - Type de bus : PCI Express 4.0 x16 (x8 mode) - Vitesse de la mémoire : 16 Gbits/s - Horloge boostée : 2602 MHz - Interface mémoire : 128-bit - Interfaces : 3 x DisplayPort- HDMI', 2, 1200, 2, 'h3.jpg'),
(15, 'CASQUE MICRO MSI IMMERSE GH20\r\n', '   Profitez de vos meilleurs jeux dans de bonnes conditions avec le casque-micro Immerse GH20 signé MSI. Derrière son look gaming assumé, vous entendrez vos ennemis avant qu\'ils ne vous voient grâce à un son limpide et détaillé via ses transducteurs néodyme 40 mm.         ', 1, 99, 15, 's4.jpg'),
(16, 'PROCESSEUR INTEL® CORE™ I9-13900KS , 24 CORES, 36M CACHE, UP TO ', '                                                      Processeur Intel® Core™ I9-13900KS, 24 Cores, Nbr total de fils: 32, Fréquence de base: 3,20GHz, Fréquence turbo max: 6,00GHz, 36Mo de cache intelligent Intel®,  Contrôleur mémoire: DDR4 / DDR5, Révision PCI Express PCI-E 5. 0 & 4.0, Puissance de base (TDP): 150W, Puissance turbo max: 253W, Contrôleur graphique intégré: oui                                               ', 2, 2850, 15, 'h2.jpg'),
(17, 'CASQUE MICRO MSI DS502', ' Profitez pleinement de vos meilleurs jeux avec le casque-micro DS502 signé MSI. Derrière son look résolument gaming mêlant le noir et le rouge, il intègre deux larges transducteurs de 40 mm pour vous faire profiter d\'une bonne qualité audio.           ', 1, 195, 15, 's5.jpg'),
(18, 'BARETTE MÉMOIRE PATRIOT VIPER STEEL RGB V4S CL20 3600MHZ -32GO (', '   Barette Mémoire PATRIOT VIPER STEEL CL20 RGB\r\n\r\n*Capacité: 32Go\r\n*Disposition de la mémoire (modules x dimensions): 2x16Go\r\n*Type de mémoire interne: DDR4\r\n*Fréquence de la mémoire: 3600 MHz                ', 2, 608, 18, 'h8.jpg'),
(19, 'CLAVIER MÉCANIQUE XTRFY K5 RGB COMPACT -TRANSPARENT BLANC', ' Clavier gaming filaire XTRFY, format compact TKL, interrupteurs mécaniques, switches Kailh Red RGB remplaçables à chaud, Ultra-personnalisable, 100% Anti-ghosting, Technologie Super-Scan, Stabilisateurs: Monté sur circuit imprimé, pré-lubrifié, Câble: 2m tressé, détachable USB-C vers USB-A.\r\n\r\nPoids: 841 gr', 1, 349, 15, 's11.jpg'),
(21, 'CARTE GRAPHIQUE ASUS TUF GEFORCE RTX 4070 TI 12GO GDDR6X', '      NVIDIA GeForce RTX4070Ti, Mémoire vidéo: 12Go de mémoire GDDR6X, Norme d\'autobus: PCI Express 4.0, OpenGL®4.6, Horloge moteur OC: 2640MHz, Noyau CUDA: 7680, Interface mémoire: 192 bits, Résolution numérique maximale: 7680 x 4320, Alimentation recommandée: 750W, Connecteurs: 1 x 16 broches.           ', 2, 3500, 10, 'h4.jpg'),
(22, 'WEBCAM LOGITECH C922 PRO\r\n', 'Connectez-vous avec une clarté supérieure chaque fois que vous passez en direct sur des chaînes comme Twitch et YouTube. Diffusez tout ce que vous voulez dans votre choix: Full 1080p à 30 ips ou Hyperfast HD 720p à 60 ips. Diffusez magistralement avec un son fiable sans chute, une mise au point automatique et un champ de vision de 78 degrés. Comprend une licence XSplit premium          ', 1, 529, 15, 's12.jpg'),
(23, 'RAZER DEATHADDER V2', 'Souris Gamer RAZER DEATHADDER  V2 - Technologie de Connectivité: Filaire - Interface avec l\'ordinateur: USB - Nombre de boutons: 8 boutons programmables - Résolution optique: 20000 DPI - Câble Razer™ Speedflex - Accélération: 50 g - Vitesse max: 650 ips - Switches optiques Razer \r\n70 millions de clics- Rétroéclairage Razer Chroma - Patins 100% en PTFE pour une glisse sur n\'importe quelle surface - Tactilité Instinctive de la Roue de Défilement - Enregistrez et stockez jusqu\'à 5 configurations de profil dans', 1, 239, 20, 's15.jpg'),
(24, 'MSI Optix MPG341CQR Smart RGB Curved Gaming Monitor (34\')', '                  34 inch 3440x1440 Frameless design – Ultimate gameplay experience. 178° wide view angle. HDR 400 - Stunning Visuals with the Most Criterion Format. 1ms response time - eliminate screen tearing and choppy frame rates. 144Hz Refresh Rate – The real smooth gaming. Curved Gaming display (1800R) – The best gameplay immersion. UWQHD High Resolution - Game titles will even look better, displaying more details due to the UWQHD resolution.                ', 1, 2888, 15, 's13.jpg'),
(25, 'MICROPHONE MSI IMMERSE GV60 STREAMING MIC\r\n', 'MICRO DE STREAMING MSI IMMERSE GV60, RÉPONSE EN FRÉQUENCE DU MICROPHONE: 20 – 20 000Hz, SENSIBILITÉ DU MICROPHONE: 36 (±3)dB, IMPÉDANCE MICROPHONE: ≦ 2,2 KΩ, TAUX D\'ÉCHANTILLONNAGE: 96kHz, DÉBIT BINAIRE: 24 bits, INTERFACE: Sortie: USB-C / Casque: 3,5 mm - CADRANS DE COMMANDE: Commutateur de motif/volume du microphone/volume du casque/muet.\r\n\r\nDimensions : 270x110x110mm\r\n\r\nCouleur : Noir', 1, 450, 20, 's10.jpg'),
(28, 'TAPIS DE SOURIS GAMING MSI AGILITY GD70', 'Tapis de souris gaming MSI Agility GD70 de largeur: 900 mm, Profondeur: 400 mm. Couleur Noir', 1, 99, 2, 's9.jpg'),
(32, 'TAPIS GAMING SPIRIT OF GAMER LED RGB 10 MODES XXL', 'Tapis Gaming Spirit of Gamer RGB Design durable avec sa bordure rétro-éclairée cousue +3 mm d\'épaisseur, la conception micro texturé offre une expérience de glisse rapide et un confort ultime avec une base antidérapante texturée pour une meilleure stabilité. #TAILLE XXL.                ', 1, 105, 17, 's8.jpg'),
(33, 'SEAGATE DISQUE BARRACUDA 4TB SATA 3', ' Disque dur interne 4 To - Cache : 256 Mo - Débit de transfert interne : 180 Mo/s - Consommation : 5.0 W - Dimensions : 146.99 x 101.85 x 20.2 mm - Poids : 490 g    ', 2, 350, 310, 'h7.jpg'),
(34, 'CARTE MÈRE ASROCK Z690 PHANTOM GAMING - ATX - SOCKET LGA 1700', 'Carte mère ASRock Z690 PHANTOM GAMING, TYPE DE CHIPSET: Intel® Z690, FORMAT: ATX, PORT DU PROCESSEUR: Socket AM5, Processeurs Compatibles: Ryzen, Taille de RAM maximum: 128Go, (4 emplacements DIMM DDR4), Ports de stockage: 4x SATA 3 6.0 Gb/s, 3 x Hyper M.2.', 2, 637, 50, 'h6.jpg'),
(35, 'SOURIS SPIRIT OF GAMER XPERT M100 RGB', 'souris Spirit of Gamer Xpert M100 RGB, Résolution ajustable jusqu\'à 12400 DPI, 8 boutons programmables, Poids 73 grammes.', 1, 68, 28, 's7.jpg'),
(36, 'SOURIS GAMING XTRFY MZ1RGB BLACK TRANSPARENT', 'Conçue en collaboration avec le Youtubeur Rocket Jump Ninja, la souris filaire Xtrfy MZ1 vous aide à venir à bout de tous vos adversaires. Offrant une prise en main exceptionnelle, elle est également dotée d\'un capteur optique Pixart 3389 de 16000 dpi réglable à tout moment et de 6 boutons.AN123', 1, 239, 30, 's6.jpg'),
(38, 'CARTE MERE MSI MPG Z590 GAMING CARBON WIFI', 'Carte-mère - ATX - Socket LGA1200 - Type de chipset : Intel Z59 - Processeurs Compatibles : (prise en charge les processeurs Intel Core de 11 ème et 10 ème génération/Pentium Gold/Celeron) - 4x DDR4 - SATA 6Gb/s + M.2 PCI-E NVMe - USB 3.2 - PCI-Express 4.0 16x - Wi-Fi 6E - LAN 2.5 GbE ', 2, 1060, 50, 'h5.jpg'),
(39, '\r\nPC DE BUREAU GAMER MYTEK I3 10È GÉN 8GO GTX 1650 VENTUS XS OC', 'Processeur: Intel Core i3-10100F (3,60 GHz up to 4,30 GHz Turbo max, 6Mo Mémoire cache,Quad-Core) - Système d\'exploitation: FreeDos - Mémoire RAM: TEAM GROUP  ELITE 8Go DDR4 3200- Disque Dur: TEAM GROUP CX2 SSD 2.5\" 256 Go - Carte mère: MSI H510M-A-PRO Micro-ATX - Carte graphique: MSI GEFORCE GTX 1650 VENTUS XS OC (4 Go de mémoire dédiée DDR6) - Boîtier XIGMATEK Mini Tour ATX 4V RGB - XIGMATEK BLOC D\'ALIMENTATION ATX/600 W - 80PLUS WHITE - Dimensions: 370 x 185 x 390 mm - Couleur: Noir - Garantie: 1 an\r\n\r\n', 0, 1409, 10, 'pc5.jpg'),
(40, 'PC DE BUREAU GAMER MSI MPG RIDENT A ,I5-11ÈME,16GO,512GO SSD,GTX', 'Processeur Intel® Core™ I5-11400F Hexa-core(2.60GHz Up To 4.40GHz,12MB Intel® Smart Cache),Mémoire RAM 16Go DDR4,Disque Dur 512Go SSD,Carte graphique Nvidia Geforce GTX1660 VENTUS 6Go ,Wi-Fi,Bluetooth,2x USB 3.2 Gen 1 Type-C, 4x USB 3.2 Gen 1 Type-A,1xUSB 2.0 Type-A,1xHDMI 1.4,1xRJ45,1x Entrée micro,1x Sortie casque,Clavier & Souris Filaire\r\n\r\nCouleur:Black\r\n\r\nSystème:Windows 10 Home', 0, 4200, 10, 'pc6.jpg'),
(55, 'PC DE BUREAU GAMER ASUS ROG STRIX G15DK-53600X0350 R5-3600X,GTX1', 'Processeur  AMD Ryzen 5-3600X Hexa-core(3.80GHz up to 4.40GHz, 35MB total cache),Mémoire RAM 32Go DDR4 , Disque dur 256Go SSD, Carte graphique NVIDIA GeForce GTX 1660 TI  6Go GDDR6,Clavier(FR)+Souris.\r\n\r\nCouleur: Black\r\n\r\nSystème: FreeDos', 0, 3389, 8, 'pc8.jpg'),
(82, 'PC DE BUREAU GAMER ASUS ROG STRIX G10CE I5-10400F,RTX3070, W10', 'Processeur Intel® Core™ i5-10400F Hexa-core (2.90GHz up to 4.30GHz, 12MB total cache),Mémoire RAM 16Go DDR4 (2x8Go), Disque dur 256Go SSD, Carte graphique NVIDIA GeForce RTX 3070 avec 8Go de mémoire GDDR6,Clavier(FR)+Souris.\r\n\r\nCouleur: Grey \r\n\r\nSystème: Windows 10 Home', 0, 4339, 7, 'pc7.jpg');

-- --------------------------------------------------------

--
-- Structure de la table `members`
--

CREATE TABLE `members` (
  `MemberID` int(11) NOT NULL,
  `Username` varchar(64) NOT NULL,
  `Password` varchar(512) NOT NULL,
  `Email` varchar(64) NOT NULL,
  `PrivilegeLevel` int(11) NOT NULL DEFAULT 0,
  `RegisteredDate` date DEFAULT NULL,
  `Attempt` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `members`
--

INSERT INTO `members` (`MemberID`, `Username`, `Password`, `Email`, `PrivilegeLevel`, `RegisteredDate`, `Attempt`) VALUES
(2, 'admin', '$2y$10$wq746a0dn0wmcPzHXfEMhe80xZQc9/1PBJID9Ri4AHbfmwT9xn9Xi', 'admin@gmail.com', 1, '2023-04-27', 0),
(5, 'eeeee', '$2y$10$GlhvBkMPi19b3tGoGUzEzOu3GDazDogOzd.eoAvNc0ID8PB9n7E7K', 'test@gmail.com', 0, '2023-05-01', 0),
(6, 'donix', 'donix', 'donix@gmail.com', 0, '2023-04-25', 0),
(7, 'yoo', '$2y$10$YZJ3hA4zgVjaKdMJHR5EWuUk8ujPDlqXP7IzEd.kD9.lLcUAbH5Su', 'yoo3@gmail.com', 0, '2023-04-28', 0),
(8, 'ahmed', 'ahmed', 'ahmed@gmail.com', 0, '2023-04-30', 0),
(9, 'test5', '$2y$10$CYsI.DmaPc5EXpjRRfQTIeYkbC0ngtucxVHRHgV5SJ0z1/2cwB4mu', 'test5@gmail.com', 0, '2023-04-26', 0),
(10, 'ggg', '$2y$10$ieSbXKrOc4tmF.kSUtTCyO69Xp13lNCs.Fl.agTLYm3N0FAKdRWkC', 'ggg@gmail.com', 0, '2023-04-30', 0),
(15, 'hello', '$2y$10$wYZtt0RY/443JBq5UO0iGuDbUia/lIEWI0/iSGrDJ4Yrv3WpD5J1.', 'hhhhh@gmail.com', 0, '2023-04-30', 0),
(16, 'test8', '$2y$10$qYaWx7z6VHxgBtQxLm7leuo2sKv76Cg28UhmJaKZiF0eHXiMMcKCa', 'test8@gmail.com', 0, '2023-04-27', 0),
(19, 'test9', '$2y$10$VDEN6GE/49oMJ6GIwCL/2Op6K6iTeuZbbf7QFn8Oj7WTPzTG3E2Nq', 'test9@gmail.com', 0, '2023-04-26', 0),
(22, 'admin2', '$2y$10$4DtSUM142G/dEiZOfO2xS.1VptEJ0rzRh1AFM6EH/Wf.1MediuCUm', 'admin@mail.com', 1, '2023-04-29', 0),
(23, 'wihem', '$2y$10$vWCSdRBAlSUiaMWRdX5kMOaFfUMb9fB16QgsSKcfujoUaDefklOjm', 'wihemdonix@gmail.com', 0, '2023-04-30', 0),
(24, 'rihem', '$2y$10$7z0/swGN75SobELqVwZsc.WEncTUxBomsuCot8dqsbG3poWbsUFn2', 'rihem@gmail.com', 0, '2023-04-30', 0),
(25, 'aaaaaaa', '$2y$10$OdOAalQCiJ948cGkjZrt9O1QjwgonFTBrPuH8nZSLbn7Wk1zdjlTW', 'aze@gmail.com', 0, '2023-05-03', 0),
(26, 'zzzzz', '$2y$10$4u02Sq/ZCktNF2PghJJ8uOvk78vEo6ouy2kRJwTW8Aspap6qmhXoq', 'zzzz@gmail.com', 0, '2023-05-03', 0),
(27, 'zero55', '$2y$10$s.N1D8UPvGQlVYbYZgmrPu4fE7GlC0/T4FelkGWZlpRcLqGOoouUW', 'zero@gmail.com', 0, '2023-05-04', 0),
(28, '5mira', '$2y$10$fghFbyIbHdfhxBWxPGISm.6fVLt8fKo.JmeLsDz7CE3c9oeMt.7eq', '5mira@gmail.com', 0, '2023-05-04', 3);

-- --------------------------------------------------------

--
-- Structure de la table `orderitems`
--

CREATE TABLE `orderitems` (
  `OrderItemID` int(11) NOT NULL,
  `OrderID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Price` float NOT NULL,
  `Quantity` int(11) NOT NULL,
  `AddedDatetime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `orderitems`
--

INSERT INTO `orderitems` (`OrderItemID`, `OrderID`, `ItemID`, `Price`, `Quantity`, `AddedDatetime`) VALUES
(37, 24, 3, 6950, 1, '2022-03-13 00:43:58'),
(56, 28, 3, 6950, 1, '2022-03-13 23:49:08'),
(57, 28, 5, 8668, 1, '2022-03-13 23:49:39'),
(58, 28, 6, 4599, 1, '2022-03-13 23:49:45'),
(59, 28, 10, 3299, 1, '2022-03-13 23:52:19'),
(60, 28, 35, 719.99, 2, '2022-03-13 23:53:25'),
(61, 29, 3, 6950, 1, '2022-03-14 11:07:27'),
(62, 32, 4, 5991, 1, '2023-04-30 20:22:29'),
(63, 33, 11, 799.99, 1, '2023-04-30 21:26:17'),
(65, 36, 11, 1120, 2, '2023-05-04 00:30:41'),
(66, 36, 6, 6000, 2, '2023-05-04 00:30:53'),
(67, 37, 11, 1120, 1, '2023-05-04 02:06:10'),
(68, 37, 6, 6000, 1, '2023-05-04 02:16:13');

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

CREATE TABLE `orders` (
  `OrderID` int(11) NOT NULL,
  `MemberID` int(11) NOT NULL,
  `CartFlag` bit(1) NOT NULL DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `orders`
--

INSERT INTO `orders` (`OrderID`, `MemberID`, `CartFlag`) VALUES
(6, 6, b'1'),
(7, 7, b'1'),
(8, 8, b'1'),
(9, 9, b'1'),
(10, 10, b'1'),
(15, 15, b'1'),
(16, 16, b'1'),
(20, 19, b'1'),
(24, 5, b'0'),
(27, 2, b'1'),
(28, 5, b'0'),
(29, 5, b'0'),
(30, 5, b'1'),
(31, 22, b'1'),
(32, 23, b'1'),
(33, 24, b'1'),
(34, 25, b'1'),
(35, 26, b'1'),
(36, 27, b'1'),
(37, 28, b'1');

-- --------------------------------------------------------

--
-- Structure de la table `payment`
--

CREATE TABLE `payment` (
  `PaymentID` int(11) NOT NULL,
  `OrderID` int(11) NOT NULL,
  `PaymentDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `payment`
--

INSERT INTO `payment` (`PaymentID`, `OrderID`, `PaymentDate`) VALUES
(6, 24, '2023-05-01'),
(7, 28, '2023-04-27'),
(8, 29, '2023-04-30');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`ItemID`);

--
-- Index pour la table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`MemberID`);

--
-- Index pour la table `orderitems`
--
ALTER TABLE `orderitems`
  ADD PRIMARY KEY (`OrderItemID`),
  ADD KEY `OrderID` (`OrderID`),
  ADD KEY `ItemID` (`ItemID`);

--
-- Index pour la table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `MemberID` (`MemberID`);

--
-- Index pour la table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`PaymentID`),
  ADD KEY `OrderID` (`OrderID`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `items`
--
ALTER TABLE `items`
  MODIFY `ItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT pour la table `members`
--
ALTER TABLE `members`
  MODIFY `MemberID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT pour la table `orderitems`
--
ALTER TABLE `orderitems`
  MODIFY `OrderItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT pour la table `orders`
--
ALTER TABLE `orders`
  MODIFY `OrderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT pour la table `payment`
--
ALTER TABLE `payment`
  MODIFY `PaymentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `orderitems`
--
ALTER TABLE `orderitems`
  ADD CONSTRAINT `orderitems_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `orders` (`OrderID`),
  ADD CONSTRAINT `orderitems_ibfk_2` FOREIGN KEY (`ItemID`) REFERENCES `items` (`ItemID`);

--
-- Contraintes pour la table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `members` (`MemberID`);

--
-- Contraintes pour la table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `orders` (`OrderID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
