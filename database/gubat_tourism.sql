-- Gubat Tourism Portal - MySQL / MariaDB Database Export
-- Generated on 2026-12-06 05:37:09

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET FOREIGN_KEY_CHECKS = 0;
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS `gubat_tourism` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `gubat_tourism`;

-- --------------------------------------------------------
-- Table structure for `provinces`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `provinces`;
CREATE TABLE `provinces` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `provinces` (1 rows)
INSERT INTO `provinces` (`id`, `name`, `created_at`, `updated_at`) VALUES (1, 'Sorsogon', '2026-10-13 14:36:27', '2026-10-13 14:36:27');

-- --------------------------------------------------------
-- Table structure for `municipalities`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `municipalities`;
CREATE TABLE `municipalities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `province_id` bigint unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `municipalities_province_id_foreign` (`province_id`),
  CONSTRAINT `municipalities_province_id_foreign` FOREIGN KEY (`province_id`) REFERENCES `provinces` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `municipalities` (13 rows)
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (1, 1, 'Gubat', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (2, 1, 'Bulusan', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (3, 1, 'Donsol', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (4, 1, 'Pilar', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (5, 1, 'Castilla', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (6, 1, 'Barcelona', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (7, 1, 'Irosin', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (8, 1, 'Bulan', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (9, 1, 'Matnog', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (10, 1, 'Juban', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (11, 1, 'Prieto Diaz', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (12, 1, 'Santa Magdalena', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `municipalities` (`id`, `province_id`, `name`, `created_at`, `updated_at`) VALUES (13, 1, 'Sorsogon City', '2026-10-13 14:36:27', '2026-10-13 14:36:27');

-- --------------------------------------------------------
-- Table structure for `barangays`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `barangays`;
CREATE TABLE `barangays` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `municipality_id` bigint unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `barangays_municipality_id_foreign` (`municipality_id`),
  CONSTRAINT `barangays_municipality_id_foreign` FOREIGN KEY (`municipality_id`) REFERENCES `municipalities` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `barangays` (21 rows)
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (1, 1, 'Rizal', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (2, 1, 'Pinontingan', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (3, 1, 'Panganiban', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (4, 1, 'Cota-na-daco', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (5, 1, 'Ariman', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (6, 1, 'Bulacao', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (7, 1, 'Tigkiw', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (8, 1, 'Paco', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (9, 2, 'Dancalan', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (10, 2, 'San Roque', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (11, 6, 'Poblacion', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (12, 6, 'Macalaya', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (13, 1, 'Buenavista', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (14, 1, 'Bagacay', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (15, 1, 'Cogon', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (16, 1, 'Cogon-San Ignacio', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (17, 1, 'Nazareno', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (18, 1, 'Villareal', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (19, 1, 'Luna-Candol', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (20, 1, 'Poblacion', '2026-10-24 02:26:21', '2026-10-24 02:26:21');
INSERT INTO `barangays` (`id`, `municipality_id`, `name`, `created_at`, `updated_at`) VALUES (21, 1, 'Bentuco', '2026-11-12 03:13:58', '2026-11-12 03:13:58');

-- --------------------------------------------------------
-- Table structure for `resorts`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `resorts`;
CREATE TABLE `resorts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `barangay_id` bigint unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `address` varchar(255) DEFAULT NULL,
  `google_map_url` varchar(255) DEFAULT NULL,
  `rating` decimal(3,2) NOT NULL DEFAULT '5.00',
  `reviews_count` int NOT NULL DEFAULT '0',
  `category` varchar(255) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `gallery_images` json DEFAULT NULL,
  `is_lgu_approved` tinyint(1) NOT NULL DEFAULT '1',
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `resorts_barangay_id_foreign` (`barangay_id`),
  CONSTRAINT `resorts_barangay_id_foreign` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `resorts` (13 rows)
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (1, 2, 'Gubat Bay Beach Resort', 'Premium beach view rooms with swimming pool, seafood dining, and sunset lounge decks.', 'Pinontingan, Gubat, Sorsogon', 'https://maps.google.com/?q=Gubat+Bay+Beach+Resort+Sorsogon', '4.9', 95, 'luxury', 'https://images.unsplash.com/photo-1540555700478-4be289fbecef?auto=format&fit=crop&w=600&q=80', '[\"https:\\/\\/images.unsplash.com\\/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=800&q=80\"]', 1, 0, '2026-10-13 14:36:27', '2026-11-12 00:43:37', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (2, 1, 'Surfside Cottages & Homestay', 'Authentic native nipa cottages next to the surf camp. Authentic island experience with ocean breezes.', 'Rizal, Gubat, Sorsogon', 'https://maps.google.com/?q=Rizal+Beach+Gubat+Sorsogon', '4.6', 112, 'eco', 'https://images.unsplash.com/photo-1596394516093-501ba68a0ba6?auto=format&fit=crop&w=600&q=80', '[\"https:\\/\\/images.unsplash.com\\/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1510414842594-a61c69b5ae57?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1544551763-46a013bb70d5?auto=format&fit=crop&w=800&q=80\"]', 1, 0, '2026-10-13 14:36:27', '2026-11-12 03:41:38', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (3, 1, 'Pacific Breeze Eco Lodge', 'Modern concrete-native fusion villas with private balconies facing the beach. Powered by solar.', 'Rizal Beach, Gubat, Sorsogon', 'https://maps.google.com/?q=Lola+Sayong+Surf+Camp+Gubat+Sorsogon', '4.8', 45, 'eco', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=600&q=80', '[\"https:\\/\\/images.unsplash.com\\/photo-1540541338287-41700207dee6?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=800&q=80\"]', 1, 0, '2026-10-13 14:36:27', '2026-11-12 03:41:43', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (4, 1, 'Buenavista Surf Cabin', 'Cozy budget-friendly cabins perfect for solo travelers, backpackers and surf enthusiasts.', 'Rizal, Gubat, Sorsogon', 'https://maps.google.com/?q=Rizal+Beach+Gubat+Sorsogon', '4.5', 32, 'budget', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=80', '[\"https:\\/\\/images.unsplash.com\\/photo-1510414842594-a61c69b5ae57?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=800&q=80\"]', 1, 0, '2026-10-13 14:36:27', '2026-10-30 13:54:54', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (5, 5, 'Sorsogon Sunset Villa', 'An entire private villa featuring a fully equipped kitchen, private garden, and family-friendly amenities.', 'Ariman, Gubat, Sorsogon', 'https://maps.google.com/?q=Ariman+Gubat+Sorsogon', '4.7', 18, 'homestay', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=600&q=80', '[\"https:\\/\\/images.unsplash.com\\/photo-1613977257363-707ba9348227?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1512917774080-9991f1c4c750?auto=format&fit=crop&w=800&q=80\"]', 1, 0, '2026-10-13 14:36:27', '2026-11-12 00:10:43', '2026-11-12 00:10:43');
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (6, 1, 'Rizal Beach Resort Hotel', 'Iconic beachfront hotel along a sweeping cove facing the San Bernardino Strait. Features spacious guest rooms, apartelle suites, a swimming pool, dining restaurant, function halls, and beachfront day cottages.', 'Barangay Rizal, Gubat, Sorsogon', 'https://maps.google.com/?q=Rizal+Beach+Resort+Hotel+Gubat+Sorsogon', '4.8', 185, 'luxury', 'images/resorts/rizal_beach_resort_hotel.jpg', NULL, 1, 1, '2026-10-24 02:26:21', '2026-10-24 02:57:46', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (7, 14, 'Sea-Clusion Beach Resort', 'A rustic coastal sanctuary with native bamboo and nipa A-frame cottages set among coconut palms and stone walkways. Features fan and AC cabins, access to swimming pool areas, and budget-friendly day and overnight stays.', 'Purok 0, Bagacay, Gubat, Sorsogon', 'https://maps.google.com/?q=Sea-Clusion+Beach+Resort+Bagacay+Gubat+Sorsogon', '4.75', 96, 'eco', 'images/resorts/sea_clusion_beach_resort.jpg', NULL, 1, 1, '2026-10-24 02:26:21', '2026-10-24 02:57:46', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (8, 13, 'Pipa de Playa', 'A premier beachfront restobar where casual elegance meets the rhythm of the ocean. Blends organic bamboo architecture, rattan furniture, and warm string lights for enchanting golden-hour sunsets and coastal dinners.', 'Buenavista Shoreline, Gubat, Sorsogon', 'https://maps.google.com/?q=Pipa+de+Playa+Buenavista+Gubat+Sorsogon', '4.9', 165, 'luxury', 'images/resorts/pipa_de_playa.jpg', NULL, 1, 1, '2026-10-24 02:26:21', '2026-10-24 02:57:46', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (9, 13, 'Casa Adelai', 'A cozy private oceanfront A-frame cabin combining rustic tropical charm with modern living. Features direct beach frontage, panoramic Pacific sunrise views, a fully equipped kitchen, and a pet-friendly atmosphere.', 'Purok Uno, Buenavista, Gubat, Sorsogon', 'https://maps.google.com/?q=Casa+Adelai+Buenavista+Gubat+Sorsogon', '4.85', 54, 'homestay', 'images/resorts/casa_adelai.jpg', NULL, 1, 1, '2026-10-24 02:26:21', '2026-10-24 02:57:46', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (10, 14, 'Coco-Pili Farm Resort', 'A vibrant agri-relaxation and family getaway opened in 2026. Known for its refreshing swimming pools, private picnic cabanas, lush coconut and pili tree groves, and lively community pool events.', 'Purok 1, Bagacay Junction, Gubat, Sorsogon', 'https://maps.google.com/?q=Coco-Pili+Farm+Resort+Bagacay+Gubat+Sorsogon', '4.8', 78, 'eco', 'images/resorts/coco_pili_farm_resort.jpg', NULL, 1, 1, '2026-10-24 02:26:21', '2026-10-24 02:57:46', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (11, 13, 'Baia Nest Nature Hotel', 'A boutique design hotel harmonizing natural woods with a captivating waterfall feature. Tailored for travelers seeking tranquility, scenic greenery, and restful moments away from daily hustle.', 'Buenavista, Gubat, Sorsogon', 'https://maps.google.com/?q=Baia+Nest+Buenavista+Gubat+Sorsogon', '4.82', 46, 'eco', 'images/resorts/baia_nest.jpg', NULL, 1, 1, '2026-10-24 02:26:21', '2026-10-24 02:57:46', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (12, 13, 'RESHAUS Community Homestay', 'A community-based homestay initiative along the Ariman–Gubat junction. Offers travelers authentic connection with warm local residents, cultural exchange, and comfortable, budget-friendly rooms.', 'Ariman–Gubat Junction, Abuyog Road, Buenavista, Gubat, Sorsogon', 'https://maps.google.com/?q=RESHAUS+Buenavista+Gubat+Sorsogon', '4.7', 35, 'homestay', 'images/resorts/reshaus.jpg', NULL, 1, 1, '2026-10-24 02:26:21', '2026-11-05 23:36:25', NULL);
INSERT INTO `resorts` (`id`, `barangay_id`, `name`, `description`, `address`, `google_map_url`, `rating`, `reviews_count`, `category`, `image_url`, `gallery_images`, `is_lgu_approved`, `featured`, `created_at`, `updated_at`, `deleted_at`) VALUES (13, 5, 'New Resort', 'New resort Testing', 'Near the entrance', 'https://www.google.com/maps/search/?api=1&query=Rizal+Beach+Gubat+Sorsogon', 5, 0, 'luxury', 'https://a0.muscache.com/im/pictures/miso/Hosting-35396558/original/6d9c0acb-192f-499f-b455-5eb41dce0ae8.jpeg', NULL, 1, 0, '2026-10-24 06:10:01', '2026-10-24 06:10:01', NULL);

-- --------------------------------------------------------
-- Table structure for `amenities`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `amenities`;
CREATE TABLE `amenities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `icon_class` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `amenities` (10 rows)
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (1, 'Free WiFi', 'bi-wifi', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (2, 'Air Conditioning', 'bi-wind', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (3, 'Swimming Pool', 'bi-water', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (4, 'Beachfront', 'bi-tsunami', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (5, 'Pet Friendly', 'bi-heart-pulse', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (6, 'Free Parking', 'bi-p-circle', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (7, 'Restaurant', 'bi-egg-fried', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (8, 'Kitchen', 'bi-fire', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (9, 'Family Friendly', 'bi-people', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `amenities` (`id`, `name`, `icon_class`, `created_at`, `updated_at`) VALUES (10, 'Hot Shower', 'bi-thermometer-half', '2026-10-13 14:36:27', '2026-10-13 14:36:27');

-- --------------------------------------------------------
-- Table structure for `accommodations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `accommodations`;
CREATE TABLE `accommodations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `resort_id` bigint unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `price_per_night` decimal(10,2) NOT NULL,
  `max_guests` int NOT NULL,
  `total_units` int NOT NULL DEFAULT '1',
  `description` text,
  `image_url` varchar(255) DEFAULT NULL,
  `gallery_images` json DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'approved',
  `rejection_reason` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `accommodations_resort_id_foreign` (`resort_id`),
  CONSTRAINT `accommodations_resort_id_foreign` FOREIGN KEY (`resort_id`) REFERENCES `resorts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `accommodations` (20 rows)
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (1, 1, 'Deluxe Ocean Suite', 'room', 3500, 4, 5, 'Luxurious suite with ocean-facing balcony, premium bedding, and private hot shower.', 'https://images.unsplash.com/photo-1540555700478-4be289fbecef?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (2, 1, 'Standard Twin Room', 'room', 2500, 2, 10, 'Comfortable air-conditioned twin room with side garden view.', 'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (3, 2, 'Family Nipa Cottage', 'cottage', 1800, 6, 5, 'Traditional fan-cooled cottage with high ceiling, beachfront patio and hammocks.', 'https://images.unsplash.com/photo-1596394516093-501ba68a0ba6?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (4, 2, 'Couple\'s Surf Cabin', 'cottage', 1200, 2, 8, 'Compact native cottage perfect for couples, surfers, and solo travelers.', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (5, 3, 'Eco Solar Villa', 'villa', 4500, 4, 3, 'Solar-powered villa with kitchen, AC, and private balcony overlooking Rizal Beach.', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (6, 3, 'Ocean View Loft', 'villa', 3200, 3, 4, 'Cozy loft overlooking Rizal Beach surfing area, with high-speed WiFi and work setup.', 'https://images.unsplash.com/photo-1596394516093-501ba68a0ba6?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (7, 4, 'Dormitory Bed', 'dorm', 600, 1, 20, 'Single bed in a shared 10-bed air-conditioned dorm room, perfect for backpackers.', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (8, 5, 'Entire Countryside Villa', 'villa', 8500, 8, 2, 'Perfect for families. Complete kitchen, private garden, parking, pet friendly, hot water.', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=600&q=80', NULL, 'approved', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (9, 6, 'Family Apartelle Suite', 'villa', 3800, 6, 6, 'Spacious multi-bedroom apartelle with full living area, air conditioning, hot shower, and private oceanview terrace.', 'images/accommodations/rizal_apartelle_suite.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (10, 6, 'Deluxe Ocean View Room', 'room', 2400, 3, 12, 'Air-conditioned double room with direct view of the Pacific waves, cable TV, and private bath.', 'images/accommodations/rizal_ocean_room.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (11, 6, 'Beachside Day Picnic Cottage', 'cottage', 800, 10, 20, 'Covered wooden beach cottage right by the sand, perfect for day outings, picnics, and family gatherings.', 'images/destinations/rizal_beach.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (12, 7, 'Deluxe A-Frame AC Cabin', 'cottage', 2200, 4, 5, 'Charming bamboo A-frame cabin with air conditioning, queen bed, balcony, and swimming pool access.', 'images/accommodations/sea_clusion_a_frame.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (13, 7, 'Native Fan Bamboo Hut', 'cottage', 1100, 2, 8, 'Cozy budget eco-hut with cool sea breeze ventilation, private hammock, and garden courtyard.', 'images/accommodations/sea_clusion_bamboo_hut.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (14, 8, 'Sunset Shoreline Dining Pavilion', 'cottage', 1500, 8, 6, 'Open-air private lounge gazebo right on the sand with dedicated waitstaff service, sunset cocktails, and seaside ambiance.', 'images/accommodations/pipa_sunset_pavilion.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (15, 9, 'Entire Oceanfront A-Frame House', 'villa', 4200, 6, 2, 'Complete oceanfront cabin with master loft, full kitchen, private patio, outdoor shower, and direct beach access.', 'images/accommodations/casa_adelai_interior.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (16, 10, 'Poolside Family Villa', 'villa', 2900, 6, 4, 'Modern air-conditioned villa stepping out onto the sparkling resort pool, surrounded by pili trees.', 'images/accommodations/coco_pili_villa.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (17, 10, 'Agri-Day Cabana with Pool Access', 'cottage', 1200, 8, 10, 'Shaded native cabana with pool wristbands for day visitors, grilling station, and open lawn access.', 'images/resorts/coco_pili_farm_resort.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (18, 11, 'Waterfall View Nature Suite', 'room', 3600, 3, 6, 'Immersive nature suite with private veranda facing the landscaped waterfall, premium king bed, and acoustic design.', 'images/accommodations/baia_nest_suite.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (19, 12, 'Community Guest Room', 'room', 900, 2, 4, 'Clean, welcoming guest bedroom inside a local family residence with shared kitchen privileges and local tour tips.', 'images/accommodations/reshaus_room.jpg', NULL, 'approved', NULL, '2026-10-24 02:26:21', '2026-10-24 02:57:46');
INSERT INTO `accommodations` (`id`, `resort_id`, `name`, `type`, `price_per_night`, `max_guests`, `total_units`, `description`, `image_url`, `gallery_images`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES (20, 13, 'New Accommodation', 'room', 500, 2, 1, 'Testing Room', 'https://a0.muscache.com/im/pictures/miso/Hosting-35396558/original/6d9c0acb-192f-499f-b455-5eb41dce0ae8.jpeg', NULL, 'approved', NULL, '2026-10-24 06:20:43', '2026-10-24 06:23:40');

-- --------------------------------------------------------
-- Table structure for `accommodation_amenity`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `accommodation_amenity`;
CREATE TABLE `accommodation_amenity` (
  `accommodation_id` bigint unsigned NOT NULL,
  `amenity_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`accommodation_id`,`amenity_id`),
  KEY `accommodation_amenity_amenity_id_foreign` (`amenity_id`),
  CONSTRAINT `accommodation_amenity_accommodation_id_foreign` FOREIGN KEY (`accommodation_id`) REFERENCES `accommodations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `accommodation_amenity_amenity_id_foreign` FOREIGN KEY (`amenity_id`) REFERENCES `amenities` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `accommodation_amenity` (96 rows)
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (1, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (1, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (1, 3);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (1, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (1, 7);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (1, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (1, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (2, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (2, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (2, 3);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (2, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (2, 7);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (3, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (3, 5);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (3, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (3, 8);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (3, 9);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (3, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (4, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (4, 5);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (4, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (4, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (5, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (5, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (5, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (5, 8);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (5, 9);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (5, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (5, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (6, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (6, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (6, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (6, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (6, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (7, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (7, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (7, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (8, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (8, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (8, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (8, 8);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (8, 9);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (8, 5);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (8, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (9, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (9, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (9, 3);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (9, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (9, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (9, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (10, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (10, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (10, 3);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (10, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (10, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (10, 7);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (11, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (11, 9);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (11, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (12, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (12, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (12, 3);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (12, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (12, 5);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (13, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (13, 5);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (13, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (13, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (14, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (14, 7);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (14, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (14, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (15, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (15, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (15, 8);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (15, 5);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (15, 4);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (15, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (15, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (16, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (16, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (16, 3);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (16, 9);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (16, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (17, 3);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (17, 9);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (17, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (18, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (18, 2);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (18, 10);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (18, 6);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (18, 7);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (19, 1);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (19, 8);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (19, 5);
INSERT INTO `accommodation_amenity` (`accommodation_id`, `amenity_id`) VALUES (19, 6);

-- --------------------------------------------------------
-- Table structure for `bookings`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `bookings`;
CREATE TABLE `bookings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `accommodation_id` bigint unsigned NOT NULL,
  `guest_name` varchar(255) DEFAULT NULL,
  `guest_email` varchar(255) DEFAULT NULL,
  `guest_phone` varchar(255) DEFAULT NULL,
  `special_requests` text,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `rooms_booked` int NOT NULL DEFAULT '1',
  `guests_count` int NOT NULL DEFAULT '1',
  `status` varchar(255) NOT NULL DEFAULT 'confirmed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bookings_accommodation_id_foreign` (`accommodation_id`),
  CONSTRAINT `bookings_accommodation_id_foreign` FOREIGN KEY (`accommodation_id`) REFERENCES `accommodations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `bookings` (3 rows)
INSERT INTO `bookings` (`id`, `accommodation_id`, `guest_name`, `guest_email`, `guest_phone`, `special_requests`, `check_in`, `check_out`, `rooms_booked`, `guests_count`, `status`, `created_at`, `updated_at`) VALUES (1, 3, NULL, NULL, NULL, NULL, '2026-07-10 00:00:00', '2026-07-13 00:00:00', 3, 6, 'confirmed', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `bookings` (`id`, `accommodation_id`, `guest_name`, `guest_email`, `guest_phone`, `special_requests`, `check_in`, `check_out`, `rooms_booked`, `guests_count`, `status`, `created_at`, `updated_at`) VALUES (2, 3, NULL, NULL, NULL, NULL, '2026-07-14 00:00:00', '2026-07-18 00:00:00', 5, 12, 'confirmed', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `bookings` (`id`, `accommodation_id`, `guest_name`, `guest_email`, `guest_phone`, `special_requests`, `check_in`, `check_out`, `rooms_booked`, `guests_count`, `status`, `created_at`, `updated_at`) VALUES (3, 20, 'juan dela cruz', 'Juan@gmail.com', '9011234356', NULL, '2026-10-25 00:00:00', '2026-10-27 00:00:00', 1, 2, 'confirmed', '2026-10-24 06:26:59', '2026-10-24 06:26:59');

-- --------------------------------------------------------
-- Table structure for `destinations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `destinations`;
CREATE TABLE `destinations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `municipality_id` bigint unsigned NOT NULL,
  `barangay_id` bigint unsigned DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `category` varchar(255) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `gallery_images` json DEFAULT NULL,
  `rating` decimal(3,2) NOT NULL DEFAULT '5.00',
  `reviews_count` int NOT NULL DEFAULT '0',
  `google_map_url` varchar(255) DEFAULT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_spotlight` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `destinations_municipality_id_foreign` (`municipality_id`),
  KEY `destinations_barangay_id_foreign` (`barangay_id`),
  CONSTRAINT `destinations_municipality_id_foreign` FOREIGN KEY (`municipality_id`) REFERENCES `municipalities` (`id`) ON DELETE CASCADE,
  CONSTRAINT `destinations_barangay_id_foreign` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `destinations` (22 rows)
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (1, 1, 1, 'Lola Sayong Surf Camp', 'A community-run surfing paradise with cottages, boards, and certified instructors. Excellent for beginners and advanced surfers alike.', 'Surf Haven', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=80', '[\"images\\/destinations\\/lola_sayong_surf_camp.jpg\",\"images\\/destinations\\/lola_sayong_eco_surfarm.jpg\",\"images\\/destinations\\/angel_surf.jpg\"]', '4.7', 240, NULL, 0, 0, '2026-10-13 14:36:27', '2026-11-12 03:22:48', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (2, 1, 1, 'Rizal Beach', 'A wide, scenic sandy beach stretching along the Pacific Ocean, famous for picnic cottages, beach volleyball, and surfing. Rich in local heritage from its 19th-century origins as historic Malobago.', 'Public Beach', 'images/destinations/rizal_beach.jpg', '[\"images\\/destinations\\/rizal_beach.jpg\",\"images\\/destinations\\/rizal_beach_sunset.jpg\",\"images\\/destinations\\/kendis_beach_garden.jpg\"]', '4.7', 280, 'https://maps.google.com/?q=Rizal+Beach+Gubat+Sorsogon', 1, 0, '2026-10-13 14:36:27', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (3, 6, 20, 'Barcelona Old Church', 'Built in 1874 by the Franciscans, this stone church features coral walls constructed using egg whites as a binding mortar.', 'Heritage Landmark', 'https://images.unsplash.com/photo-1590073844006-33379778ae09?auto=format&fit=crop&w=600&q=80', NULL, '4.9', 320, 'https://maps.google.com/?q=Barcelona+Church+Sorsogon', 0, 0, '2026-10-13 14:36:27', '2026-12-06 05:01:51', '2026-12-06 05:01:51');
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (4, 1, 4, 'St. Anthony of Padua Parish', 'Serving as the center of faith in Gubat since the early 1900s, this historic church features traditional Sorsoganon architectural elements.', 'Century-Old Church', 'images/destinations/destinations_1793891512_ZdVajJ5DTw.jpg', NULL, '4.8', 142, 'https://maps.google.com/?q=St+Anthony+of+Padua+Parish+Gubat+Sorsogon', 1, 0, '2026-10-13 14:36:27', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (5, 1, 6, 'Bulacao Abaca Weaving Association', 'Witness local artisans transform raw abaca fibers into world-class hand-woven mats, slippers, bags, and native tapestries.', 'Livelihood Center', 'https://images.unsplash.com/photo-1513519245088-0e12902e5a38?auto=format&fit=crop&w=600&q=80', NULL, '4.6', 54, 'https://maps.google.com/?q=Gubat+Sorsogon+Abaca+Weavers', 0, 0, '2026-10-13 14:36:27', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (6, 1, 21, 'Bentuco Clay Crafts', 'Learn traditional Bicol clay kneading and pottery wheels. Purchase terracotta cooking pots, planters, and customized garden brick decorations.', 'Traditional Pottery', 'https://images.unsplash.com/photo-1565192647048-f997ded879f0?auto=format&fit=crop&w=600&q=80', NULL, '4.5', 28, 'https://maps.google.com/?q=Bentuco+Gubat+Sorsogon', 0, 0, '2026-10-13 14:36:27', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (7, 1, 20, 'Gubat Heritage Ancestral Houses', 'Explore preserved Bahay na Bato structures featuring capiz shell windows, hardwood pillars, and Spanish era stone foundations.', 'Historical Heritage', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=600&q=80', NULL, '4.4', 38, 'https://maps.google.com/?q=Poblacion+Gubat+Sorsogon', 1, 0, '2026-10-13 14:36:27', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (8, 1, 13, 'Buenavista Tourism Hub and Beach', 'Gateway with a palm-lined baywalk promenade, local food stalls, and fine cream-to-powdery sand along the Pacific coast. Savor fresh coastal seafood like alimango and kuracha (spanner crab), alongside traditional Bicolano delicacies such as hinagom and timitim.', 'Public Beach & Promenade', 'images/destinations/buenavista_tourism_hub.jpg', '[\"images\\/destinations\\/buenavista_tourism_hub.jpg\",\"images\\/destinations\\/buenavista_baywalk_sunset.jpg\",\"images\\/destinations\\/rizal_beach_sunset.jpg\"]', '4.85', 310, 'https://maps.google.com/?q=Buenavista+Beach+Gubat+Sorsogon', 1, 1, '2026-10-24 02:26:21', '2026-11-12 04:29:55', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (9, 1, 13, 'Lola Sayong Eco-Surfarm', 'Founded in 2014 on a historic coconut estate, this community-led eco-surf camp champions sustainable surf tourism, beginner coaching, and youth empowerment through its inspiring \"No School, No Surf\" scholarship program alongside circular organic farming.', 'Surf Haven & Eco-Farm', 'images/destinations/lola_sayong_eco_surfarm.jpg', NULL, '4.9', 420, 'https://maps.google.com/?q=Lola+Sayong+Eco+Surfarm+Gubat+Sorsogon', 1, 1, '2026-10-24 02:26:21', '2026-11-12 04:30:11', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (10, 1, 1, 'Agoho Forest Reserve', 'A towering \"coastal cathedral\" of native agoho pine trees reaching up to 20 meters tall. Set directly along the shoreline with gentle waves, picnic cottages, footbridges, and scenic hanging bridges where forest meets the sea.', 'Nature & Forest Reserve', 'images/destinations/agoho_forest_reserve.jpg', '[\"images\\/destinations\\/agoho_forest_reserve.jpg\",\"images\\/destinations\\/agoho_canopy_walk.jpg\",\"images\\/destinations\\/liyang_cave.jpg\"]', '4.8', 195, 'https://maps.google.com/?q=Agoho+Forest+Ariman+Gubat+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (11, 1, 1, 'Tulay sa Tibo', 'A picturesque mangrove and estuary footbridge pathway connecting local coastal settlements. Celebrated by photographers and nature lovers for bird watching, scenic waterscape views, and relaxing strolls.', 'Ecotourism & Boardwalk', 'images/destinations/destinations_1794444091_ea7r9pVfyy.png', NULL, '4.7', 125, 'https://maps.google.com/?q=Tulay+sa+Tibo+Gubat+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (12, 1, 1, 'Liyang Cave & Spring', 'A mystical limestone cavern featuring striking turquoise spring waters and cherished folklore (kuwentong-bayan). Featured on Kapuso Mo, Jessica Soho (KMJS), it stands as a protected natural wonder of local legend.', 'Mystic Cave & Spring', 'images/destinations/liyang_cave.jpg', NULL, '4.65', 160, 'https://maps.google.com/?q=Liyang+Cave+Nazareno+Gubat+Sorsogon', 0, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (13, 1, 15, 'Avelina\'s Farm', 'A serene countryside farm retreat along the Gubat–Prieto Diaz Road in Barangay Cogon. Experience unhurried provincial living, tilapia fishponds, day camping, and authentic farm-to-table dining surrounded by lush tropical greenery.', 'Agri-Tourism & Retreat', 'images/destinations/avelinas_farm.jpg', NULL, '4.75', 92, 'https://maps.google.com/?q=Avelinas+Farm+Cogon+Gubat+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 04:31:41', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (14, 1, 1, 'Gubat Municipal Park', 'The vibrant civic heart and central recreational square of Gubat Poblacion. Shaded by heritage trees, with monuments, picnic benches, and festive spaces for community celebrations and cultural gatherings.', 'Town Park & Landmark', 'images/destinations/gubat_municipal_park.jpg', NULL, '4.5', 140, 'https://maps.google.com/?q=Gubat+Municipal+Park+Poblacion+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (15, 1, 1, 'Gubat Boulevard', 'A scenic waterfront seawall promenade in Barangay Panganiban. The premier spot for catching panoramic Pacific horizons, cool evening breezes, seaside photography, and experiencing laid-back local life.', 'Waterfront Promenade', 'images/destinations/gubat_boulevard.jpg', NULL, '4.6', 175, 'https://maps.google.com/?q=Gubat+Boulevard+Panganiban+Sorsogon', 0, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (16, 1, 13, 'Angel Surf', 'A dedicated wave-riding haven in Purok 2, Buenavista. Famous for consistent Pacific swells, friendly surf coaching, and pristine beach views, offering an exhilarating challenge for extreme sports enthusiasts.', 'Surf Break', 'images/destinations/angel_surf.jpg', NULL, '4.7', 85, 'https://maps.google.com/?q=Angel+Surf+Buenavista+Gubat+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 04:32:00', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (17, 1, 13, 'Kendi\'s Beach Garden', 'A peaceful coastal garden sanctuary along the Gubat–Barcelona Road in Buenavista. Features landscaped tropical flora, seaside gazebos, and fresh ocean vistas suited for tranquil family get-togethers.', 'Beach Garden & Leisure', 'images/destinations/kendis_beach_garden.jpg', NULL, '4.55', 64, 'https://maps.google.com/?q=Kendis+Beach+Garden+Buenavista+Gubat+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 04:32:43', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (18, 1, 4, 'St. Anthony of Padua Parish Church', 'Established by Franciscan missionaries in 1731, this historic parish stands as the spiritual cradle of Gubat. Preserves watchtower defense history against Moro raids, 1814 Mayon eruption relocation, and one of Bicol\'s oldest rectory buildings.', 'Century-Old Church', 'images/destinations/st_anthony_parish.jpg', NULL, '4.9', 220, 'https://maps.google.com/?q=St+Anthony+of+Padua+Parish+Gubat+Sorsogon', 0, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (19, 1, 1, 'St. Augustine Parish Church', 'Rooted in the Augustinian missions of 1569 under Fray Alonso Jimenez. Dedicated in 2014 in Barangay Cogon–San Ignacio, this parish serves 15 chapels across eastern Gubat and stands as a thriving pillar of faith and community welfare.', 'Historic Parish', 'images/destinations/st_augustine_parish.jpg', NULL, '4.8', 110, 'https://maps.google.com/?q=St+Augustine+Parish+Cogon+Gubat+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (20, 1, 1, 'Villareal Grotto & Hilltop Shrine', 'A cherished hillside pilgrimage sanctuary built in 1989 with 80 to 200 steps ascending to a peaceful grotto. Re-inaugurated in 2025 with blooming Roselle gardens, it serves as an official station of the Camino de Gracia faith walk.', 'Religious Landmark', 'images/destinations/villareal_grotto.jpg', NULL, '4.85', 150, 'https://maps.google.com/?q=Villareal+Grotto+Gubat+Sorsogon', 0, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (21, 1, 1, 'Christ the King Shrine', 'A revered Christian monument in Gubat manifesting the profound religious devotion of the townspeople. A central prayer milestone included in regional spiritual trails and heritage itineraries.', 'Religious Landmark', 'images/destinations/christ_the_king.jpg', NULL, '4.7', 88, 'https://maps.google.com/?q=Christ+the+King+Gubat+Sorsogon', 1, 0, '2026-10-24 02:26:21', '2026-11-12 03:13:58', NULL);
INSERT INTO `destinations` (`id`, `municipality_id`, `barangay_id`, `name`, `description`, `category`, `image_url`, `gallery_images`, `rating`, `reviews_count`, `google_map_url`, `featured`, `is_spotlight`, `created_at`, `updated_at`, `deleted_at`) VALUES (22, 1, 1, 'Gubat Heritage Center', 'The Gubat Heritage Center is a local lifestyle museum and cultural hub in Gubat, Sorsogon. It was inaugurated on June 12, 2021, and is housed inside the historic Casa Escurel (built in 1918 by Don Juan Pura Escurel and later donated by the Escurel-Sabater family)', 'Historical Heritage', 'images/destinations/destinations_1794444601_vEEApI4rYu.jpg', '[\"images\\/destinations\\/destinations_gal_1794444601_qr90J2b5nu.png\",\"images\\/destinations\\/destinations_gal_1794446339_76ULyZl7Ga.png\"]', 5, 0, NULL, 1, 0, '2026-11-12 00:50:01', '2026-11-12 03:13:58', NULL);

-- --------------------------------------------------------
-- Table structure for `events`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `events`;
CREATE TABLE `events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `municipality_id` bigint unsigned NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `event_date` date NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `gallery_images` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `events_municipality_id_foreign` (`municipality_id`),
  CONSTRAINT `events_municipality_id_foreign` FOREIGN KEY (`municipality_id`) REFERENCES `municipalities` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `events` (3 rows)
INSERT INTO `events` (`id`, `municipality_id`, `title`, `description`, `event_date`, `location`, `image_url`, `gallery_images`, `created_at`, `updated_at`) VALUES (1, 13, 'Kasanggayahan Festival', 'The premier province-wide festival of Sorsogon celebrating its foundation. Enjoy street dancing, local exhibitions, and agricultural fairs.', '2026-10-15 00:00:00', 'Sorsogon City Center', 'images/events/events_1794461063_z491nvuxkf.jpg', '[]', '2026-10-13 14:36:27', '2026-11-12 05:24:23');
INSERT INTO `events` (`id`, `municipality_id`, `title`, `description`, `event_date`, `location`, `image_url`, `gallery_images`, `created_at`, `updated_at`) VALUES (2, 1, 'Gubat Surf Nationals', 'Witness the country\'s top surfers take on the wild Pacific swells of Rizal Beach. Includes live music, beach workshops, and local food stalls.', '2026-09-10 00:00:00', 'Rizal Beach Surfing Hub', 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?auto=format&fit=crop&w=600&q=80', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `events` (`id`, `municipality_id`, `title`, `description`, `event_date`, `location`, `image_url`, `gallery_images`, `created_at`, `updated_at`) VALUES (3, 1, 'St. Anthony Town Fiesta', 'Experience traditional Catholic religious processions, culinary heritage feasts, and vibrant local cultural dramas in the heart of Gubat.', '2026-06-13 00:00:00', 'Town Proper, Gubat', 'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?auto=format&fit=crop&w=600&q=80', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');

-- --------------------------------------------------------
-- Table structure for `announcements`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `announcements`;
CREATE TABLE `announcements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `content` text,
  `category` varchar(255) NOT NULL DEFAULT 'General',
  `image_url` varchar(255) DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `announcements` (3 rows)
INSERT INTO `announcements` (`id`, `title`, `content`, `category`, `image_url`, `published_at`, `created_at`, `updated_at`) VALUES (1, 'LGU Launches Eco-Tourism Green Guidelines', 'The Municipal Government of Gubat has introduced new green certification guidelines for beachfront operators. This policy mandates solar energy alternatives, strict plastic bans, and responsible waste management protocols.', 'Eco Guidelines', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=600&q=80', '2026-10-11 14:36:27', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `announcements` (`id`, `title`, `content`, `category`, `image_url`, `published_at`, `created_at`, `updated_at`) VALUES (2, 'Kasanggayahan Surf Festival Registration Open', 'Registration is now officially open for the local Gubat division heats. Interested contestants can file their applications online or visit the Municipal Tourism Office in Gubat Municipal Hall.', 'Tourism Event', 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?auto=format&fit=crop&w=600&q=80', '2026-10-08 14:36:27', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `announcements` (`id`, `title`, `content`, `category`, `image_url`, `published_at`, `created_at`, `updated_at`) VALUES (3, 'Rizal Beach Rehabilitation & Clean-up Drive', 'Join Gubat LGU and local surf associations this Saturday for the monthly beach clean-up and dune planting drive. Refreshments and planting kits will be provided for all volunteers.', 'Environment', 'https://images.unsplash.com/photo-1532996122724-e3c354a0b15b?auto=format&fit=crop&w=600&q=80', '2026-10-05 14:36:27', '2026-10-13 14:36:27', '2026-10-13 14:36:27');

-- --------------------------------------------------------
-- Table structure for `testimonials`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `testimonials`;
CREATE TABLE `testimonials` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `visitor_name` varchar(255) NOT NULL,
  `visitor_role` varchar(255) DEFAULT NULL,
  `content` text NOT NULL,
  `rating` int NOT NULL DEFAULT '5',
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `testimonials` (3 rows)
INSERT INTO `testimonials` (`id`, `visitor_name`, `visitor_role`, `content`, `rating`, `image_url`, `created_at`, `updated_at`) VALUES (1, 'Sarah Jenkins', 'Surfer & Blogger, Australia', 'Lola Sayong is absolutely incredible! The surfing instructors were very patient with me as a beginner. The reservation system was seamless and check-in with the QR Code was fast.', 5, 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&h=150&q=80', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `testimonials` (`id`, `visitor_name`, `visitor_role`, `content`, `rating`, `image_url`, `created_at`, `updated_at`) VALUES (2, 'Mark Cruz', 'Family Traveler, Manila', 'Booking our family cottage at Gubat Bay Beach Resort was the highlight of our summer. Safe environment, beautiful swimming pool, and LGU-approved operations made us feel secure.', 5, 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&h=150&q=80', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `testimonials` (`id`, `visitor_name`, `visitor_role`, `content`, `rating`, `image_url`, `created_at`, `updated_at`) VALUES (3, 'Elena Rostova', 'Solo Backpacker, Poland', 'The local heritage houses and Bulacao weaving center are hidden gems! Getting to see real-life crafts in Gubat while staying in an eco-lodge was a magical cultural experience.', 5, 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=150&h=150&q=80', '2026-10-13 14:36:27', '2026-10-13 14:36:27');

-- --------------------------------------------------------
-- Table structure for `weather_tips`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `weather_tips`;
CREATE TABLE `weather_tips` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `icon_class` varchar(255) NOT NULL DEFAULT 'bi-sun',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `weather_tips` (3 rows)
INSERT INTO `weather_tips` (`id`, `title`, `content`, `icon_class`, `created_at`, `updated_at`) VALUES (1, 'Sun & Surf Advisory', 'Gubat is an active surfing hub facing the open Pacific. The prime surfing season spans from October to March, but moderate swells are available year-round. Check local tide calendars before entering deep breaks.', 'bi-tsunami', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `weather_tips` (`id`, `title`, `content`, `icon_class`, `created_at`, `updated_at`) VALUES (2, 'Local Weather Planning', 'Sorsogon exhibits a tropical climate with rainfall distributed throughout the year. Typhoons occasionally pass between September and December. Always verify warning advisories with Gubat LGU DRRMO alerts.', 'bi-cloud-sun', '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `weather_tips` (`id`, `title`, `content`, `icon_class`, `created_at`, `updated_at`) VALUES (3, 'Getting Around Gubat', 'Standard tricycle fares operate on fixed regulatory bounds inside the town center. If you are traveling to beachfront areas like Rizal or Pinontingan, agree on a price beforehand or hire verified tourist tricycles.', 'bi-bicycle', '2026-10-13 14:36:27', '2026-10-13 14:36:27');

-- --------------------------------------------------------
-- Table structure for `crafts`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `crafts`;
CREATE TABLE `crafts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `category_slug` varchar(255) NOT NULL DEFAULT 'abaca',
  `category_name` varchar(255) NOT NULL DEFAULT 'Abaca Weaving',
  `description` text NOT NULL,
  `highlight` varchar(255) DEFAULT NULL,
  `products` json DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `gallery_images` json DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `barangay` varchar(255) DEFAULT NULL,
  `google_map_url` varchar(255) DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `badge_color` varchar(255) NOT NULL DEFAULT '#8D6E63',
  `is_featured` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `crafts` (4 rows)
INSERT INTO `crafts` (`id`, `name`, `category_slug`, `category_name`, `description`, `highlight`, `products`, `image_url`, `gallery_images`, `address`, `barangay`, `google_map_url`, `contact`, `badge_color`, `is_featured`, `created_at`, `updated_at`) VALUES (1, 'Bulacao Abaca Weaving Association', 'abaca', 'Abaca Weaving', 'A proud community cooperative of master women weavers turning resilient Manila hemp fibers into world-renowned decorative placemats, native slippers, eco-bags, and intricate sinamay tapestries.', '100% Sustainable & Handcrafted', '[\"Abaca Beach Bags\",\"Handwoven Table Runners\",\"Native Slippers\",\"Sinamay Fabrics\"]', 'https://images.unsplash.com/photo-1513519245088-0e12902e5a38?auto=format&fit=crop&w=600&q=80', '[\"https:\\/\\/images.unsplash.com\\/photo-1513519245088-0e12902e5a38?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1606744837616-56c9a5c6a6eb?auto=format&fit=crop&w=800&q=80\"]', 'Brgy. Bulacao, Gubat, Sorsogon', 'Bulacao', 'https://maps.google.com/?q=Gubat+Sorsogon+Abaca+Weavers', '+63 917 555 4231', '#8D6E63', 0, '2026-10-24 01:15:43', '2026-11-12 02:41:08');
INSERT INTO `crafts` (`id`, `name`, `category_slug`, `category_name`, `description`, `highlight`, `products`, `image_url`, `gallery_images`, `address`, `barangay`, `google_map_url`, `contact`, `badge_color`, `is_featured`, `created_at`, `updated_at`) VALUES (2, 'Bentuco Traditional Clay Crafts & Pottery', 'pottery', 'Clay Pottery', 'Generations-old terracotta pottery artisans utilizing traditional manual pottery wheels and local clay pits. Famous for durable clay cooking pots (palayok), gardening planters, and custom landscape brick art.', 'Ancient Bicol Kneading Heritage', '[\"Palayok (Clay Cooking Pots)\",\"Ornate Garden Planters\",\"Terracotta Charcoal Stoves\",\"Decorative Brick Accents\"]', 'images/crafts/crafts_1793891335_X7sW5x1THR.jpg', '[\"https:\\/\\/images.unsplash.com\\/photo-1578749556568-bc2c40e68b61?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1531747056595-07f6cbbe10ad?auto=format&fit=crop&w=800&q=80\"]', 'Brgy. Bentuco, Gubat, Sorsogon', 'Bentuco', 'https://maps.google.com/?q=Bentuco+Gubat+Sorsogon', '+63 928 444 8912', '#d97706', 1, '2026-10-24 01:15:43', '2026-11-05 15:08:55');
INSERT INTO `crafts` (`id`, `name`, `category_slug`, `category_name`, `description`, `highlight`, `products`, `image_url`, `gallery_images`, `address`, `barangay`, `google_map_url`, `contact`, `badge_color`, `is_featured`, `created_at`, `updated_at`) VALUES (3, 'Gubat Pili & Coconut Confectionery Artisans', 'culinary', 'Native Delicacies', 'Homegrown cooperative specializing in hand-roasted Sorsogon pili nuts, crispy honey-glazed pili, melt-in-your-mouth mazapan, sweet molido, and pure organic coconut blossom sugar syrup.', 'Authentic Local Farm Flavors', '[\"Crispy Glazed Pili\",\"Mazapan de Pili\",\"Molido\",\"Coco-Sugar Treats\"]', 'https://images.unsplash.com/photo-1599599810769-bcde5a160d32?auto=format&fit=crop&w=600&q=80', '[\"https:\\/\\/images.unsplash.com\\/photo-1599599810769-bcde5a160d32?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1587132137056-bfbf0166836e?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=80\"]', 'Poblacion, Gubat, Sorsogon', 'Poblacion', 'https://maps.google.com/?q=Poblacion+Gubat+Sorsogon', '+63 919 333 1289', '#198754', 1, '2026-10-24 01:15:43', '2026-10-30 13:34:13');
INSERT INTO `crafts` (`id`, `name`, `category_slug`, `category_name`, `description`, `highlight`, `products`, `image_url`, `gallery_images`, `address`, `barangay`, `google_map_url`, `contact`, `badge_color`, `is_featured`, `created_at`, `updated_at`) VALUES (4, 'Rizal Coastal Driftwood & Bamboo Crafts', 'souvenirs', 'Eco-Wood & Souvenirs', 'Local coastal artisans and surf sculptors who repurpose reclaimed driftwood and local bamboo into hand-carved miniature surfboards, coastal wall hangings, wind chimes, and natural souvenirs.', 'Ocean Recycled Artistry', '[\"Driftwood Surf Sculptures\",\"Bamboo Wind Chimes\",\"Shell Keychains\",\"Coastal Keepsakes\"]', 'images/crafts/craft_1793363252_ybYdopUBMG.jpg', '[\"https:\\/\\/images.unsplash.com\\/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1538688525198-9b88f6f53126?auto=format&fit=crop&w=800&q=80\",\"https:\\/\\/images.unsplash.com\\/photo-1582562124811-c09040d0a901?auto=format&fit=crop&w=800&q=80\"]', 'Rizal Beach Surfing Strip, Gubat, Sorsogon', 'Rizal', 'https://maps.google.com/?q=Rizal+Beach+Gubat+Sorsogon', '+63 945 777 6210', '#0284c7', 0, '2026-10-24 01:15:43', '2026-11-12 02:41:43');

-- --------------------------------------------------------
-- Table structure for `users`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(25) DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'tourist',
  `resort_id` bigint unsigned DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_resort_id_foreign` (`resort_id`),
  CONSTRAINT `users_resort_id_foreign` FOREIGN KEY (`resort_id`) REFERENCES `resorts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `users` (4 rows)
INSERT INTO `users` (`id`, `name`, `email`, `phone_number`, `role`, `resort_id`, `is_active`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES (1, 'LGU Admin', 'admin@gubat.gov.ph', NULL, 'super_admin', NULL, 1, NULL, '$2y$12$PPImTa4/hKU0N53w8bZLYOdhQEN.oLcAwIjk3A5ehDLhRLCEX.jGu', NULL, '2026-10-13 14:36:26', '2026-10-13 14:36:26');
INSERT INTO `users` (`id`, `name`, `email`, `phone_number`, `role`, `resort_id`, `is_active`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES (2, 'Test User', 'test@example.com', NULL, 'tourist', NULL, 1, NULL, '$2y$12$vCjtLTGr35y.OAthrOA7O.Yt4xuJyEJ5wsEebiHIuVrYXPpg2z3OS', NULL, '2026-10-13 14:36:27', '2026-10-13 14:36:27');
INSERT INTO `users` (`id`, `name`, `email`, `phone_number`, `role`, `resort_id`, `is_active`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES (3, 'Fakeadmin', 'fake@gmail.com', NULL, 'resort_admin', 4, 1, NULL, '$2y$12$05O8OSmFVG5dwP86kA0DdescuczzTFIVTjbqgn3qJ08PuKKkMjJXu', NULL, '2026-10-24 02:01:31', '2026-10-24 02:01:31');
INSERT INTO `users` (`id`, `name`, `email`, `phone_number`, `role`, `resort_id`, `is_active`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES (4, 'TestResort', 'New@gmail.com', NULL, 'resort_admin', 13, 1, NULL, '$2y$12$.uel0klUhQ2Nt393n170Be7cLk1FEIFx31o//lrkEYNs7zqE0ocei', NULL, '2026-10-24 06:17:26', '2026-10-30 15:41:47');

-- --------------------------------------------------------
-- Table structure for `password_reset_tokens`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for `sessions`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `payload` longtext NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for `cache`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for `cache_locks`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for `jobs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for `job_batches`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for `failed_jobs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for `migrations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `migrations` (16 rows)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (1, '0001_01_01_000000_create_users_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (2, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (3, '0001_01_01_000002_create_jobs_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (4, '2026_07_07_120000_create_tourism_tables', 2);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (5, '2026_10_01_130000_add_role_and_resort_id_to_users_table', 2);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (6, '2026_10_02_115529_add_guest_info_to_bookings_table', 2);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (7, '2026_10_02_143500_add_status_to_accommodations_table', 2);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (8, '2026_10_24_011330_create_crafts_table', 3);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (9, '2026_10_30_104000_add_phone_number_to_users_table', 4);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (10, '2026_10_30_130000_add_gallery_images_to_destinations_table', 5);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (11, '2026_10_30_133000_add_gallery_images_to_crafts_table', 6);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (12, '2026_10_30_140000_add_gallery_images_to_resorts_and_accommodations_tables', 7);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (13, '2026_11_01_073033_add_gallery_images_to_events_table', 8);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (14, '2026_11_02_130000_add_is_spotlight_to_destinations_table', 9);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (15, '2026_11_06_071000_add_soft_deletes_to_destinations_and_resorts_tables', 10);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (17, '2026_11_12_120000_add_barangay_id_to_destinations_table', 11);

SET FOREIGN_KEY_CHECKS = 1;
