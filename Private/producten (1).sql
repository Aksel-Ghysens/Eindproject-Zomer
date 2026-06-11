-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 10 jun 2026 om 09:09
-- Serverversie: 10.4.32-MariaDB
-- PHP-versie: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webshop`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `producten`
--

CREATE TABLE `producten` (
  `productID` int(11) NOT NULL,
  `naam` varchar(100) NOT NULL,
  `prijs` decimal(10,2) NOT NULL,
  `afbeelding` text NOT NULL,
  `productBeschrijving` text NOT NULL,
  `categorieID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `producten`
--

INSERT INTO `producten` (`productID`, `naam`, `prijs`, `afbeelding`, `productBeschrijving`, `categorieID`) VALUES
(1, 'HP ProDesk 4 Mini', 1038.14, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP ProDesk 4 Mini G1i U5235T16GB/512GBPC AZERTY - HP ProDesk 4 G1i Mini-BaseUnitIDS / Ultra5235T5002B14cores / 16GB (1x16GB) DDR5 5600 SODIMM Memory / 512GB M.2 SSD Value / W11 Pro / Pro Sec 1Y | LBL TCO / 1Yr Warranty|2Yr Service Extension Next Business Day Onsite / 1Yr Wolf Pro Security / 125 v2 Blackkbd / 125mouse / Intel vPro Enterprise | No Country of Origin Restriction / DM 5600 Absorber /Attention : no extra bays in standard model included.', 1),
(2, 'NVIDIA DGX Spark Mini', 5315.11, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'NVIDIA DGX Spark - Founders Edition - mini PC Cortex-A725 + Cortex-X925 - 128 GB - SSD 4 TB - NVIDIA Quantum-2 InfiniBand - Wi-Fi 7, Bluetooth 5.4 - Linux Ubuntu - monitor: none - metallic silver', 1),
(3, 'Lenovo ThinkCentre M70q Tiny', 845.60, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Lenovo ThinkCentre M70q Gen 4 11T3 - Tiny - Core i5 13400T / up to 4.4 GHz - RAM 16 GB - SSD 512 GB - NVMe - UHD Graphics 730 - GigE - Win 11 Pro - monitor: none - black - TopSeller - with 1 Year Lenovo Onsite Support', 1),
(4, 'HP ProDesk 4 SFF', 1065.20, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP ProDesk 4 G11 SFF Intel Core i5-14500 16GB/512GB PC - Intel Core i5-14500 vPro / 16GB (1x16GB) DDR5 5600 / 512GB M.2 PCIe NVMe SSD / W11 Pro / Intel Graphics / 1Yr Warranty / 125 v2 Black Keyboard & Mouse', 1),
(5, 'HP ProDesk 4 SFF', 1065.20, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP ProDesk 4 G11 SFF Intel Core i5-14500 16GB/512GB PC - Intel Core i5-14500 vPro / 16GB (1x16GB) DDR5 5600 / 512GB M.2 PCIe NVMe SSD / W11 Pro / Intel Graphics / 1Yr Warranty / 125 v2 Black Keyboard & Mouse', 1),
(6, 'HP ProDesk 4 Mini', 1038.14, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP ProDesk 4 Mini G1i U5235T16GB/512GBPC AZERTY - HP ProDesk 4 G1i Mini-BaseUnitIDS / Ultra5235T5002B14cores / 16GB (1x16GB) DDR5 5600 SODIMM Memory / 512GB M.2 SSD Value / W11 Pro / Pro Sec 1Y | LBL TCO / 1Yr Warranty|2Yr Service Extension Next Business Day Onsite / 1Yr Wolf Pro Security / 125 v2 Blackkbd / 125mouse / Intel vPro Enterprise | No Country of Origin Restriction / DM 5600 Absorber /Attention : no extra bays in standard model included,', 1),
(7, 'Lenovo ThinkCentre M70s', 890.45, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Lenovo ThinkCentre M70s Gen 4 11TX - SFF - Core i5 13400 / up to 4.6 GHz - RAM 16 GB - SSD 512 GB - NVMe - DVD-Writer - UHD Graphics 730 - GigE - Win 11 Pro - monitor: none - black - TopSeller - with 1 Year Lenovo Onsite Support', 1),
(8, 'HP ProDesk 4 Mini', 1220.35, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP ProDesk 4 Mini G1i U5235T16GB/512GBPC QWERTY - HP ProDesk 4 G1i Mini-BaseUnitIDS / Ultra5235T5002B14cores / 16GB (1x16GB) DDR5 5600 SODIMM Memory / 512GB M.2 SSD Value / W11 Pro / Pro Sec 1Y | LBL TCO / 1Yr Warranty|2Yr Service Extension Next Business Day Onsite / 1Yr Wolf Pro Security / 125 v2 Blackkbd / 125mouse / Intel vPro Enterprise', 1),
(9, 'Lenovo ThinkCentre M70s', 890.45, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Lenovo ThinkCentre M70s Gen 4 11TX - SFF - Core i5 13400 / up to 4.6 GHz - RAM 16 GB - SSD 512 GB - NVMe - DVD-Writer - UHD Graphics 730 - GigE - Win 11 Pro - monitor: none - black - TopSeller - with 1 Year Lenovo Onsite Support', 1),
(10, 'HP ProDesk 400 SFF', 995.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP ProDesk 400 G9 SFF - Small Form Factor - Intel Core i5-12500 / 16GB DDR4 RAM / 512GB NVMe SSD / Intel UHD Graphics 770 / Windows 11 Pro / Gigabit Ethernet / DVD-RW / Black', 1),
(11, 'Lenovo ThinkCentre M90q Tiny', 1150.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Lenovo ThinkCentre M90q Gen 3 Tiny - Intel Core i7-12700T / 16GB DDR5 RAM / 512GB SSD NVMe / Intel UHD Graphics 770 / Windows 11 Pro / Wi-Fi 6E / Bluetooth 5.2 vPro', 1),
(12, 'HP EliteDesk 800 Mini', 1340.50, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP Elite Mini 800 G9 - Desktop Mini - Intel Core i7-13700T / 16GB DDR5 / 512GB SSD PCIe NVMe / Intel UHD Graphics 770 / Windows 11 Pro / Wi-Fi 6E + Bluetooth 5.3 / Wolf Pro Security vPro', 1),
(13, 'HP Pro Mini 400', 855.10, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP Pro Mini 400 G9 - Desktop Mini - Intel Core i5-13500T / 8GB DDR4 RAM / 256GB SSD NVMe / Intel UHD Graphics 730 / Windows 11 Pro / Gigabit LAN / Black Corporate Setup', 1),
(14, 'HP Elite Mini 800', 1120.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP Elite Mini 800 G9 - Intel Core i5-13500 / 16GB DDR5 Memory / 512GB PCIe NVMe SSD / Intel UHD Graphics 770 / Windows 11 Pro / VESA Mount Compatible vPro Enterprise', 1),
(15, 'Acer Veriton M2690 SFF', 645.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Acer Veriton M2690 SFF - Small Form Factor - Intel Core i3-12100 / 8GB DDR4 RAM / 256GB SSD / Intel UHD Graphics 730 / Windows 11 Pro / Gigabit LAN / Office Desktop Entry', 1),
(16, 'HP ProDesk 400 Mini', 899.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP Pro Mini 400 G9 Base - Intel Core i5-12500T / 16GB RAM / 512GB SSD / Intel UHD Graphics / Windows 11 Pro / High Efficiency Desktop Power Unit', 1),
(17, 'Lenovo ThinkCentre All-in-One', 1045.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Lenovo ThinkCentre Neo 30a 24 Gen 4 - All-in-one - Core i5 13420H / up to 4.6 GHz - RAM 16 GB - SSD 512 GB - NVMe - UHD Graphics - LED 23.8\" 1920 x 1080 Full HD - Wi-Fi 6 - Raven Black', 1),
(18, 'Apple Mac mini M4', 969.72, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Apple Mac mini M4 - Desktop Computer - Apple M4 Chip 10-core CPU / 10-core GPU / 16GB Unified Memory / 512GB SSD / 10Gb Ethernet / macOS Sequoia - Silver Space Saving Unit', 1),
(19, 'Lenovo Neo 50s SFF', 720.50, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Lenovo ThinkCentre Neo 50s Gen 4 - Small Form Factor - Intel Core i5-13400 / 16GB DDR4 / 512GB SSD NVMe / Windows 11 Pro / DVD±RW / Business Black ECO-friendly chassis', 1),
(20, 'Acer Veriton N4690G Mini', 510.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Acer Veriton N4690G Mini PC - Intel Core i3-12100T / 8GB RAM / 256GB SSD / Intel UHD Graphics / Windows 11 Pro / Ultra Small Form Factor Business Client', 1),
(21, 'HP EliteOne 840 All-in-One', 1695.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP EliteOne 840 G9 All-in-One - 23.8\" Full HD Touchscreen - Intel Core i7-13700 / 16GB DDR5 / 512GB SSD / Intel UHD Graphics 770 / Windows 11 Pro / 5MP Camera / Bang & Olufsen Audio vPro', 1),
(22, 'Dell OptiPlex 3000 SFF', 785.40, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Dell OptiPlex 3000 Small Form Factor - Intel Core i5-12500 / 16GB DDR4 Memory / 256GB PCIe NVMe SSD / Intel UHD Graphics 770 / Windows 11 Pro / 1Yr Onsite Warranty', 1),
(23, 'Lenovo ThinkCentre M70q Tiny', 845.60, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'Lenovo ThinkCentre M70q Gen 4 11T3 - Tiny - Core i5 13400T / up to 4.4 GHz - RAM 16 GB - SSD 512 GB - NVMe - UHD Graphics 730 - GigE - Win 11 Pro - monitor: none - black - TopSeller - with 1 Year Lenovo Onsite Support', 1),
(24, 'HP Pro SFF 280', 740.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP Pro SFF 280 G9 - Intel Core i5-12500 / 8GB DDR4 RAM / 512GB NVMe SSD / Intel UHD Graphics / Windows 11 Pro / Essential Business Desktop System', 1),
(25, 'HP EliteDesk 800 SFF', 1580.00, 'https://cdn-icons-png.flaticon.com/128/2292/2292112.png', 'HP Elite SFF 800 G9 - Intel Core i7-13700 / 16GB DDR5 RAM / 1TB PCIe NVMe SSD / Intel UHD Graphics 770 / Windows 11 Pro / Premium Desktop Security Suite vPro', 1),
(26, 'HP S5 Pro FHD', 147.03, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP S5 Pro 524pf FHD MNTR - 23.8\" Display - IPS Technology - 1920 x 1080 Resolution - 300 cd/m² Brightness - 1000:1 Contrast Ratio - HDMI - DisplayPort - Ergonomic Stand setup', 2),
(27, 'iiyama ProLite FHD 24\"', 94.79, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'iiyama ProLite XUB2493HS-B6 - LED monitor - 24\" (23.8\" viewable) - 1920 x 1080 Full HD (1080p) @ 100 Hz - IPS - 250 cd/m² - 1300:1 - 0.5 ms - HDMI, DisplayPort - speakers - black, matte', 2),
(28, 'BTO T27-40 27\" Monitor', 166.47, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'BTO/T27-40(D25270FT0) 27 Monitor-HDMI - High Quality Full HD 1920x1080 Display - Thin Bezel Architecture - IPS Matrix for Optimal Viewing Angles - Business Edition Integration', 2),
(29, 'HP 534pm Curved 34\"', 489.36, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP 534pm Curved UltraWide Monitor - 34\" LED Curved Screen - 3440 x 1440 WQHD - IPS Panel - USB-C Docking Capability - Integrated Webcam - Dual Microphone Array - Premium Conference Monitor', 2),
(30, 'Lenovo ThinkVision 24\" Monitor', 106.59, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'Lenovo ThinkVision T24i-30 - LED monitor - 23.8\" - 1920 x 1080 Full HD @ 60 Hz - IPS - 250 cd/m² - 1000:1 - 4ms - HDMI, DisplayPort, VGA - USB Hub - Raven Black', 2),
(31, 'HP 527pm QHD 27\"', 368.67, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP 527pm QHD Conferencing Monitor - 27\" LED Backlit Panel - 2560 x 1440 QHD - IPS - Built-in 5MP Pop-up Camera - Integrated Speakers - USB-C Power Delivery up to 65W', 2),
(32, 'HP 524pu FHD 24\"', 211.17, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP 524pu USB-C Monitor - 23.8\" Diagonal Display - Full HD IPS - USB Type-C Single Cable Connectivity - Daisy Chaining Support - Anti-glare Surface', 2),
(33, 'HP 527pq QHD 27\"', 215.05, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP 527pq QHD Monitor - 27\" Screen Size - 2560 x 1440 Quad HD resolution - IPS Technology - Height Adjustable - Pivot Rotation - DisplayPort & HDMI inputs', 2),
(34, 'HP 527pf FHD 27\"', 165.69, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP 527pf Full HD Monitor - 27\" Diagonal LED - 1920 x 1080 - 75Hz Refresh Rate - IPS Panel - Low Blue Light Mode - Three-Sided Micro-Edge Design', 2),
(35, 'HP S5 Pro WUXGA', 171.36, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP S5 Pro 524pu WUXGA Monitor - 24\" Screen (16:10 Aspect Ratio) - 1920 x 1200 Resolution - Advanced Color Accuracy Index - Optimized for Data and Spreadsheet Analysis', 2),
(36, 'Lenovo ThinkVision 27\" Monitor', 126.01, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'Lenovo ThinkVision S27e-30 - 27\" LED Monitor - 1920 x 1080 Full HD - IPS - 250 nits - 16:9 - 1000:1 - 4ms Response Time - HDMI, VGA - Tilt Adjustable Stand', 2),
(37, 'HP 524pm FHD 24\"', 302.84, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP 524pm Full HD Video Display Unit - 23.8\" Screen - Integrated Audio and Camera Subsystem - Designed for Virtual Collaboration and Remote Workspace Topologies', 2),
(38, 'LG 24U411A-B FHD 24\"', 89.19, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'LG 24U411A-B Essential LED Monitor - 23.8\" IPS Panel - 1920 x 1080 FHD Resolution - Reader Mode - Flicker Safe Matrix - Smart Energy Saving Engine', 2),
(39, 'iiyama ProLite FHD 24\"', 150.91, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'iiyama ProLite XB2483HSU-B5 - 23.8\" LED-backlit Monitor - AMVA Panel Technology - 1920 x 1080 Full HD - 1000:1 Static Contrast - Height Adjustable Stand with Pivot function', 2),
(40, 'LG 27U411A-B FHD 27\"', 112.50, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'LG 27U411A-B Business Class Monitor - 27\" Diagonal IPS Matrix - Full HD 1920 x 1080 - 16:9 Aspect Ratio - HDMI & D-Sub Interfaces - VESA Wall Mount Compliant', 2),
(41, 'HP 524pq FHD 24\"', 145.20, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP 524pq Compact Business Display - 23.8\" diagonal panel - 1920 x 1080 resolution - Height Adjustable Stand Mechanism - Energy Star Certified Performance profile', 2),
(42, 'Lenovo ThinkVision 23.8\" Monitor', 158.30, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'Lenovo ThinkVision T24d-10 - 23.8\" WUXGA LED Monitor - IPS Panel - 1920 x 1200 (16:10) - 4x USB 3.0 Hub - VGA, HDMI, DisplayPort - Fully Ergonomic Base Structure', 2),
(43, 'HP E24 G5 FHD', 175.00, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP E24 G5 Full HD Monitor - 23.8\" Screen - 1920 x 1080 - IPS Panel - 4-way Ergonomic Adjustability - HP Eye Ease Always-On Blue Light Filter - USB Hub Integrated', 2),
(44, 'Lenovo ThinkVision 27\" Monitor', 210.45, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'Lenovo ThinkVision T27i-30 - 27\" LED Backlit Monitor - FHD 1920 x 1080 - IPS Panel - 3-side NearEdgeless Bezel System - VGA+HDMI+DP Connections - Integrated USB Hub', 2),
(45, 'HP P24v G5 FHD', 115.00, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP P24v G5 Everyday Monitor - 23.8\" diagonal display - FHD 1920 x 1080 - VA Panel Technology - 75Hz Refresh - HDMI and VGA Input Connectors - Tilt Adjustment Only', 2),
(46, 'LG 27BA75QB-B QHD 27\"', 304.33, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'LG 27BA75QB-B - LED monitor - 27\" - 2560 x 1440 QHD @ 100 Hz - IPS - 350 cd/m² - 1000:1 - HDR10 - 5 ms - HDMI, DisplayPort, USB-C - speakers - black', 2),
(47, 'iiyama ProLite FHD 27\"', 129.00, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'iiyama ProLite XUB2792HSU-B5 - 27\" LED Monitor - IPS Matrix - 1920 x 1080 Full HD - Ultra-Slim Bezel Design - Height Adjustment, Swivel, Tilt and Pivot Functions', 2),
(48, 'Lenovo ThinkVision QHD 27\"', 385.50, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'Lenovo ThinkVision P27h-30 - 27\" QHD Monitor - 2560 x 1440 Resolution - IPS Panel - USB-C Docking Solution with Ethernet Port - Daisy Chain Support - Factory Calibrated', 2),
(49, 'HP E27 G5 FHD', 215.00, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'HP E27 G5 Large Format Monitor - 27\" Diagonal screen - Full HD IPS - Premium Office Series - Extensive USB connectivity hub - Multi-monitor tiling optimized design', 2),
(50, 'LG 32MR50C-B Curved 31.5\"', 189.00, 'https://cdn-icons-png.flaticon.com/128/3474/3474360.png', 'LG 32MR50C-B Curved Monitor - 31.5\" Screen Size - 1500R Curvature - Full HD 1920 x 1080 - AMD FreeSync Technology - 100Hz Refresh Rate - Dual HDMI Inputs', 2),
(51, 'HP 125 USB Muis', 7.95, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 125 - Mouse - wired - USB - black - Smart Buy - Optical tracking engine - 1200 DPI resolution - Ergonomic ambidextrous architecture - 2 main buttons and scroll wheel system', 3),
(52, 'HP 125 G2 Toetsenbord', 13.10, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 125 G2 USB WD KBD QWERTY - Keyboard - 100% - full size - USB - QWERTY - International English - black - Durable keys with low-profile quiet travel profile', 3),
(53, 'Logitech M705 Draadloze Muis', 44.27, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech M705 - Wireless Mouse M705 Silver, WER Occident - Marathon Mouse Architecture - Hyper-fast scrolling wheel engine - Up to 3 years battery lifespan operational rating', 3),
(54, 'Logitech M100 USB Muis', 10.58, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech M100 - Mouse - full size - USB wired connectivity - Optical tracking - Ambidextrous shape factor - Black styling - Plug-and-play simplicity engine', 3),
(55, 'HP Silent 280M Muis', 26.93, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 280M Wireless Silent Mouse - 2.4 GHz wireless link via USB dongle - Up to 90% noise reduction on click mechanism - 1000 DPI optical fluid sensor tracking array', 3),
(56, 'Logitech Signature M750 Muis', 44.27, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech Signature M750 Wireless Mouse - SmartWheel scrolling efficiency - Bluetooth or Logi Bolt wireless protocol - SilentTouch technology frame - Customizable side keys', 3),
(57, 'HP 320K Bedraad Toetsenbord', 15.72, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 320K Wired Desktop Keyboard - Slim footprint profile - Spill-resistant design layout - USB plug connectivity - Integrated numeric keypad layout array - Adjustable tilt feet', 3),
(58, 'Apple Pencil Pro Stylus', 149.33, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Apple Pencil Pro Stylus - Advanced drawing tool for iPad Pro/Air - Pixel-precision accuracy Index - Pressure and tilt sensitivity nodes - Magnetic attachment and charging module', 3),
(59, 'Apple Pencil USB-C Stylus', 89.19, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Apple Pencil (USB-C) - Pixel-perfect precision index - Low latency speed - Tilt sensitivity framework - Pairs and charges via USB-C cable link node', 3),
(60, 'Logitech Wireless Combo MK270', 36.61, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech MK270 Wireless Combo - Full-size keyboard with shortcut keys - Compact optical travel mouse - Long range 2.4 GHz wireless nano-receiver integration array', 3),
(61, 'HP 128 USB Muis', 13.13, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 128 Laser Wired Mouse - 4-button navigation array - Adjustable DPI tracking engine - USB connection architecture - Certified for corporate integration platforms', 3),
(62, 'HP 235 Wireless Combo', 24.56, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 235 Wireless Keyboard and Mouse Combo - 2.4GHz USB Link - Low-profile chiclet keyboard design layout - Ambidextrous 1600 DPI optical mouse module pack', 3),
(63, 'HP 125 G2 Azerty', 13.10, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 125 G2 USB Wired Keyboard AZERTY Layout - Full layout variant specified for Belgian/French standard installations - Wired USB connection schema', 3),
(64, 'Logitech M196 Bluetooth Muis', 10.58, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech M196 Bluetooth Travel Mouse - Direct device pairing framework without dongle requirement - Compact lightweight design - High efficiency battery deployment node', 3),
(65, 'HP 435 Multi-Device Muis', 21.50, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 435 Multi-Device Wireless Mouse - Connects up to 2 devices simultaneously - Bluetooth and 2.4GHz wireless matching - Programmable buttons via software utility app', 3),
(66, 'HP 125 G2 Muis', 8.50, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 125 G2 Wired Optical Mouse - Budget corporate computing peripheral - USB type A connection terminal - Reliable everyday usage click matrix rating', 3),
(67, 'Dell Silent Mouse MS355', 24.95, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Dell MS355 Silent Wireless Mouse - Acoustic dampening switch infrastructure - Dual-mode wireless 2.4GHz and Bluetooth 5.0 - High precision 4000 DPI adjustable sensor option', 3),
(68, 'HP 320M Bedrade Muis', 9.20, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 320M Wired Mouse - Desktop navigation utility - Optical LED sensor tracking configuration - USB interface string line - Symmetrical model body structure', 3),
(69, 'Logitech K250 Los Toetsenbord', 22.40, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech K250 Wireless Standalone Keyboard - Unifying receiver asset matching capability - Extended layout framework - Standard key action matrix setup', 3),
(70, 'Logitech MK540 Advanced Combo', 60.35, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech MK540 Advanced - Wireless Keyboard and Mouse Desktop Combo - Precision keys with palm rest structure - Contoured tracking mouse with soft rubber side grips', 3),
(71, 'HP 235 Wireless Combo', 20.64, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'HP 235 Wireless Desktop Set - Bulk Packaging Edition - Standard QWERTY key specification - Multi-channel frequency hopping avoid interference logic asset', 3),
(72, 'Logitech K120 USB Toetsenbord', 14.64, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Logitech K120 Wired Keyboard - Budget business standard hardware - Spill-resistant design framework - F-row keys full sizing scale - USB plug architecture', 3),
(73, 'ACT Wireless Keyboard Set', 21.32, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'ACT AC4430 Wireless Desktop Combo Set - Includes full size slim design keyboard and separate optical navigation mouse unit - Shared nano USB receiver module block', 3),
(74, 'Dell KB740 Wireless Keyboard', 48.39, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Dell KB740 Multi-Device Wireless Keyboard - Compact premium layout - Connect up to 3 units via Bluetooth and RF 2.4GHz link channels - Mac and Windows compatible keys', 3),
(75, 'Apple Magic Keyboard Numeric', 200.73, 'https://cdn-icons-png.flaticon.com/128/5033/5033414.png', 'Apple Magic Keyboard with Numeric Keypad - Wireless Bluetooth connectivity - Rechargeable internal battery cell - Scissor mechanism key deployment - Elegant aluminum base shell', 3),
(76, 'HP ProBook P4G1i16 Laptop', 1193.45, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP P4G1i16 U5 225U 16 16GB/512 PC Belgium - AZERTY - AI PC - 177-degree hinge design - Intel Core Ultra 5 - 225U / up to 4.8 GHz - Win 11 Pro - Intel Graphics - 16 GB RAM - 512 GB SSD NVMe - 16\" IPS 1920 x 1200 - Gigabit Ethernet - Wi-Fi 6E, Bluetooth - pike silver aluminium - kbd: Belgium - with HP 2 years Offsite Notebook Bundle Service - with HP Wolf Pro Security Edition (1 year)', 4),
(77, 'HP ProBook PB4G1iR16 Laptop', 1026.20, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP PB4G1iR16 5-120U 16 16GB/512 PC Netherlands - QWERTY - Intel Core 5 - 120U / up to 5.0 GHz - Windows 11 Pro Edition - Integrated Graphics Hub - 16 GB DDR5 System Memory - 512 GB Solid State Storage Module', 4),
(78, 'HP ProBook PB4G1iR16 Laptop', 1026.20, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP PB4G1iR16 5-120U 16 16GB/512 PC Netherlands - QWERTY - Intel Core 5 - 120U / up to 5.0 GHz - Windows 11 Pro Edition - Integrated Graphics Hub - 16 GB DDR5 System Memory - 512 GB Solid State Storage Module', 4),
(79, 'HP EliteBook EB6G1i16 Laptop', 1432.39, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 660 G11 Enterprise Series - Intel Core Ultra 7 - 155U CPU - 16GB RAM - 512GB PCIe-4 NVMe SSD - 16\" WUXGA Anti-glare Display panel - Windows 11 Pro vPro configuration', 4),
(80, 'HP EliteBook EB6G1i16 Smart', 1444.32, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 660 G11 SmartCard Reader Model - Same as baseline 660 series with added hardware level integrated security token smartcard reading bus slot array module', 4),
(81, 'Lenovo ThinkPad E16 AI', 1097.31, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkPad E16 Gen 2 AI Ready - Intel Core Ultra 5 - 125H Processor cluster - 16GB system memory footprint - 512GB fast storage - Intel Arc Graphics - Windows 11 Pro', 4),
(82, 'Lenovo ThinkBook 16 G8', 999.67, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkBook 16 Gen 7 Pro Line - AMD Ryzen 5 - 7530U hexa-core processor - 16GB RAM module package - 512GB storage capacity drive - 16.0\" IPS display - Mineral Grey finish', 4),
(83, 'HP EliteBook EB6G1i14 Laptop', 1432.39, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 640 G11 Mainstream Corporate Choice - 14\" Screen Diagonal scale - Intel Core Ultra 7 processor - 16GB RAM - 512GB SSD - Windows 11 Professional Deployment', 4),
(84, 'Lenovo ThinkBook 16 G8', 999.67, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkBook 16 Gen 7 Pro Line - AMD Ryzen 5 - 7530U hexa-core processor - 16GB RAM module package - 512GB storage capacity drive - 16.0\" IPS display - Mineral Grey finish', 4),
(85, 'HP EliteBook EB8G1i16 Laptop', 1623.53, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 860 G11 Executive Premium Notebook - Intel Core Ultra 7 - 155U CPU - 16GB RAM - 1TB Storage space - 16\" Screen matrix - Ultra low power consumption profile vPro', 4),
(86, 'Lenovo ThinkPad E16 G3', 1060.34, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkPad E16 Gen 1 Business Client - Intel Core i5-1335U CPU - 16GB RAM - 512GB storage disk drive - 16 inch screen ratio 16:10 aspect - Classic Trackpoint layout', 4),
(87, 'Lenovo ThinkPad E16 Ryzen', 895.50, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkPad E16 Gen 1 AMD System - AMD Ryzen 5 - 7530U processor - 8GB onboard + 8GB slot RAM - 512GB Solid state space - AMD Radeon graphics engine onboard pack', 4),
(88, 'Lenovo ThinkPad E16 Ryzen', 895.50, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkPad E16 Gen 1 AMD System - AMD Ryzen 5 - 7530U processor - 8GB onboard + 8GB slot RAM - 512GB Solid state space - AMD Radeon graphics engine onboard pack', 4),
(89, 'HP EliteBook EB8G1i16 Laptop', 1623.53, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 860 G11 Executive Premium Notebook - Intel Core Ultra 7 - 155U CPU - 16GB RAM - 1TB Storage space - 16\" Screen matrix - Ultra low power consumption profile vPro', 4),
(90, 'HP EliteBook EB6G1i14 Laptop', 1632.40, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 640 G11 High Tier Configuration - Intel Core Ultra 7 - 165U processing core vPro asset - 32GB RAM extended package - 512GB SSD storage device node setup', 4),
(91, 'HP EliteBook EB6G1i14 Laptop', 1432.39, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 640 G11 Mainstream Corporate Choice - 14\" Screen Diagonal scale - Intel Core Ultra 7 processor - 16GB RAM - 512GB SSD - Windows 11 Professional Deployment', 4),
(92, 'HP ProBook P4G1i14 Laptop', 1163.50, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP ProBook 440 G11 Compact Business Laptop - Intel Core Ultra 5 - 125U processing unit - 16GB RAM - 512GB SSD disk space - 14.0 inch display - Windows 11 Pro', 4),
(93, 'Lenovo ThinkPad L14 Ryzen', 945.20, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkPad L14 Gen 4 Corporate Workhorse - AMD Ryzen 5 PRO - 7530U enterprise security processor - 16GB RAM - 512GB SSD NVMe Opal2 secure storage layer module', 4),
(94, 'HP ProBook P4G1i16 Laptop', 1193.45, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP P4G1i16 U5 225U 16 16GB/512 PC Belgium - AZERTY - AI PC - 177-degree hinge design - Intel Core Ultra 5 - 225U / up to 4.8 GHz - Win 11 Pro - Intel Graphics - 16 GB RAM - 512 GB SSD NVMe - 16\" IPS 1920 x 1200 - Gigabit Ethernet - Wi-Fi 6E, Bluetooth - pike silver aluminium - kbd: Belgium - with HP 2 years Offsite Notebook Bundle Service - with HP Wolf Pro Security Edition (1 year)', 4),
(95, 'Lenovo ThinkPad L14 Ryzen', 945.20, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'Lenovo ThinkPad L14 Gen 4 Corporate Workhorse - AMD Ryzen 5 PRO - 7530U enterprise security processor - 16GB RAM - 512GB SSD NVMe Opal2 secure storage layer module', 4),
(96, 'HP EliteBook EB6G1i16 Laptop', 1432.39, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 660 G11 Enterprise Series - Intel Core Ultra 7 - 155U CPU - 16GB RAM - 512GB PCIe-4 NVMe SSD - 16\" WUXGA Anti-glare Display panel - Windows 11 Pro vPro configuration', 4),
(97, 'HP ProBook PB4G1iR16 Laptop', 1175.40, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP ProBook 460 G11 Multimedia Business Notebook - Intel Core Ultra 5 - 125H high performance graphics integrated processor - 16GB DDR5 RAM - 1TB storage array drive', 4),
(98, 'HP ProBook P4G1i14 Laptop', 1163.50, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP ProBook 440 G11 Compact Business Laptop - Intel Core Ultra 5 - 125U processing unit - 16GB RAM - 512GB SSD disk space - 14.0 inch display - Windows 11 Pro', 4),
(99, 'HP EliteBook EB6G1i16 Laptop', 1645.20, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 660 G11 Premium Core Specs Option - Intel Core Ultra 7 - 165H processor node vPro - 32GB high frequency DDR5 RAM - 1TB high speed solid state disk storage system', 4),
(100, 'HP EliteBook EB6G1i14 Laptop', 1632.40, 'https://cdn-icons-png.flaticon.com/128/9318/9318633.png', 'HP EliteBook 640 G11 High Tier Configuration - Intel Core Ultra 7 - 165U processing core vPro asset - 32GB RAM extended package - 512GB SSD storage device node setup', 4);

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `producten`
--
ALTER TABLE `producten`
  ADD PRIMARY KEY (`productID`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `producten`
--
ALTER TABLE `producten`
  MODIFY `productID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
