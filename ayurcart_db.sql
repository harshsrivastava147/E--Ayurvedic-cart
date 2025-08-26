-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 03, 2024 at 08:13 AM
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
-- Database: `ayurcart_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `billingAddress` varchar(255) DEFAULT NULL,
  `biilingCity` varchar(150) DEFAULT NULL,
  `billingState` varchar(100) DEFAULT NULL,
  `billingPincode` varchar(11) DEFAULT NULL,
  `billingCountry` varchar(100) DEFAULT NULL,
  `shippingAddress` varchar(300) DEFAULT NULL,
  `shippingCity` varchar(150) DEFAULT NULL,
  `shippingState` varchar(100) DEFAULT NULL,
  `shippingPincode` varchar(11) DEFAULT NULL,
  `shippingCountry` varchar(100) DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `userId`, `billingAddress`, `biilingCity`, `billingState`, `billingPincode`, `billingCountry`, `shippingAddress`, `shippingCity`, `shippingState`, `shippingPincode`, `shippingCountry`, `postingDate`) VALUES
(1, 6, 'Phase II E2 603 Shubhshree Residential, Akurdi', 'Pune', 'Maharashtra', '411035', 'India', 'Phase II E2 603 Shubhshree Residential, Akurdi', 'Pune', 'Maharashtra', '411035', 'India', '2024-10-02 17:33:58');

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `email`, `password`, `phone`) VALUES
(1, 'Shashank Jagtap', 'admin@gmail.com', 'admin', '9146986895');

-- --------------------------------------------------------

--
-- Table structure for table `brand`
--

CREATE TABLE `brand` (
  `id` int(11) NOT NULL,
  `brandName` varchar(255) NOT NULL,
  `brandDescription` text NOT NULL,
  `brandAddress` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brand`
--

INSERT INTO `brand` (`id`, `brandName`, `brandDescription`, `brandAddress`) VALUES
(1, 'NURALZ', 'Nuralz is an Ayurveda division of Vibcare Pharma and Nuralz runs on the same ideology. All of Nuralz products are manufactured in WHO-GMP Certified Facilities to provides you the best quality Ayurveda products available in the market. So, Nuralz is the best Ayurvedic PCD Franchise Company in India. And their goal is to prevent and promote the body?s own capacity for maintenance and balance. Nuralz Ayurveda has the best answer for free of every one of these diseases.', 'Plot No 4, HSIIDC IT PARK, Sector 22, Haryana 134109'),
(2, 'DABUR INDIA LTD.', 'Dabur India Ltd. was set up in 1884, and this brand is considered one of the best herbal range brands in India. The Dabur Chyawanprash is the most popular and demanding Ayurvedic product in the marketplace. This brand offers products for diseases, skincare, and personal care and for other health concerns too.', 'Registered Office: 8/3, Asaf Ali Road, New Delhi-110002'),
(3, 'PATANJALI AYURVEDA', 'Patanjali Ayurveda is also an Ayurvedic Company by the popular yoga guru of India Baba Ramdev. This brand is not a newcomer in the Ayurvedic segment, well it offers an affordable and excellent range of Ayurvedic medicines and Ayurvedic products in the market. Also, Patanjali is giving tough competition to the other Ayurvedic brands in the market.', 'Patanjali Ayurved Limited, Haridwar, Uttarakhand – 249401'),
(4, 'BAIDYANATH', 'Shree Baidyanath Ayurved Bhawan Ltd was formed in 1917. And, since then Baidyanath is serving excellent quality Ayurvedic products in the marketplace which are highly reliable. Consequently, they are very popular for preparing the finest remedial formulations made from herbs and that could help to boost better nutrients for a healthy body.', 'Shree Baidyanath Ayurved Bhawan Pvt.Ltd. 1- Gupta Lane Near Ganesh Talkies, Beside Lohia Hospital, Kolkata, West Bengal 700006'),
(5, 'HAMDARD LABORATORIES', 'In 1906, Hamdard Company was established in India. This brand is one of the admired and trusted Ayurvedic companies that offer an excellent range of herbal care medicines for faster healing with ultimate results. Also, this company delivers an excellent and wide range of Ayurvedic products in the market to meet people’s requirements.', '2A/3, Asaf Ali Road, Hamdard Building, New Delhi-110002.'),
(6, 'ZANDU AYURVEDA', 'Zandu Ayurveda is one major Ayurvedic brand in this country. Further, this brand offers an excellent remedial solution for diseases and cancer issues. Moreover, in the present, they are one of the richest Ayurvedic brands in India.', 'Emami Group, Emami Tower, 687 Anandapur, EM Bypass, Kolkata 700107'),
(7, 'HIMALAYA WELLNESS', 'Himalaya wellness offers the finest range of personal care products, hair care products and natural skincare products in the market. And, truly they are really effective and best for regular usage. Also, they offer more than 100 ranges of Ayurvedic remedial solutions for curing health issues.', 'Makali, Bengaluru, KA, 562 162, India'),
(8, 'VICCO LABORATORIES', 'Vicco is one of the topmost herbal companies in the Indian Market that serves an excellent range of dental and skincare products. Similarly, in the present time, they are one of the most developing and trusted Ayurvedic brands in the Herbal Care Market Of India.', '78, Farmland, Ramdaspeth, Nagpur 440 010, Maharashtra, India'),
(9, 'CHARAK PHARMA PVT. LTD.', 'This is one of the major Ayurvedic brands in the Indian Market that offers top quality Ayurvedic products. Also, they are best at selling their high-quality Ayurvedic range in the foreign markets too.', 'Charak Pharma Pvt. Ltd, 501/A, Poonam Chambers, Dr. Annie Besant Road, Worli, Mumbai – 400 018.'),
(10, 'SANDU PHARMACEUTICALS LTD.', 'Sandu Pharmaceuticals is one of the major Ayurvedic companies in India. They are serving excellent pediatric and women’s care products. Thus, this brand assures to deliver the top quality herbal range in the market for curing serious diseases.', 'Sandu Nagar, D. K. Sandu Marg, Chembur , Mumbai, Maharashtra, India.');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `userID` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `productQty` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryName` varchar(255) DEFAULT NULL,
  `categoryDescription` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `categoryName`, `categoryDescription`) VALUES
(1, 'Syrups', 'Ayurvedic syrups are herbal remedies made from traditional plant-based ingredients that often aim to relieve ailments such as cough, cold, and sore throat. For example, products like Pankajakasthuri Cough Syrup blend various Ayurvedic herbs, such as Tulsi, to provide relief and boost immunity.'),
(2, 'Capsules', 'Ayurvedic capsules are dietary supplements made from various herbs and natural ingredients based on ancient Ayurvedic medicine principles. These capsules are designed to promote health and wellness by leveraging the benefits of plant-based extracts and traditional formulations. Examples include plant extract-based supplements for overall health and hair growth capsules like Kesh King for fuller hair.'),
(3, 'Oils', 'Ayurvedic oils are specially formulated medicinal preparations that aim to balance the three doshas in the body, provide essential micronutrients, and promote overall health. They can be used for various purposes, including hair care, treating conditions like dandruff, hair fall, and premature graying. Many Ayurvedic hair oils also contain herbal ingredients such as neem, amla, and bhringraj, which are known to strengthen hair and improve scalp health.'),
(4, 'Ointments', 'Ayurvedic ointments are topical applications made from natural ingredients that aim to provide relief from various ailments, such as pain, inflammation, and respiratory issues. Products like Tiger Balm and Ayurvedic ointments from brands like Apollo Pharmacy are designed for fast-acting relief, with some targeting specific issues like joint pain and nasal congestion.'),
(5, 'Powders', 'Ayurvedic powders (or churnas) are natural herbal powders used in traditional Indian medicine to promote health and well-being. Examples include Ashwagandha powder for stress relief, Amla powder for immunity and skin health, and Triphala churna for digestion. They can be mixed with water or other substances for consumption or topical application.'),
(6, 'Health Juice', 'Ayurvedic health juices, such as Dabur Gut Health Juice, are made from natural ingredients and are designed to promote digestive health and overall well-being. They typically contain no artificial colors, flavors, or sugars and are based on traditional Ayurvedic principles aimed at restoring balance in the body.');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `orderNumber` varchar(12) DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `addressId` int(11) DEFAULT NULL,
  `totalAmount` decimal(10,2) DEFAULT NULL,
  `txnType` varchar(200) DEFAULT NULL,
  `txnNumber` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(120) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `orderNumber`, `userId`, `addressId`, `totalAmount`, `txnType`, `txnNumber`, `orderStatus`, `orderDate`) VALUES
(1, '313463', 6, 1, 110.00, 'Debit/Credit Card', '11112345', 'Dispatched', '2024-10-02 17:36:23'),
(2, '222937', 6, 1, 210.00, 'Debit/Credit Card', '111123111', NULL, '2024-10-03 05:53:02');

-- --------------------------------------------------------

--
-- Table structure for table `ordersdetails`
--

CREATE TABLE `ordersdetails` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `orderStatus` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ordersdetails`
--

INSERT INTO `ordersdetails` (`id`, `orderId`, `userId`, `productId`, `quantity`, `orderDate`, `orderStatus`) VALUES
(1, 1, 6, 4, 1, '2024-10-02 17:36:23', NULL),
(2, 2, 6, 1, 2, '2024-10-03 05:53:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ordertrackhistory`
--

CREATE TABLE `ordertrackhistory` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `remark` mediumtext DEFAULT NULL,
  `actionBy` int(3) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `canceledBy` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ordertrackhistory`
--

INSERT INTO `ordertrackhistory` (`id`, `orderId`, `status`, `remark`, `actionBy`, `postingDate`, `canceledBy`) VALUES
(1, 1, 'Packed', 'Your product is packed successfully.', 1, '2024-10-02 18:45:18', NULL),
(2, 1, 'Dispatched', 'Your order is dispatched successfully', 1, '2024-10-03 05:59:14', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `brandId` int(11) DEFAULT NULL,
  `categoryId` int(11) DEFAULT NULL,
  `productName` varchar(255) NOT NULL,
  `productPrice` decimal(10,2) NOT NULL,
  `productPriceBeforeDiscount` decimal(10,2) NOT NULL,
  `productDescription` longtext NOT NULL,
  `productImage1` varchar(255) NOT NULL,
  `productImage2` varchar(255) NOT NULL,
  `productImage3` varchar(255) NOT NULL,
  `shippingCharge` decimal(10,2) NOT NULL,
  `productAvailability` varchar(255) NOT NULL,
  `mfgDate` date DEFAULT NULL,
  `expDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `brandId`, `categoryId`, `productName`, `productPrice`, `productPriceBeforeDiscount`, `productDescription`, `productImage1`, `productImage2`, `productImage3`, `shippingCharge`, `productAvailability`, `mfgDate`, `expDate`) VALUES
(1, 7, 1, 'Himalaya Kolfet Syrup+Cold Balm', 105.00, 115.00, 'Himalaya Kolfet Syrup+Cold Balm 10 G Free Cough & Cold Relief', 'p1a.jpg', 'p1b.jpg', 'p1c.jpg', 20.00, 'In Stock', '2024-10-01', '2025-10-01'),
(2, 7, 1, 'Himalaya Septilin Syrup', 135.00, 145.00, 'Himalaya Septilin Syrup 200 ml | Manages respiratory tract infections in children and adults. ', 'p2a.jpg', 'p2b.jpg', 'p2c.jpg', 0.00, 'In Stock', '2024-09-30', '2025-09-30'),
(3, 4, 3, 'Baidyanath Mahabhringraj Oil', 210.00, 235.00, 'Baidyanath Mahabhringraj Oil | Ayurvedic Hair Oil - 200 Ml + Free Hair Root Comb', 'p3a.jpg', 'p3b.jpg', 'p3c.jpg', 50.00, 'In Stock', '2024-09-01', '2026-09-01'),
(4, 4, 3, 'Baidyanath Asli Ayurved Neem Oil', 110.00, 135.00, 'Baidyanath Asli Ayurved Neem Oil (50Ml) Pack Of 2', 'p4a.jpg', 'p4b.jpg', 'p4c.jpg', 25.00, 'In Stock', '2024-09-30', '2025-10-01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contactno` varchar(11) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `contactno`, `password`) VALUES
(1, 'Vijay Panwar', 'vp.singh@gmail.com', '9259874230', 'test@2023'),
(2, 'Deepali Patekar', 'dr.deeps@gmail.com', '8285703355', 'test@2023'),
(3, 'Mrugesh Walimbe', 'mrugesh2005@gmass.com', '8121312312', 'test@2023'),
(4, 'Ayush Kumbhar', 'ak47@gmail.com', '7234567890', 'test@2023'),
(5, 'Ameya Desai', 'desaimangoes@gmail.com', '9425879212', 'test@2023'),
(6, 'Ajeet Morey', 'ajitmore1977@gmail.com', '9823374979', 'test2024');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ordersdetails`
--
ALTER TABLE `ordersdetails`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `brand`
--
ALTER TABLE `brand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ordersdetails`
--
ALTER TABLE `ordersdetails`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
