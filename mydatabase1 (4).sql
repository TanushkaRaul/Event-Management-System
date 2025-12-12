-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 29, 2025 at 03:13 PM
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
-- Database: `mydatabase1`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`) VALUES
(1, 'Tanushka Raul', 'tanu9270');

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `event_name` varchar(150) NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `venue` varchar(200) NOT NULL,
  `event_date` date NOT NULL,
  `booking_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `amount` varchar(12000) NOT NULL,
  `payment_status` enum('Pending','Paid') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`id`, `username`, `email`, `phone`, `event_name`, `event_type`, `venue`, `event_date`, `booking_date`, `amount`, `payment_status`) VALUES
(25, 'Om Pardeshi', 'pardeshiom77@gmail.com', '7757913562', 'Rajputi Wdding', 'wedding', 'Chitodghad', '2025-12-20', '2025-10-09 18:35:50', '9160000', 'Pending'),
(26, 'Rupali Gavande', 'rupaligavande33@gmail.com', '9809789878', 'Beach Wedding', 'wedding', 'Goa', '2025-01-09', '2025-10-10 07:04:00', '653000', 'Pending'),
(27, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Royal Palace wedding', 'wedding', 'Jaipur', '2026-01-22', '2025-10-10 10:27:33', '850000', 'Pending'),
(28, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Rajputi Wdding', 'wedding', 'Chitodghad', '2025-10-29', '2025-10-12 09:43:51', '9160000', 'Pending'),
(29, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Beach Wedding', 'wedding', 'Goa', '2026-01-21', '2025-10-12 09:53:49', '653000', 'Pending'),
(30, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Beach Wedding', 'wedding', 'Goa', '2026-01-21', '2025-10-12 10:01:22', '653000', 'Pending'),
(31, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Beach Wedding', 'wedding', 'Goa', '2026-01-21', '2025-10-12 10:06:51', '653000', 'Paid'),
(32, 'Nikita bedse', 'nikitabedse14@gmail.com', '7387937569', 'Interfaith Wedding', 'wedding', 'Delhi', '2025-10-25', '2025-10-12 11:38:38', '562070', 'Paid'),
(33, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Beach Wedding', 'wedding', 'Goa', '2025-10-30', '2025-10-13 05:11:13', '653000', 'Paid'),
(34, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Beach Wedding', 'wedding', 'Goa', '2025-10-29', '2025-10-13 05:16:50', '653000', 'Paid'),
(35, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Luxury Hotel Wedding', 'wedding', 'Dubai', '2026-01-21', '2025-10-13 06:56:48', '900000', 'Pending'),
(36, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Luxury Hotel Wedding', 'wedding', 'Dubai', '2025-10-22', '2025-10-13 06:58:10', '900000', 'Paid'),
(37, 'Nikita bedse', 'nikitabedse14@gmail.com', '7387937569', 'Hindu Wedding', 'wedding', 'Pune', '2025-12-17', '2025-10-13 10:00:15', '1500000', 'Paid'),
(38, 'Ketan Raul', 'ketanraul09@gmail.com', '9645358677', 'Rajputi Wdding', 'wedding', 'Chitodghad', '2025-10-30', '2025-10-16 16:58:05', '9160000', 'Paid'),
(39, 'Nikita bedse', 'nikitabedse14@gmail.com', '7387937569', 'Rajputi Wdding', 'wedding', '', '2025-10-31', '2025-10-17 16:09:29', '9160000', 'Pending'),
(40, 'Nikita bedse', 'nikitabedse14@gmail.com', '7387937569', 'Rajputi Wdding', 'wedding', '', '2025-10-24', '2025-10-17 16:24:38', '9160000', 'Paid'),
(41, 'Nikita bedse', 'nikitabedse14@gmail.com', '7387937569', 'Rajputi Wdding', 'wedding', 'Nashik', '2025-10-30', '2025-10-17 16:59:03', '9160000', 'Pending'),
(42, 'Nikita bedse', 'nikitabedse14@gmail.com', '7387937569', 'Beach Wedding', 'wedding', 'Mumbai', '2025-11-26', '2025-10-17 17:16:15', '653000', 'Pending'),
(43, 'Manasvi Patil', 'manasvipatil12@gmail.com', '9766414961', 'Hindu Wedding', 'wedding', 'Nashik', '2025-10-29', '2025-10-18 09:50:11', '1500000', 'Paid'),
(44, 'Nishtha Deshmukh', 'nishthadeshmukh45@gmail.com', '9645213678', 'Acoustic Concert', 'concert', 'Jaipur', '2025-12-11', '2025-10-19 11:59:07', '750000', 'Pending'),
(45, 'Tejshwini Tomar', 'tejshwinitomar45@gmail.com', '9645867123', 'Royal Palace wedding', 'wedding', 'Udaipur', '2025-10-30', '2025-10-28 15:51:58', '850000', 'Paid'),
(46, 'Tejshwini Tomar', 'tejshwinitomar45@gmail.com', '9645867123', 'Royal Palace wedding', 'wedding', 'HongKonk', '2025-10-30', '2025-10-28 15:55:17', '850000', 'Paid'),
(47, 'Manasvi Patil', 'manasvipatil12@gmail.com', '9766414961', 'Beach Wedding', 'wedding', 'Gokarna,Karnataka', '2025-12-30', '2025-10-29 05:57:33', '653000', 'Pending'),
(48, 'Manasvi Patil', 'manasvipatil12@gmail.com', '9766414961', 'Intimate Wedding', 'wedding', 'Surat', '2026-02-16', '2025-10-29 06:11:21', '80000', 'Paid'),
(49, 'Vidula Yeole', 'vidulayeole66@gmail.com', '8767025266', 'Corporate Gala Dinner', 'corporate', 'Nashik', '2025-11-21', '2025-10-29 07:14:35', '65000', 'Paid'),
(50, 'Damini Dhangar', 'dhangardamini699@gmail.com', '7887527589', 'Kids Birthday Party', 'birthday', 'Amravti', '2025-11-15', '2025-10-29 07:28:31', '50000', 'Paid'),
(51, 'Sarthak Deshmukh', 'sarthakdeshmukh66@gmail.com', '7685749612', 'Folk Music Concert', 'concert', 'Buldhana', '2025-11-19', '2025-10-29 07:57:56', '350000', 'Paid');

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `venue` varchar(155) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `id` int(100) NOT NULL,
  `status` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`name`, `image`, `description`, `event_type`, `venue`, `amount`, `id`, `status`) VALUES
('Royal Palace wedding', 'uploads/1760028960_1759428202_palace.jpg', '👑 Say ‘I Do’ in the grandeur of a royal palace, where timeless elegance meets regal charm. ✨ Walk down majestic halls, celebrate in opulent courtyards, and dine like royalty 🍷🍽️. With breathtaking architecture 🏰, exquisite décor 🌹, and royal hospitality 🤵👰, your palace wedding will be nothing less than a fairytale come true 💖.', 'wedding', 'Jaipur', 850000.00, 1, 1),
('Beach Wedding', 'uploads/1760029018_1760002846_beach.jpg', '‘I do’ with your toes in the sand 👣, under a golden sunset 🌅. Celebrate your love at a breathtaking beach wedding 💍 with gentle waves 🌊, soft sea breeze 🌴, and a romantic ambiance ❤️. From intimate ceremonies to festive receptions 🎶, every moment is crafted to create memories that last a lifetime', 'wedding', 'Goa', 653000.00, 2, 1),
('Luxury Hotel Wedding', 'uploads/1760029649_1759485481_luxury.jpg', '💒 Celebrate your dream wedding at a luxury hotel 🏨 with elegant ballrooms ✨, stunning décor 🌸, world-class hospitality 🍷, and personalized services 💎 that create unforgettable memories 💖', 'wedding', 'Dubai', 900000.00, 3, 1),
('Christian Wedding', 'uploads/1760031803_Christian.jpg', 'A Christian wedding is a sacred ceremony rooted in Christian faith and traditions. It usually takes place in a church, officiated by a priest or pastor, and symbolizes the holy union of two individuals in the presence of God, family, and friends.', 'wedding', 'Nashik', 50000.00, 4, 1),
('Interfaith Wedding', 'uploads/1760032184_interfaith.jpg', '💞 An Interfaith Wedding is a beautiful union 💍 between two individuals belonging to different religions 🕊️ or cultures 🌍.', 'wedding', 'Delhi', 562070.00, 5, 1),
('Muslim Wedding', 'uploads/1760032445_Muslim.jpg', '🌙 A Muslim (Nikah) Wedding is a sacred and graceful ceremony 💫 that marks the union of two individuals 💍 in accordance with Islamic traditions 🕌.\r\nThe event centers around the Nikah, a formal marriage contract 📜, conducted by a Qazi (religious cleric) 👳‍♂️ in the presence of witnesses 👥.\r\nThe bride and groom 🤵👰 both express their mutual consent ❤️, which is the essence of the marriage..', 'wedding', 'Mumbai', 695000.00, 6, 1),
('Intimate Wedding', 'uploads/1760032859_Intimate.jpg', 'An Intimate Wedding is a small-scale celebration 🎉 focused on close family 👨‍👩‍👧‍👦 and friends 🥂, usually with 20 to 50 guests ✨. It emphasizes personal connection ❤️, meaningful moments 🌸, and a cozy atmosphere 🕯️.', 'wedding', 'Nashik', 80000.00, 7, 1),
('Shik wedding', 'uploads/1760033254_Sikh.jpg', 'Sikh Wedding (Anand Karaj) is a sacred ceremony held in a Gurudwara 🛕 where the couple circles around the Guru Granth Sahib 📖 as hymns 🎶 are sung. It emphasizes spiritual union, devotion, and community blessings 🙏. The celebration often includes colorful attire 👰🤵 and a joyful feast (Langar) 🍛 shared with family and friends.', 'wedding', 'ChandiGadh', 90000.00, 8, 1),
('Hindu Wedding', 'uploads/1760033609_hindu.jpg', 'Sacred rituals 🔥 like ‘pheras’ around the holy fire 🔥, rich in colors 🌸, traditions 🕉️, and symbolism 🌟.', 'wedding', 'Pune', 1500000.00, 9, 1),
('Rajputi Wedding', 'uploads/1760033669_rajputi.jpg', 'A royal and vibrant wedding of the Rajput community 👰🤵, featuring lavish decorations 🏰, traditional attire 👗👑, grand rituals 🔔🔥, folk dances 💃🕺, and sumptuous feasts 🍛🥂. A celebration of heritage, culture, and regal splendor ✨🎉.', 'wedding', '', 9160000.00, 10, 1),
('Annual Company Meet', 'uploads/1760785920_annualMeet.jpg', 'A yearly event where employees and management come together to celebrate achievements, discuss goals, and plan future strategies — blending professionalism with a festive spirit. 🎉💼🌟', 'corporate', 'Mumbai', 60000.00, 20, 1),
('Product Launch', 'uploads/1760789178_product_launch.jpg', '🚀 An event organized to introduce a new product or service to clients, investors, and the media — focusing on brand image and innovation. 🌟', 'corporate', 'Pune ', 50000.00, 22, 1),
('Business Conference', 'uploads/1760789914_business-conferences.jpg', 'A formal event where industry experts, company leaders, and professionals come together to discuss market trends, challenges, and opportunities.', 'corporate', 'Indore', 80000.00, 23, 1),
('Team Building Retreat', 'uploads/1760860722_TeamBuildingRetreat.jpg', 'An engaging 🌿 outdoor or 🏖️ resort-based event designed to improve 💬 communication, 🤝 collaboration, and 💪 trust among team members.', 'corporate', 'Nagpur', 95000.00, 24, 1),
('Corporate Gala Dinner', 'uploads/1760861047_Dinner.jpg', '✨🍽️ A luxury evening event that combines fine dining with entertainment — ideal for networking and celebrating company milestones. 🎶🥂💼', 'corporate', 'Mumbai', 65000.00, 25, 1),
('Awards & Recognition Night', 'uploads/1760866846_Awards.jpg', '🌟 A special evening to honor outstanding employees 🏆 and recognize their hard work 💼, achievements 🎯, and dedication to the organization 💖.', 'corporate', 'Goa', 150000.00, 26, 1),
('Training & Development Workshop', 'uploads/1760867095_Training.jpg', '✨ Interactive sessions focused on 💡 employee skill development, 🧭 leadership enhancement, and performance improvement.', 'corporate', 'Pune', 960000.00, 27, 1),
('Press Conference', 'uploads/1760867286_Conference.jpg', '🎤 A professional setup where 🏢 company representatives address 📰 media, share 🆕 updates, or make 📢 official announcements about major 💼 projects or 🤝 partnerships.', 'corporate', 'Mumbai', 65000.00, 28, 1),
('Client Appreciation Party', 'uploads/1760867666_ClientAppreciation.jpg', 'An exclusive event arranged to 🤝 thank valuable clients for their continued 💖 trust and partnership, strengthening 🔗 long-term relationships.', 'corporate', 'Delhi', 890000.00, 29, 1),
('Kids Birthday Party', 'uploads/1760868064_Kids Birthday.jpg', '🎉 Fun-filled celebration with 🎈 colorful decorations, 🧸 cartoon themes, 🎯 games, 🎊 balloons, and 🍰 sweet treats — perfect for making your little one’s day extra special! 💖', 'birthday', 'Pune', 50000.00, 30, 1),
('Teen Birthday Bash', 'uploads/1760868260_Teen Birthday Bash.jpg', '🎉 Trendy party setup with 🎵 music, 💃 dance, 🤳 selfies, and ✨ a vibrant atmosphere designed for teenagers to celebrate in style', 'birthday', 'Mumbai', 6000.00, 31, 1),
('Royal Palace Birthday', 'uploads/1760872119_royalBirthday.jpg', 'A grand and luxurious birthday setup inside a 👑 royal-themed venue, featuring 💎 chandeliers, 🌸 floral décor, and 🍽️ premium catering.', 'birthday', 'Jalgoan', 97560.00, 32, 1),
('Outdoor Garden Birthday', 'uploads/1760872264_Outdoor.jpg', 'A nature-inspired party 🌿 surrounded by greenery 🍃, ✨ fairy lights, and 🍽️ open-air dining — perfect for 🌆 evening celebrations.', 'birthday', 'Nashik', 75000.00, 33, 1),
('Beach Birthday Party', 'uploads/1760872563_Beach Birthday Party.jpg', 'Enjoy your special day by the waves 🌊 — 🍰 beachside cake cutting, 🔥 bonfire, and 🎶 live music for an unforgettable experience.', 'birthday', 'Mumbai', 85200.00, 34, 1),
('Midnight Surprise Celebration', 'uploads/1760872724_Midnight Surprise Celebration.jpg', 'A quick 🌙 midnight setup with 🎂 cake, 🕯️ candles, and ✨ lights to surprise the 🎉 birthday person right when the clock strikes 12', 'birthday', 'Nashik', 65000.00, 35, 1),
('Rock Concert', 'uploads/1760873152_Rock Concert.jpg', 'A high-energy performance featuring 🎸 rock bands with ⚡ electric guitars, 🥁 drums, and 🎤 dynamic vocals. Perfect for fans who love 🔊 loud, passionate music and a 🎉 lively crowd.', 'concert', 'Mumbai ', 980000.00, 36, 1),
('Pop Concert', 'uploads/1760873425_Pop Concert.jpg', 'Enjoy 🎵 chart-topping hits and 💃 dance-worthy tracks performed by ⭐ popular artists. 🎉 Fun, vibrant, and full of entertainment for all ages.', 'concert', 'Pune', 90000.00, 37, 1),
('Classical Music Concert', 'uploads/1760873576_Classical Music Concert.jpg', 'A refined evening showcasing 🎻 orchestras, 🎶 symphonies, or 🎹 solo instrumentalists. Ideal for listeners who enjoy soothing and 🎼 traditional music.', 'concert', 'Pune', 96000.00, 38, 1),
('Folk Music Concert', 'uploads/1760873793_Folk.jpg', 'Experience 🎶 cultural and regional music with 🥁 traditional instruments and 🎤 singing. Celebrates 🏛️ heritage and 🌍 local musical styles.', 'concert', 'Nashik', 350000.00, 39, 1),
('Acoustic Concert', 'uploads/1760874155_Acoustic  Concert.jpg', 'Experience 🎶 cultural and regional music with 🥁 traditional instruments and 🎤 singing. Celebrates 🏛️ heritage and 🌍 local musical styles.', 'concert', 'Jaipur', 750000.00, 40, 1);

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(100) NOT NULL,
  `title` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `location` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `event_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_locations`
--

CREATE TABLE `event_locations` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `city_name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_locations`
--

INSERT INTO `event_locations` (`id`, `event_id`, `city_name`, `created_at`) VALUES
(5, 1, 'Mumbai', '2025-10-28 09:53:12'),
(6, 1, 'Nashik', '2025-10-28 09:53:25'),
(7, 1, 'Jalgoan', '2025-10-28 09:54:40'),
(8, 1, 'Udaipur', '2025-10-28 09:57:39'),
(9, 1, 'Jodhpur', '2025-10-28 09:57:57'),
(10, 1, 'Rajasthan', '2025-10-28 09:58:14'),
(11, 2, 'Mahabalipuram,Tamil Nadu', '2025-10-28 10:01:23'),
(12, 1, 'Alibaug,Maharashtra', '2025-10-28 10:01:43'),
(13, 2, 'Kerala', '2025-10-28 10:02:01'),
(14, 2, 'Gokarna,Karnataka', '2025-10-28 10:02:33'),
(15, 3, 'Udaipur', '2025-10-28 10:03:45'),
(16, 3, 'Jaipur', '2025-10-28 10:04:11'),
(17, 1, 'Shimala', '2025-10-28 10:04:31'),
(18, 3, 'Nashik', '2025-10-28 10:05:03'),
(19, 3, 'Pune', '2025-10-28 10:05:33'),
(20, 3, 'Mumbai', '2025-10-28 10:05:46'),
(21, 3, 'Nagpur', '2025-10-28 10:06:02'),
(22, 3, 'Amravati', '2025-10-28 10:06:16'),
(23, 3, 'Akola', '2025-10-28 10:06:29'),
(24, 3, 'Jalgoan', '2025-10-28 10:06:42'),
(25, 3, 'Jalgoan', '2025-10-28 10:13:34'),
(26, 4, 'Mumbai', '2025-10-28 10:14:56'),
(27, 4, 'Nashik', '2025-10-28 10:14:56'),
(28, 4, 'Jalgoan', '2025-10-28 10:14:56'),
(29, 4, 'Pune', '2025-10-28 10:14:56'),
(30, 4, 'Buldhana', '2025-10-28 10:14:56'),
(31, 4, 'Amravti', '2025-10-28 10:14:56'),
(32, 4, 'Muktainagar', '2025-10-28 10:14:56'),
(33, 4, 'Bhoiser', '2025-10-28 10:14:56'),
(34, 4, 'Thane', '2025-10-28 10:14:56'),
(35, 4, 'Badlapur', '2025-10-28 10:14:56'),
(36, 5, 'Pune', '2025-10-28 10:19:47'),
(37, 5, 'Nashik', '2025-10-28 10:19:47'),
(38, 5, 'Mumbai', '2025-10-28 10:19:47'),
(39, 5, 'Ahamdabad', '2025-10-28 10:19:47'),
(40, 5, 'Surat', '2025-10-28 10:19:47'),
(41, 5, 'Nagpur', '2025-10-28 10:19:47'),
(42, 5, 'Amravti', '2025-10-28 10:19:47'),
(43, 6, 'Mumbai', '2025-10-28 10:21:17'),
(44, 6, 'Malegoan', '2025-10-28 10:21:17'),
(45, 6, 'Chh SambhajiNagar', '2025-10-28 10:21:17'),
(46, 6, 'Pune', '2025-10-28 10:21:17'),
(47, 6, 'Amravti', '2025-10-28 10:21:17'),
(48, 6, 'Nashik', '2025-10-28 10:21:17'),
(49, 6, 'Jalgoan', '2025-10-28 10:21:17'),
(50, 6, 'Dhule', '2025-10-28 10:21:17'),
(51, 6, 'Nandurbar', '2025-10-28 10:21:17'),
(52, 6, 'Surat', '2025-10-28 10:21:17'),
(53, 6, 'Delhi', '2025-10-28 10:21:17'),
(54, 7, 'Mumbai', '2025-10-28 10:25:04'),
(55, 7, 'Lonavala', '2025-10-28 10:25:04'),
(56, 7, 'Pune', '2025-10-28 10:25:04'),
(57, 7, 'Nashik', '2025-10-28 10:25:04'),
(58, 7, 'Surat', '2025-10-28 10:25:04'),
(59, 7, 'Ahamdabad', '2025-10-28 10:25:04'),
(60, 7, 'Nagpur', '2025-10-28 10:25:04'),
(61, 7, 'Amravti', '2025-10-28 10:25:04'),
(62, 7, 'Buldhana', '2025-10-28 10:25:04'),
(63, 7, 'Khamgoan', '2025-10-28 10:25:04'),
(64, 7, 'Jalgoan', '2025-10-28 10:25:04'),
(65, 8, 'Nashik', '2025-10-28 10:26:46'),
(67, 8, 'Mumbai', '2025-10-28 10:26:46'),
(68, 8, 'Jammu Kashmir', '2025-10-28 10:26:46'),
(69, 8, 'Pune', '2025-10-28 10:26:46'),
(70, 8, 'Amritsar', '2025-10-28 10:29:30'),
(71, 8, 'Delhi', '2025-10-28 10:29:30'),
(77, 9, 'Mumbai', '2025-10-29 06:47:18'),
(78, 9, 'Nashik', '2025-10-29 06:47:18'),
(79, 9, 'Jalgoan', '2025-10-29 06:47:18'),
(80, 9, 'Pune', '2025-10-29 06:47:18'),
(81, 9, 'Buldhana', '2025-10-29 06:47:18'),
(82, 9, 'Amravti', '2025-10-29 06:47:18'),
(83, 9, 'Muktainagar', '2025-10-29 06:47:18'),
(84, 9, 'Bhoiser', '2025-10-29 06:47:18'),
(85, 9, 'Thane', '2025-10-29 06:47:18'),
(86, 9, 'Badlapur', '2025-10-29 06:47:18'),
(87, 10, 'Jaipur', '2025-10-29 06:49:07'),
(88, 10, 'Mumbai', '2025-10-29 06:49:07'),
(89, 10, 'Jalgoan', '2025-10-29 06:49:07'),
(90, 10, 'Jalsalmer', '2025-10-29 06:49:07'),
(91, 10, 'Ratlam', '2025-10-29 06:49:07'),
(92, 10, 'Jalgon', '2025-10-29 06:49:07'),
(93, 10, 'Nandurbar', '2025-10-29 06:49:07'),
(94, 10, 'Dhule', '2025-10-29 06:49:07'),
(95, 10, 'Nagpur', '2025-10-29 06:49:07'),
(96, 10, 'Amravati', '2025-10-29 06:49:07'),
(97, 20, 'Mumbai', '2025-10-29 06:51:09'),
(98, 20, 'Nashik', '2025-10-29 06:51:09'),
(99, 20, 'Jalgoan', '2025-10-29 06:51:09'),
(100, 20, 'Pune', '2025-10-29 06:51:09'),
(101, 20, 'Delhi', '2025-10-29 06:51:09'),
(102, 20, 'Amravti', '2025-10-29 06:51:09'),
(103, 20, 'Muktainagar', '2025-10-29 06:51:09'),
(104, 20, 'Bhoiser', '2025-10-29 06:51:09'),
(105, 20, 'Thane', '2025-10-29 06:51:09'),
(106, 20, 'Badlapur', '2025-10-29 06:51:09'),
(107, 22, 'Mumbai', '2025-10-29 06:51:29'),
(108, 22, 'Nashik', '2025-10-29 06:51:29'),
(109, 22, 'Jalgoan', '2025-10-29 06:51:29'),
(110, 22, 'Pune', '2025-10-29 06:51:29'),
(111, 22, 'Buldhana', '2025-10-29 06:51:29'),
(112, 22, 'Amravti', '2025-10-29 06:51:29'),
(113, 22, 'Muktainagar', '2025-10-29 06:51:29'),
(114, 22, 'Bhoiser', '2025-10-29 06:51:29'),
(115, 22, 'Thane', '2025-10-29 06:51:29'),
(116, 22, 'Badlapur', '2025-10-29 06:51:29'),
(117, 23, 'Nagpur', '2025-10-29 06:52:55'),
(118, 23, 'Indore', '2025-10-29 06:52:55'),
(119, 23, 'Goa', '2025-10-29 06:52:55'),
(120, 23, 'Mumbai', '2025-10-29 06:52:55'),
(121, 23, 'Pune', '2025-10-29 06:52:55'),
(122, 24, 'Mumbai', '2025-10-29 06:53:40'),
(123, 24, 'Dehli', '2025-10-29 06:53:40'),
(124, 24, 'Channai', '2025-10-29 06:53:40'),
(125, 24, 'Hybrabad', '2025-10-29 06:53:40'),
(126, 25, 'Nashik', '2025-10-29 06:54:19'),
(127, 25, 'Mumbai', '2025-10-29 06:54:19'),
(128, 25, 'Amravti', '2025-10-29 06:54:19'),
(129, 25, 'Nagpur', '2025-10-29 06:54:19'),
(130, 25, 'Indor', '2025-10-29 06:54:19'),
(131, 26, 'Nashik', '2025-10-29 06:55:05'),
(132, 26, 'Mumbai', '2025-10-29 06:55:05'),
(133, 26, 'Nagpre', '2025-10-29 06:55:05'),
(134, 26, 'Kohlapur', '2025-10-29 06:55:05'),
(135, 27, 'Mumbai', '2025-10-29 06:56:20'),
(136, 27, 'Nashik', '2025-10-29 06:56:20'),
(137, 27, 'Jalgoan', '2025-10-29 06:56:20'),
(138, 27, 'Pune', '2025-10-29 06:56:20'),
(139, 27, 'Buldhana', '2025-10-29 06:56:20'),
(140, 27, 'Amravti', '2025-10-29 06:56:20'),
(141, 27, 'Muktainagar', '2025-10-29 06:56:20'),
(142, 27, 'Bhoiser', '2025-10-29 06:56:20'),
(143, 27, 'Thane', '2025-10-29 06:56:20'),
(144, 27, 'Badlapur', '2025-10-29 06:56:20'),
(145, 28, 'Dehli', '2025-10-29 06:56:35'),
(146, 29, 'Jalg', '2025-10-29 06:56:51'),
(147, 29, 'Nashik', '2025-10-29 06:57:07'),
(148, 29, 'Mumbai', '2025-10-29 06:57:07'),
(149, 29, 'Amravti', '2025-10-29 06:57:07'),
(150, 29, 'Nagpur', '2025-10-29 06:57:07'),
(151, 29, 'Indor', '2025-10-29 06:57:07'),
(152, 30, 'Mumbai', '2025-10-29 06:59:43'),
(153, 30, 'Nashik', '2025-10-29 06:59:43'),
(154, 30, 'Jalgoan', '2025-10-29 06:59:43'),
(155, 30, 'Pune', '2025-10-29 06:59:43'),
(156, 30, 'Buldhana', '2025-10-29 06:59:43'),
(157, 30, 'Amravti', '2025-10-29 06:59:43'),
(158, 30, 'Muktainagar', '2025-10-29 06:59:43'),
(159, 30, 'Bhoiser', '2025-10-29 06:59:43'),
(160, 30, 'Thane', '2025-10-29 06:59:43'),
(161, 30, 'Badlapur', '2025-10-29 06:59:43'),
(162, 31, 'Nashik', '2025-10-29 07:00:00'),
(163, 31, 'Mumbai', '2025-10-29 07:00:00'),
(164, 31, 'Amravti', '2025-10-29 07:00:00'),
(165, 31, 'Nagpur', '2025-10-29 07:00:00'),
(166, 31, 'Indor', '2025-10-29 07:00:00'),
(167, 32, 'Mumbai', '2025-10-29 07:01:32'),
(168, 32, 'Nashik', '2025-10-29 07:01:32'),
(169, 32, 'Jalgoan', '2025-10-29 07:01:32'),
(170, 32, 'Pune', '2025-10-29 07:01:32'),
(171, 32, 'Amravti', '2025-10-29 07:01:32'),
(172, 32, 'Muktainagar', '2025-10-29 07:01:32'),
(173, 32, 'Bhoiser', '2025-10-29 07:01:32'),
(174, 32, 'Thane', '2025-10-29 07:01:32'),
(175, 32, 'BadlapurJaipur', '2025-10-29 07:01:32'),
(176, 32, 'Udaipur', '2025-10-29 07:01:32'),
(177, 33, 'Nashik', '2025-10-29 07:01:49'),
(178, 33, 'Mumbai', '2025-10-29 07:01:49'),
(179, 33, 'Amravti', '2025-10-29 07:01:49'),
(180, 33, 'Nagpur', '2025-10-29 07:01:49'),
(181, 33, 'Indor', '2025-10-29 07:01:49'),
(182, 34, 'Goa', '2025-10-29 07:02:23'),
(183, 34, 'Thane', '2025-10-29 07:02:23'),
(184, 35, 'Nashik', '2025-10-29 07:03:02'),
(185, 35, 'Mumbai', '2025-10-29 07:03:02'),
(186, 35, 'Amravti', '2025-10-29 07:03:02'),
(187, 35, 'Nagpur', '2025-10-29 07:03:02'),
(188, 35, 'Indore', '2025-10-29 07:03:02'),
(189, 35, 'Jalgoan', '2025-10-29 07:03:02'),
(190, 35, 'Pachora', '2025-10-29 07:03:02'),
(191, 36, 'Mumbai', '2025-10-29 07:05:54'),
(192, 36, 'Nashik', '2025-10-29 07:05:54'),
(193, 36, 'Jalgoan', '2025-10-29 07:05:54'),
(194, 36, 'Pune', '2025-10-29 07:05:54'),
(195, 36, 'Buldhana', '2025-10-29 07:05:54'),
(196, 36, 'Amravti', '2025-10-29 07:05:54'),
(197, 36, 'Muktainagar', '2025-10-29 07:05:54'),
(198, 36, 'Bhoiser', '2025-10-29 07:05:54'),
(199, 36, 'Thane', '2025-10-29 07:05:54'),
(200, 36, 'Badlapur', '2025-10-29 07:05:54'),
(201, 37, 'Nashik', '2025-10-29 07:06:06'),
(202, 37, 'Mumbai', '2025-10-29 07:06:06'),
(203, 37, 'Amravti', '2025-10-29 07:06:06'),
(204, 37, 'Nagpur', '2025-10-29 07:06:06'),
(205, 37, 'Indor', '2025-10-29 07:06:06'),
(206, 38, 'Jalgoan', '2025-10-29 07:06:51'),
(207, 38, 'Mumbai', '2025-10-29 07:06:51'),
(208, 38, 'Pune', '2025-10-29 07:06:51'),
(209, 38, 'Nashik', '2025-10-29 07:06:51'),
(210, 39, 'Mumbai', '2025-10-29 07:07:08'),
(211, 39, 'Nashik', '2025-10-29 07:07:08'),
(212, 39, 'Jalgoan', '2025-10-29 07:07:08'),
(213, 39, 'Pune', '2025-10-29 07:07:08'),
(214, 39, 'Buldhana', '2025-10-29 07:07:08'),
(215, 39, 'Amravti', '2025-10-29 07:07:08'),
(216, 39, 'Muktainagar', '2025-10-29 07:07:08'),
(217, 39, 'Bhoiser', '2025-10-29 07:07:08'),
(218, 39, 'Thane', '2025-10-29 07:07:08'),
(219, 39, 'Badlapur', '2025-10-29 07:07:08'),
(220, 40, 'Nashik', '2025-10-29 07:07:19'),
(221, 40, 'Mumbai', '2025-10-29 07:07:19'),
(222, 40, 'Amravti', '2025-10-29 07:07:19'),
(223, 40, 'Nagpur', '2025-10-29 07:07:19'),
(224, 40, 'Indor', '2025-10-29 07:07:19'),
(225, 35, 'Kolhapur', '2025-10-29 07:18:45'),
(226, 35, 'Trambak', '2025-10-29 07:18:45'),
(227, 35, 'Raigad', '2025-10-29 07:18:45');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `username` varchar(50) NOT NULL,
  `emailid` varchar(55) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `id` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`username`, `emailid`, `phone`, `password`, `created_at`, `id`) VALUES
('Ketan Raul', 'ketanraul09@gmail.com', '9645358677', '$2y$10$ju6JEwJKO.E6kQyRnREE9O9A0HFts8/H6kMGMotUQTSoqoSL1RNli', '2025-10-10 09:12:46', 1),
('Nikita bedse', 'nikitabedse14@gmail.com', '7387937569', '$2y$10$H9ZzlaCh/CSGJNd5zcF/hun6p4uu79CMkVgYkFxI/OMgN9NdCPluu', '2025-10-12 11:37:40', 2),
('Manasvi Patil', 'manasvipatil12@gmail.com', '9766414961', '$2y$10$fVWRrTGY.irUEI9Md1nTyemOW5LH9YIytLMWIRX8eDwvep6IsX8gK', '2025-10-18 09:49:09', 3),
('Nishtha Deshmukh', 'nishthadeshmukh45@gmail.com', '9645213678', '$2y$10$A267jZOlZnWNg3eUphBcguOcxQasLwzVSEJgqOlnbXAXutYRbmkNS', '2025-10-19 07:51:04', 4),
('Tejshwini Tomar', 'tejshwinitomar45@gmail.com', '9645867123', '$2y$10$ZbBGON3UeIC1jGKJa46GSurgt282/k6pbMrSpmpmEEp.A5xO4b0qG', '2025-10-28 15:50:28', 5),
('Vidula Yeole', 'vidulayeole66@gmail.com', '8767025266', '$2y$10$iunGEOWOTDyx8EVctIi3xOnE/BcPphvn5owC92E4Zy1Nl7kMadKnK', '2025-10-29 07:13:06', 6),
('Damini Dhangar', 'dhangardamini699@gmail.com', '7887527589', '$2y$10$JNvfy3E4ujaKw9dq865OlOtmj6hAzZNCONRhtLgq4hq7JnnTMJhGm', '2025-10-29 07:27:23', 7),
('Vinita Patil', 'vinitapatil88@gmail.com', '7365458974', '$2y$10$OppGkoNxE78/oCTKtK0JseVaeVyXomJv3vIki5ZXRpYrPAWSnrMwG', '2025-10-29 07:55:06', 8),
('Sarthak Deshmukh', 'sarthakdeshmukh66@gmail.com', '7685749612', '$2y$10$48cBcV7uTFp6plhPKiBMROVRwUtc67fOxGleEpa8mBSRiRWm49N82', '2025-10-29 07:56:12', 9);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_locations`
--
ALTER TABLE `event_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9271;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4567;

--
-- AUTO_INCREMENT for table `event_locations`
--
ALTER TABLE `event_locations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=228;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `event_locations`
--
ALTER TABLE `event_locations`
  ADD CONSTRAINT `event_locations_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
