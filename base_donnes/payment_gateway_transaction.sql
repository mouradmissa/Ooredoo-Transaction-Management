-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 30 jan. 2026 à 14:16
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `payment_gateway_transaction`
--

-- --------------------------------------------------------

--
-- Structure de la table `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` varchar(50) DEFAULT NULL,
  `transaction_id_back_end` varchar(50) DEFAULT NULL,
  `customer_id` varchar(50) DEFAULT NULL,
  `channel_name` varchar(50) DEFAULT NULL,
  `customer_input` varchar(50) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `total_amount_be` decimal(10,3) DEFAULT NULL,
  `total_amount_smt` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `promo` int(11) DEFAULT NULL,
  `smt_order_number` varchar(100) DEFAULT NULL,
  `smt_order_status` int(11) DEFAULT NULL,
  `smt_approval_code` varchar(50) DEFAULT NULL,
  `smt_error_code` varchar(50) DEFAULT NULL,
  `smt_deposited_amount` int(11) DEFAULT NULL,
  `smt_order_date` datetime DEFAULT NULL,
  `no_of_retry` int(11) DEFAULT NULL,
  `create_date` datetime DEFAULT NULL,
  `update_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `transactions`
--

INSERT INTO `transactions` (`transaction_id`, `transaction_id_back_end`, `customer_id`, `channel_name`, `customer_input`, `type`, `total_amount_be`, `total_amount_smt`, `status`, `promo`, `smt_order_number`, `smt_order_status`, `smt_approval_code`, `smt_error_code`, `smt_deposited_amount`, `smt_order_date`, `no_of_retry`, `create_date`, `update_date`) VALUES
('W1104FD86**', '31121184', 'PublicCustomer_mob', 'invoice_unlogged', '216***', 'invoice', 36.000, 36000, 0, 0, 'b7a53391-179a-4070-a01e-62e2b91d7a23', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:08:17', NULL),
('W15B0DD20**', '31121175', 'Purchase_Data_Bundle', 'data_bundle', '216***', 'bundle', 4.500, 4500, 1, 0, '0fc99d59-5341-44ba-b3fb-78eecd090ed6', 2, '140296a', '0', 4500, '2025-07-02 09:07:05', 0, '2025-07-02 09:07:05', '2025-07-02 09:08:27'),
('W18C59B*', '31121180', 'PublicCustomer_mob', 'invoice_unlogged', '216***', 'invoice', 45.600, 45600, 1, 0, 'cff4ad9c-facb-4bd4-8f47-3053a98dbb04', 2, '736717sq', '0', 45600, '2025-07-02 09:07:49', 0, '2025-07-02 09:07:49', '2025-07-02 09:08:37'),
('W2B9092**5F7F', '31121173', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 11.400, 11400, 0, 0, 'e83c955e-562d-44e5-ba2c-408b86e9c2e7', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:06:46', NULL),
('W336**25295C', '31121170', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 57.000, 57000, 0, 0, 'dad161fe-ee74-4727-898c-db9c2a5ce5a0', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:05:34', NULL),
('W3E50783***7A3', '31121174', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 5.700, 5700, -3, 0, '18188186-0ff9-40a6-9761-1ea0f82a1d39', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:06:54', '2025-07-02 09:08:01'),
('W4AA343B***82E', '31121169', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 5.700, 5700, -3, 0, '30d148dd-f3eb-429f-a3dc-68385b4297ba', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:04:59', '2025-07-02 09:06:08'),
('W66***4F645D', '31121182', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 11.400, 11400, 0, 0, 'e0b07dde-385b-491b-b1b9-d32e9069c278', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:08:14', NULL),
('W714***90494', '31121168', 'PublicCustomer_ref', 'invoice_unlogged', '216***', 'invoice', 369.466, 369466, 1, 0, 'f84e61d9-77fd-4420-89a6-704dedff818f', 2, '604519sda', '0', 369466, '2025-07-02 09:04:48', 0, '2025-07-02 09:04:48', '2025-07-02 09:05:47'),
('W7***C4EC15', '31121176', 'PublicCustomer_cin', 'invoice_unlogged', '216***', 'invoice', 31.500, 31500, 1, 0, '545a96dd-3776-4145-92d8-17f5043cb016', 2, '360413ggg', '0', 31500, '2025-07-02 09:07:27', 0, '2025-07-02 09:07:27', '2025-07-02 09:08:09'),
('W84**53004', '31121172', 'PublicCustomer_cin', 'invoice_unlogged', '216***', 'invoice', 63.794, 63794, 1, 0, '0a408540-e309-4d0c-be4f-e4392cb4dbda', 2, '189343fee', '0', 63794, '2025-07-02 09:06:22', 0, '2025-07-02 09:06:22', '2025-07-02 09:07:43'),
('W85E***52C203', '31121181', 'Purchase_Data_Bundle', 'data_bundle', '216***', 'bundle', 27.000, 27000, 0, 0, 'a8b2b23f-bbd5-450d-9184-251669fdd5c1', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:08:06', NULL),
('W99B***FBB1', '31121177', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 11.400, 11400, -3, 0, 'f974be5a-7056-4615-bf68-17a755c7e709', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:07:31', '2025-07-02 09:07:59'),
('WA5**C87DB9', '31121179', 'PublicCustomer', 'invoice_unlogged', '216***', 'invoice', 49.900, 49900, 1, 0, 'fd763911-7b1b-4365-bdbe-0ce64e82a45b', 2, '136338ezq', '0', 49900, '2025-07-02 09:07:39', 0, '2025-07-02 09:07:39', '2025-07-02 09:08:38'),
('WB17***C58B0', '31121178', 'Purchase_Data_Bundle', 'data_bundle', '216***', 'bundle', 27.000, 27000, 1, 0, '3a19ae72-8023-4d25-92c6-43b0328fc2f7', 2, '272870ujg', '0', 27000, '2025-07-02 09:07:34', 0, '2025-07-02 09:07:34', '2025-07-02 09:08:18'),
('WBE3**253E', '31121183', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 57.000, 57000, 0, 0, '6e6b7504-7ed2-4532-a751-2bb403b22e73', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:08:15', NULL),
('WC5E80***C69', '31121171', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 57.000, 57000, 0, 0, '9531c8f7-935a-49eb-b62d-294984da8dc7', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:06:11', NULL),
('W1104FD86**', '31121184', 'PublicCustomer_mob', 'invoice_unlogged', '216***', 'invoice', 36.000, 36000, 0, 0, 'b7a53391-179a-4070-a01e-62e2b91d7a23', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:08:17', NULL),
('W15B0DD20**', '31121175', 'Purchase_Data_Bundle', 'data_bundle', '216***', 'bundle', 4.500, 4500, 1, 0, '0fc99d59-5341-44ba-b3fb-78eecd090ed6', 2, '140296a', '0', 4500, '2025-07-02 09:07:05', 0, '2025-07-02 09:07:05', '2025-07-02 09:08:27'),
('W2B9092**5F7F', '31121173', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 11.400, 11400, 0, 0, 'e83c955e-562d-44e5-ba2c-408b86e9c2e7', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:06:46', NULL),
('W4AA343B***82E', '31121169', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 5.700, 5700, -3, 0, '30d148dd-f3eb-429f-a3dc-68385b4297ba', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:04:59', '2025-07-02 09:06:08'),
('W714***90494', '31121168', 'PublicCustomer_ref', 'invoice_unlogged', '216***', 'invoice', 369.466, 369466, 1, 0, 'f84e61d9-77fd-4420-89a6-704dedff818f', 2, '604519sda', '0', 369466, '2025-07-02 09:04:48', 0, '2025-07-02 09:04:48', '2025-07-02 09:05:47'),
('W85E***52C203', '31121181', 'Purchase_Data_Bundle', 'data_bundle', '216***', 'bundle', 27.000, 27000, 0, 0, 'a8b2b23f-bbd5-450d-9184-251669fdd5c1', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:08:06', NULL),
('WB17***C58B0', '31121178', 'Purchase_Data_Bundle', 'data_bundle', '216***', 'bundle', 27.000, 27000, 1, 0, '3a19ae72-8023-4d25-92c6-43b0328fc2f7', 2, '272870ujg', '0', 27000, '2025-07-02 09:07:34', 0, '2025-07-02 09:07:34', '2025-07-02 09:08:18'),
('WC5E80***C69', '31121171', 'publicCustomer', 'recharge_unlogged', '216***', 'recharge', 57.000, 57000, 0, 0, '9531c8f7-935a-49eb-b62d-294984da8dc7', NULL, NULL, NULL, 0, NULL, 0, '2025-07-02 09:06:11', NULL),
('TX20250723001', 'BE20250723001', 'CUST123', 'mobile_app', 'input_example', 'payment', 150.250, 15025, 1, 0, 'ORD20250723-001', 2, 'APPROVAL123', NULL, 15025, '2025-07-23 14:30:00', 0, '2025-07-23 09:00:00', '2025-07-23 09:15:00');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `uid` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `phoneNumber` varchar(20) DEFAULT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'admin',
  `isBlocked` tinyint(1) NOT NULL DEFAULT 0,
  `isValidated` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `uid`, `email`, `password`, `name`, `created_at`, `phoneNumber`, `role`, `isBlocked`, `isValidated`) VALUES
(26, '3b3c4f44-6aff-452f-a0d1-89f18a3ddf98', 'mour6ccccccccccc@gmail.com', '$2b$10$A8hts/oeL69/Mv5gVXJNVu.vX0zrImvfC6GWSJOnU88R.oQi2OcFW', 'mour6ccccccccccc@gmail.com', '2025-07-14 11:30:27', NULL, 'visitor', 1, 0),
(28, 'acef407d-a5cd-4047-99ea-6cc1e2419752', 'mourad@esprit.tn', '$2b$10$uMxt3LbCstUoKgxB3dGAVO.a4.8Ee8svZn.mb1HznncuaJR3HkaYu', 'mourad@esprit.tn', '2025-07-14 13:02:13', NULL, 'visitor', 0, 1),
(51, 'b26f0a3e-f819-4f4b-95db-ef27e6f98e34', 'SAMI@gmail.com', '$2b$10$oXlWlLHg3cDFJR0KIPhobOhFFZBugowaW9VJFZAAfE7TKrrGspXve', 'SAMI', '2025-08-04 08:38:41', NULL, 'visitor', 0, 1),
(55, '1f32744d-5d47-4fc6-b616-79a5e91de11c', 'monir@gmail.com', '$2b$10$BFXALRkd5TSFp1p7tJWeEeZCnRhR9BbKl4RON0zV40Pm6sbQ28wMq', 'monir@gmail.com', '2025-08-04 12:31:06', NULL, 'visitor', 0, 1),
(63, '319bdc08-a655-4a77-9e57-751acb5bda96', 'missaoui.mFEDFDFourad@esprit.tn', '$2b$10$1TKI1lNwz0tZo4uRLlTDEOxIoA9bVPYzkSPa2pgozlc36zjmJWKsK', 'MISSAOUSDSQDI', '2026-01-30 10:59:48', NULL, 'visitor', 0, 1),
(64, 'f77ee9f2-9874-4e16-aeb3-957029903adb', 'ooredoosuperadmin@ooredoo.tn', '$2b$10$8zbfKeAqIMJscZWxtN9I7OpQ5yaUz5FagtNnttv7G4J0ZYFaEnYY2', 'ooredoosuperadmin', '2026-01-30 11:00:56', NULL, 'admin', 0, 1),
(65, 'cfdae1fc-de36-44f8-a339-762aa88ab246', 'missaoui.moFSDFurad@esprit.tn', '$2b$10$ez0w3bzvlQO8YTK5dtxhqeY3OgMORAWCPAXbwDLzZQVW8Vmj04KRe', 'MISSAOUI', '2026-01-30 11:07:14', NULL, 'admin', 0, 1);

-- --------------------------------------------------------

--
-- Structure de la table `user_logs`
--

CREATE TABLE `user_logs` (
  `id` int(11) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `action` varchar(100) NOT NULL,
  `timestamp` datetime DEFAULT current_timestamp(),
  `details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `user_logs`
--

INSERT INTO `user_logs` (`id`, `user_email`, `action`, `timestamp`, `details`) VALUES
(1, 'mourad@esprit.tn', 'login', '2025-07-21 10:34:29', 'Connexion réussie'),
(2, 'mourad@esprit.tn', 'password_reset', '2025-07-21 10:34:52', 'Mot de passe changé'),
(3, 'mourad@esprit.tn', 'login', '2025-07-21 11:03:50', 'Connexion réussie'),
(4, 'mourad@esprit.tn', 'search', '2025-07-21 11:04:02', 'Recherche dans dashboard : e'),
(5, 'mourad@esprit.tn', 'search', '2025-07-21 11:04:04', 'Recherche dans dashboard : \"'),
(6, 'mourad@esprit.tn', 'search', '2025-07-21 11:04:07', 'Recherche dans dashboard : 3'),
(7, 'mourad@esprit.tn', 'view_details', '2025-07-21 11:15:38', 'Consultation détails transaction ID : W1104FD86**'),
(8, 'mourad@esprit.tn', 'view_details', '2025-07-21 11:15:42', 'Consultation détails transaction ID : W15B0DD20**'),
(9, 'mourad@esprit.tn', 'logout', '2025-07-21 11:18:08', 'Déconnexion de l’utilisateur'),
(10, 'mourad@esprit.tn', 'login', '2025-07-21 11:18:11', 'Connexion réussie'),
(11, 'mourad@esprit.tn', 'search', '2025-07-21 11:20:24', 'Recherche avec filtres - ID: 3, Statut: 0, Type: bundle, Date début: 2025-07-25, Date fin: 2025-07-24'),
(12, 'mourad@esprit.tn', 'search', '2025-07-21 11:20:25', 'Recherche avec filtres - ID: 3, Statut: 0, Type: bundle, Date début: 2025-07-25, Date fin: 2025-07-24'),
(13, 'mourad@esprit.tn', 'logout', '2025-07-21 11:21:01', 'Déconnexion de l’utilisateur'),
(14, 'ichaabaqsddsn@gmail.com', 'login', '2025-07-21 11:21:33', 'Connexion réussie'),
(15, 'ichaabaqsddsn@gmail.com', 'login', '2025-07-21 11:42:34', 'Connexion réussie'),
(16, 'mourad76@gmail.com', 'login', '2025-07-21 11:42:42', 'Connexion réussie'),
(17, 'mourad76@gmail.com', 'login', '2025-07-21 11:43:02', 'Connexion réussie'),
(18, 'mourad@esprit.tn', 'login', '2025-07-21 11:43:10', 'Connexion réussie'),
(19, 'mourad@esprit.tn', 'search', '2025-07-21 11:43:13', 'Recherche dans dashboard : f'),
(20, 'mourad@esprit.tn', 'search', '2025-07-21 11:43:13', 'Recherche dans dashboard : fd'),
(21, 'mourad@esprit.tn', 'search', '2025-07-21 11:43:13', 'Recherche dans dashboard : fdd'),
(22, 'mourad@esprit.tn', 'logout', '2025-07-21 11:43:19', 'Déconnexion de l’utilisateur'),
(23, 'mourad76@gmail.com', 'login', '2025-07-21 11:43:24', 'Connexion réussie'),
(24, 'mourad@esprit.tn', 'login', '2025-07-21 11:51:51', 'Connexion réussie'),
(25, 'mourad@esprit.tn', 'search', '2025-07-21 11:51:54', 'Recherche dans dashboard : d'),
(26, 'mourad@esprit.tn', 'search', '2025-07-21 11:51:54', 'Recherche dans dashboard : dd'),
(27, 'mourad@esprit.tn', 'search', '2025-07-21 11:51:54', 'Recherche dans dashboard : dds'),
(28, 'mourad@esprit.tn', 'search', '2025-07-21 11:51:54', 'Recherche dans dashboard : ddsd'),
(29, 'mourad@esprit.tn', 'search', '2025-07-21 11:51:54', 'Recherche dans dashboard : ddsds'),
(30, 'mourad@esprit.tn', 'search', '2025-07-21 11:51:54', 'Recherche dans dashboard : ddsdsq'),
(31, 'mourad@esprit.tn', 'logout', '2025-07-21 11:51:57', 'Déconnexion de l’utilisateur'),
(32, 'mourad76@gmail.com', 'login', '2025-07-21 11:52:01', 'Connexion réussie'),
(33, 'mourad@esprit.tn', 'login', '2025-07-21 12:22:22', 'Connexion réussie'),
(34, 'mourad@esprit.tn', 'view_details', '2025-07-21 12:22:29', 'Consultation détails transaction ID : W714***90494'),
(35, 'mourad@esprit.tn', 'logout', '2025-07-21 12:22:32', 'Déconnexion de l’utilisateur'),
(36, 'mourad76@gmail.com', 'login', '2025-07-21 12:22:37', 'Connexion réussie'),
(37, 'mourad76@gmail.com', 'login', '2025-07-22 11:05:10', 'Connexion réussie'),
(38, 'mourad@esprit.tn', 'login', '2025-07-22 11:08:51', 'Connexion réussie'),
(39, 'mourad@esprit.tn', 'search', '2025-07-22 11:08:53', 'Recherche dans dashboard : C'),
(40, 'mourad@esprit.tn', 'search', '2025-07-22 11:08:54', 'Recherche dans dashboard : CD'),
(41, 'mourad@esprit.tn', 'search', '2025-07-22 11:08:54', 'Recherche dans dashboard : CDS'),
(42, 'mourad@esprit.tn', 'search', '2025-07-22 11:08:59', 'Recherche avec filtres - ID: tous, Statut: 0, Type: tous, Date début: non spécifiée, Date fin: non spécifiée'),
(43, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:09:05', 'Consultation détails transaction ID : W15B0DD20**'),
(44, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:09:07', 'Consultation détails transaction ID : W2B9092**5F7F'),
(45, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:09:09', 'Consultation détails transaction ID : W2B9092**5F7F'),
(46, 'mourad@esprit.tn', 'logout', '2025-07-22 11:09:11', 'Déconnexion de l’utilisateur'),
(47, 'mourad76@gmail.com', 'login', '2025-07-22 11:09:15', 'Connexion réussie'),
(48, 'mourad@esprit.tn', 'login', '2025-07-22 11:09:51', 'Connexion réussie'),
(49, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:03', 'Consultation détails transaction ID : W15B0DD20**'),
(50, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:05', 'Consultation détails transaction ID : W2B9092**5F7F'),
(51, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:07', 'Consultation détails transaction ID : W1104FD86**'),
(52, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:08', 'Consultation détails transaction ID : W18C59B*'),
(53, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:10', 'Consultation détails transaction ID : W1104FD86**'),
(54, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:11', 'Consultation détails transaction ID : W2B9092**5F7F'),
(55, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:16', 'Consultation détails transaction ID : W66***4F645D'),
(56, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:18', 'Consultation détails transaction ID : W4AA343B***82E'),
(57, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:20', 'Consultation détails transaction ID : W18C59B*'),
(58, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:22', 'Consultation détails transaction ID : W2B9092**5F7F'),
(59, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:24', 'Consultation détails transaction ID : W18C59B*'),
(60, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:25', 'Consultation détails transaction ID : W2B9092**5F7F'),
(61, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:27', 'Consultation détails transaction ID : W714***90494'),
(62, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:29', 'Consultation détails transaction ID : W15B0DD20**'),
(63, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:33', 'Consultation détails transaction ID : W2B9092**5F7F'),
(64, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:10:35', 'Consultation détails transaction ID : W66***4F645D'),
(65, 'mourad@esprit.tn', 'logout', '2025-07-22 11:10:40', 'Déconnexion de l’utilisateur'),
(66, 'mourad76@gmail.com', 'login', '2025-07-22 11:10:46', 'Connexion réussie'),
(67, 'mourad@esprit.tn', 'login', '2025-07-22 11:11:16', 'Connexion réussie'),
(68, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:19', 'Consultation détails transaction ID : W15B0DD20**'),
(69, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:21', 'Consultation détails transaction ID : W15B0DD20**'),
(70, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:22', 'Consultation détails transaction ID : W18C59B*'),
(71, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:24', 'Consultation détails transaction ID : W18C59B*'),
(72, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:26', 'Consultation détails transaction ID : W18C59B*'),
(73, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:29', 'Consultation détails transaction ID : W2B9092**5F7F'),
(74, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:30', 'Consultation détails transaction ID : W2B9092**5F7F'),
(75, 'mourad@esprit.tn', 'view_details', '2025-07-22 11:11:32', 'Consultation détails transaction ID : W18C59B*'),
(76, 'mourad76@gmail.com', 'login', '2025-07-22 11:11:39', 'Connexion réussie'),
(115, 'mourad@esprit.tn', 'login', '2025-07-23 10:57:11', 'Connexion réussie'),
(116, 'mourad@esprit.tn', 'view_details', '2025-07-23 10:57:14', 'Consultation détails transaction ID : W2B9092**5F7F'),
(117, 'mourad@esprit.tn', 'search', '2025-07-23 10:57:18', 'Recherche dans dashboard : F'),
(118, 'mourad@esprit.tn', 'search', '2025-07-23 10:57:19', 'Recherche dans dashboard : FF'),
(119, 'mourad@esprit.tn', 'search', '2025-07-23 10:57:32', 'Recherche avec filtres - ID: tous, Statut: 1, Type: invoice, Date début: non spécifiée, Date fin: non spécifiée'),
(120, 'mourad@esprit.tn', 'logout', '2025-07-23 10:57:40', 'Déconnexion de l’utilisateur'),
(121, 'mourad76@gmail.com', 'login', '2025-07-23 10:57:46', 'Connexion réussie'),
(122, 'mourad76@gmail.com', 'login', '2025-07-23 11:04:52', 'Connexion réussie'),
(123, 'mourad76@gmail.com', 'logout', '2025-07-23 11:06:14', 'Déconnexion de l’utilisateur'),
(124, 'mourad76@gmail.com', 'login', '2025-07-23 11:06:16', 'Connexion réussie'),
(125, 'mourad@esprit.tn', 'login', '2025-07-23 11:07:55', 'Connexion réussie'),
(126, 'mourad@esprit.tn', 'view_details', '2025-07-23 11:08:06', 'Consultation détails transaction ID : W1104FD86**'),
(127, 'mourad@esprit.tn', 'logout', '2025-07-23 11:13:16', 'Déconnexion de l’utilisateur'),
(128, 'mourad76@gmail.com', 'login', '2025-07-23 11:13:20', 'Connexion réussie'),
(129, 'mourad76@gmail.com', 'login', '2025-08-01 10:06:37', 'Connexion réussie'),
(130, 'mourad@esprit.tn', 'login', '2025-08-01 10:07:14', 'Connexion réussie'),
(131, 'mourad@esprit.tn', 'view_details', '2025-08-01 10:15:09', 'Consultation détails transaction ID : W1104FD86**'),
(132, 'mourad@esprit.tn', 'logout', '2025-08-01 10:15:48', 'Déconnexion de l’utilisateur'),
(133, 'mourad76@gmail.com', 'login', '2025-08-01 10:16:01', 'Connexion réussie'),
(134, 'mourad76@gmail.com', 'login', '2025-08-01 10:25:13', 'Connexion réussie'),
(135, 'mourad76@gmail.com', 'login', '2025-08-01 11:46:16', 'Connexion réussie'),
(136, 'mourad76@gmail.com', 'logout', '2025-08-01 12:26:02', 'Déconnexion de l’utilisateur'),
(137, 'mourad@esprit.tn', 'login', '2025-08-01 12:26:11', 'Connexion réussie'),
(138, 'mourad@esprit.tn', 'logout', '2025-08-01 13:39:27', 'Déconnexion de l’utilisateur'),
(139, 'mourad76@gmail.com', 'login', '2025-08-01 13:40:17', 'Connexion réussie'),
(140, 'mourad76@gmail.com', 'login', '2025-08-01 13:44:54', 'Connexion réussie'),
(141, 'mourad76@gmail.com', 'login', '2025-08-01 13:51:10', 'Connexion réussie'),
(142, 'mourad76@gmail.com', 'login', '2025-08-01 13:53:36', 'Connexion réussie'),
(143, 'mourad76@gmail.com', 'login', '2025-08-01 13:57:59', 'Connexion réussie'),
(144, 'mourad76@gmail.com', 'login', '2025-08-03 10:27:10', 'Connexion réussie'),
(145, 'mourad76@gmail.com', 'login', '2025-08-03 10:30:38', 'Connexion réussie'),
(146, 'mourad76@gmail.com', 'login', '2025-08-03 10:42:06', 'Connexion réussie'),
(147, 'mourad76@gmail.com', 'login', '2025-08-03 10:44:15', 'Connexion réussie'),
(148, 'mourad76@gmail.com', 'login', '2025-08-03 10:49:14', 'Connexion réussie'),
(149, 'mourad76@gmail.com', 'login', '2025-08-03 10:52:06', 'Connexion réussie'),
(150, 'mourad76@gmail.com', 'login', '2025-08-03 11:16:37', 'Connexion réussie'),
(151, 'mourad76@gmail.com', 'login', '2025-08-03 11:17:34', 'Connexion réussie'),
(152, 'mourad76@gmail.com', 'login', '2025-08-03 11:19:08', 'Connexion réussie'),
(153, 'mourad76@gmail.com', 'login', '2025-08-03 11:19:29', 'Connexion réussie'),
(154, 'mourad76@gmail.com', 'login', '2025-08-03 11:19:45', 'Connexion réussie'),
(155, 'mourad76@gmail.com', 'login', '2025-08-03 11:20:17', 'Connexion réussie'),
(156, 'mourad76@gmail.com', 'login', '2025-08-03 11:21:12', 'Connexion réussie'),
(157, 'mourad76@gmail.com', 'login', '2025-08-03 11:24:03', 'Connexion réussie'),
(158, 'mourad76@gmail.com', 'login', '2025-08-03 11:35:33', 'Connexion réussie'),
(159, 'mourad76@gmail.com', 'login', '2025-08-03 11:36:04', 'Connexion réussie'),
(160, 'mourad76@gmail.com', 'login', '2025-08-03 11:43:18', 'Connexion réussie'),
(161, 'mourad76@gmail.com', 'login', '2025-08-03 11:48:32', 'Connexion réussie'),
(162, 'mourad76@gmail.com', 'login', '2025-08-03 11:48:56', 'Connexion réussie'),
(163, 'mourad76@gmail.com', 'login', '2025-08-03 11:49:19', 'Connexion réussie'),
(164, 'mourad76@gmail.com', 'login', '2025-08-03 11:52:44', 'Connexion réussie'),
(165, 'mourad76@gmail.com', 'login', '2025-08-03 11:53:08', 'Connexion réussie'),
(166, 'mourad76@gmail.com', 'login', '2025-08-03 11:58:04', 'Connexion réussie'),
(167, 'mourad76@gmail.com', 'login', '2025-08-03 11:58:42', 'Connexion réussie'),
(168, 'mourad76@gmail.com', 'login', '2025-08-03 12:01:41', 'Connexion réussie'),
(169, 'mourad76@gmail.com', 'login', '2025-08-03 12:03:10', 'Connexion réussie'),
(170, 'mourad76@gmail.com', 'password_reset', '2025-08-03 12:03:48', 'Mot de passe changé'),
(171, 'mourad76@gmail.com', 'password_reset', '2025-08-03 12:03:58', 'Mot de passe changé'),
(172, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'logout', '2025-08-03 12:04:04', 'Déconnexion de l’utilisateur'),
(173, 'mourad76@gmail.com', 'login', '2025-08-03 12:04:06', 'Connexion réussie'),
(174, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'login', '2025-08-03 12:04:54', 'Connexion réussie'),
(175, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'login', '2025-08-03 12:06:06', 'Connexion réussie'),
(176, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'login', '2025-08-03 12:06:28', 'Connexion réussie'),
(177, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'password_reset', '2025-08-03 12:07:35', 'Mot de passe changé'),
(178, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'logout', '2025-08-03 12:07:42', 'Déconnexion de l’utilisateur'),
(179, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'login', '2025-08-03 12:07:44', 'Connexion réussie'),
(180, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'login', '2025-08-03 12:07:52', 'Connexion réussie'),
(181, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'view_details', '2025-08-03 12:26:51', 'Consultation détails transaction ID : W1104FD86**'),
(182, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'view_details', '2025-08-03 12:44:59', 'Consultation détails transaction ID : W336**25295C'),
(183, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'view_details', '2025-08-03 12:45:07', 'Consultation détails transaction ID : W1104FD86**'),
(184, 'mourad76@gmail.com', 'login', '2025-08-04 09:35:34', 'Connexion réussie'),
(185, 'mockkkkkkkkkkkkkkkkkkkurad76@gmail.com', 'login', '2025-08-04 09:37:28', 'Connexion réussie'),
(186, 'SAMI@gmail.com', 'login', '2025-08-04 09:38:45', 'Connexion réussie'),
(187, 'SAMI@gmail.com', 'view_details', '2025-08-04 09:38:52', 'Consultation détails transaction ID : W1104FD86**'),
(188, 'SAMI@gmail.com', 'logout', '2025-08-04 09:38:59', 'Déconnexion de l’utilisateur'),
(189, 'mourad76@gmail.com', 'login', '2025-08-04 09:39:43', 'Connexion réussie'),
(190, 'mourad76@gmail.com', 'login', '2025-08-04 09:40:40', 'Connexion réussie'),
(191, 'mourad76@gmail.com', 'view_details', '2025-08-04 09:50:48', 'Consultation détails transaction ID : W15B0DD20**'),
(192, 'mourad76@gmail.com', 'login', '2025-08-04 10:01:30', 'Connexion réussie'),
(193, 'mourad76@gmail.com', 'login', '2025-08-04 10:20:07', 'Connexion réussie'),
(194, 'mourad76@gmail.com', 'login', '2025-08-04 13:26:16', 'Connexion réussie'),
(195, 'mourad76@gmail.com', 'logout', '2025-08-04 13:30:26', 'Déconnexion de l’utilisateur'),
(196, 'mourad76@gmail.com', 'login', '2025-08-04 13:30:29', 'Connexion réussie'),
(197, 'mourad76@gmail.com', 'logout', '2025-08-04 13:30:36', 'Déconnexion de l’utilisateur'),
(198, 'monir@gmail.com', 'login', '2025-08-04 14:07:16', 'Connexion réussie'),
(199, 'monir@gmail.com', 'logout', '2025-08-04 14:07:30', 'Déconnexion de l’utilisateur'),
(200, 'monir@gmail.com', 'login', '2025-08-04 14:07:34', 'Connexion réussie'),
(201, 'mourad76@gmail.com', 'login', '2025-08-05 09:49:29', 'Connexion réussie'),
(202, 'mourad@esprit.tn', 'login', '2025-08-05 09:54:59', 'Connexion réussie'),
(203, 'mourad@esprit.tn', 'logout', '2025-08-05 09:56:11', 'Déconnexion de l’utilisateur'),
(204, 'mourad@esprit.tn', 'login', '2025-08-05 09:59:08', 'Connexion réussie'),
(205, 'mourad@esprit.tn', 'logout', '2025-08-05 10:00:59', 'Déconnexion de l’utilisateur'),
(206, 'mourad@esprit.tn', 'login', '2025-08-05 10:03:19', 'Connexion réussie'),
(207, 'mourad@esprit.tn', 'logout', '2025-08-05 10:21:31', 'Déconnexion de l’utilisateur'),
(208, 'mourad@esprit.tn', 'login', '2025-08-05 10:21:34', 'Connexion réussie'),
(209, 'mourad@esprit.tn', 'logout', '2025-08-05 10:25:08', 'Déconnexion de l’utilisateur'),
(210, 'mourad@esprit.tn', 'login', '2025-08-05 10:25:11', 'Connexion réussie'),
(211, 'mourad@esprit.tn', 'logout', '2025-08-05 10:27:52', 'Déconnexion de l’utilisateur'),
(212, 'mourad@esprit.tn', 'login', '2025-08-05 10:38:30', 'Connexion réussie'),
(213, 'mourad@esprit.tn', 'logout', '2025-08-05 10:38:34', 'Déconnexion de l’utilisateur'),
(214, 'mourad@esprit.tn', 'login', '2025-08-05 10:38:37', 'Connexion réussie'),
(215, 'mourad@esprit.tn', 'logout', '2025-08-05 10:38:44', 'Déconnexion de l’utilisateur'),
(216, 'mourad@esprit.tn', 'login', '2025-08-05 10:39:03', 'Connexion réussie'),
(217, 'missaoui.mourad@esprit.tn', 'login', '2025-08-05 12:03:20', 'Connexion réussie'),
(218, 'missaoui.mourad@esprit.tn', 'logout', '2025-08-05 12:03:26', 'Déconnexion de l’utilisateur'),
(219, 'mourad@esprit.tn', 'login', '2025-08-05 13:53:28', 'Connexion réussie'),
(220, 'missaoui.mourad@esprit.tn', 'login', '2025-08-05 14:22:28', 'Connexion réussie'),
(221, 'inconnu', 'logout', '2025-08-05 14:22:41', 'Déconnexion de l’utilisateur'),
(222, 'mourad@esprit.tn', 'login', '2025-08-08 16:29:58', 'Connexion réussie'),
(223, 'mourad@esprit.tn', 'logout', '2025-08-08 16:30:02', 'Déconnexion de l’utilisateur'),
(224, 'mourad@esprit.tn', 'login', '2025-08-08 17:13:54', 'Connexion réussie'),
(225, 'mourad@esprit.tn', 'logout', '2025-08-08 17:14:01', 'Déconnexion de l’utilisateur'),
(226, 'mourad@esprit.tn', 'login', '2025-08-08 17:14:03', 'Connexion réussie'),
(227, 'mourad@esprit.tn', 'login', '2025-08-08 20:16:30', 'Connexion réussie'),
(228, 'mourad@esprit.tn', 'logout', '2025-08-08 20:16:37', 'Déconnexion de l’utilisateur'),
(229, 'mourad@esprit.tn', 'login', '2025-08-08 20:40:56', 'Connexion réussie'),
(230, 'mourad@esprit.tn', 'login', '2025-09-24 10:29:43', 'Connexion réussie'),
(231, 'mourad@esprit.tn', 'logout', '2025-09-24 10:29:47', 'Déconnexion de l’utilisateur'),
(232, 'mourad@esprit.tn', 'login', '2025-09-24 10:29:50', 'Connexion réussie'),
(233, 'mourad@esprit.tn', 'logout', '2025-09-24 10:29:55', 'Déconnexion de l’utilisateur'),
(234, 'mourad76@gmail.com', 'login', '2025-09-24 10:30:01', 'Connexion réussie'),
(235, 'missaoui.mFEDFDFourad@esprit.tn', 'view_details', '2026-01-30 11:00:18', 'Consultation détails transaction ID : W1104FD86**'),
(236, 'missaoui.mFEDFDFourad@esprit.tn', 'logout', '2026-01-30 11:00:36', 'Déconnexion de l’utilisateur'),
(237, 'ooredoosuperadmin@ooredoo.tn', 'search', '2026-01-30 11:08:30', 'Recherche avec filtres - ID: \'\"\', Statut: 0, Type: invoice, Date début: non spécifiée, Date fin: non spécifiée'),
(238, 'ooredoosuperadmin@ooredoo.tn', 'search', '2026-01-30 11:08:31', 'Recherche avec filtres - ID: \'\"\', Statut: 0, Type: invoice, Date début: non spécifiée, Date fin: non spécifiée');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `user_logs`
--
ALTER TABLE `user_logs`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT pour la table `user_logs`
--
ALTER TABLE `user_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=239;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
