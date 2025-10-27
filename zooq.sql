-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: zooq
-- ------------------------------------------------------
-- Server version	8.0.38

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `id` bigint NOT NULL,
  `city` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `street_address` varchar(255) DEFAULT NULL,
  `zip_code` varchar(255) DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK6i66ijb8twgcqtetl8eeeed6v` (`user_id`),
  CONSTRAINT `FK6i66ijb8twgcqtetl8eeeed6v` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `address_seq`
--

DROP TABLE IF EXISTS `address_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address_seq`
--

LOCK TABLES `address_seq` WRITE;
/*!40000 ALTER TABLE `address_seq` DISABLE KEYS */;
INSERT INTO `address_seq` VALUES (1);
/*!40000 ALTER TABLE `address_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `discounte` int NOT NULL,
  `total_discounted_price` int NOT NULL,
  `total_item` int DEFAULT NULL,
  `total_price` double DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK9emlp6m95v5er2bcqkjsw48he` (`user_id`),
  CONSTRAINT `FKg5uhi8vpsuy0lgloxk2h4w5o6` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (1,0,0,0,0,1),(2,0,0,0,0,2);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_item`
--

DROP TABLE IF EXISTS `cart_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `discounted_price` int DEFAULT NULL,
  `price` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `size` varchar(255) DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `cart_id` bigint DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1uobyhgl1wvgt1jpccia8xxs3` (`cart_id`),
  KEY `FKjcyd5wv4igqnw413rgxbfu4nv` (`product_id`),
  CONSTRAINT `FK1uobyhgl1wvgt1jpccia8xxs3` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`),
  CONSTRAINT `FKjcyd5wv4igqnw413rgxbfu4nv` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_item`
--

LOCK TABLES `cart_item` WRITE;
/*!40000 ALTER TABLE `cart_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint NOT NULL,
  `level` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `parent_category_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9il7y6fehxwunjeepq0n7g5rd` (`parent_category_id`),
  CONSTRAINT `FK9il7y6fehxwunjeepq0n7g5rd` FOREIGN KEY (`parent_category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,1,'men',NULL),(2,2,'clothings',1),(3,3,'men-jeans',2),(4,3,'men-kurtas',2),(5,1,'women',NULL),(6,2,'clothings',5),(7,3,'women-dresses',6),(8,3,'women-gouns',6),(9,3,'women-kurtas',6),(10,3,'women-lengha-choli',6),(11,3,'women-sarees',6),(12,2,'accessories',5),(13,3,'women-watches',12);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories_seq`
--

DROP TABLE IF EXISTS `categories_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories_seq`
--

LOCK TABLES `categories_seq` WRITE;
/*!40000 ALTER TABLE `categories_seq` DISABLE KEYS */;
INSERT INTO `categories_seq` VALUES (101);
/*!40000 ALTER TABLE `categories_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `delivery_date` datetime(6) DEFAULT NULL,
  `discounted_price` int DEFAULT NULL,
  `price` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `size` varchar(255) DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `order_id` bigint DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKt4dc2r9nbvbujrljv3e23iibt` (`order_id`),
  KEY `FK551losx9j75ss5d6bfsqvijna` (`product_id`),
  CONSTRAINT `FK551losx9j75ss5d6bfsqvijna` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  CONSTRAINT `FKt4dc2r9nbvbujrljv3e23iibt` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `discount` int DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `order_status` tinyint DEFAULT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `payment_method` tinyint DEFAULT NULL,
  `razorpay_payment_id​` varchar(255) DEFAULT NULL,
  `razorpay_payment_link_id` varchar(255) DEFAULT NULL,
  `razorpay_payment_link_reference_id` varchar(255) DEFAULT NULL,
  `razorpay_payment_link_status` varchar(255) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `total_discounted_price` int DEFAULT NULL,
  `total_item` int NOT NULL,
  `total_price` double NOT NULL,
  `shipping_address_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKsdv8vvdhj9gxm0dfoeh2rqvkh` (`shipping_address_id`),
  KEY `FK32ql8ubntj5uh44ph9659tiih` (`user_id`),
  CONSTRAINT `FK32ql8ubntj5uh44ph9659tiih` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKh0uue95ltjysfmkqb5abgk7tj` FOREIGN KEY (`shipping_address_id`) REFERENCES `address` (`id`),
  CONSTRAINT `orders_chk_1` CHECK ((`order_status` between 0 and 5)),
  CONSTRAINT `orders_chk_2` CHECK ((`payment_method` between 0 and 5)),
  CONSTRAINT `orders_chk_3` CHECK ((`status` between 0 and 3))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` bigint NOT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_persent` int DEFAULT NULL,
  `discounted_price` int DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `num_ratings` int DEFAULT NULL,
  `price` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `category_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKowomku74u72o6h8q0khj7id8q` (`category_id`),
  CONSTRAINT `FKowomku74u72o6h8q0khj7id8q` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'White Line','white','2025-03-03 18:25:25.320626','Clean, crisp, and stylish – these tapered fit white jeans are perfect for a sharp, sophisticated look. Made with durable cotton blend fabric, they are soft yet sturdy, making them ideal for casual outings or dressed-up occasions.',32,949,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/r/h/6/36-21979384-wrogn-original-imagptupbesh3ceg.jpeg?q=70',0,1399,100,'men\'s Tapered Fit White Jeans',3),(2,'Casual Choice','beige','2025-03-03 18:25:25.363250','These beige jeans are crafted with a straight-leg cut for a relaxed fit that’s both comfortable and stylish. The neutral shade makes them easy to pair with various colors and outfits, making them a wardrobe staple for everyday wear.',40,899,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/9/i/k/34-ktymensjeans105-kotty-original-imah4suvcydeshjy.jpeg?q=70',0,1499,120,'men\'s Straight Fit Beige Jeans',3),(3,'Luxe Denim','brown','2025-03-03 18:25:25.387897','Add a bold twist to your denim collection with these slim fit brown jeans. The deep brown shade gives them a rich, earthy tone that pairs well with a variety of styles. Crafted with stretchy fabric, they offer a snug and comfortable fit.',33,1199,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/r/n/g/32-hd01-zaba-denim-original-imah855dr74gatbk.jpeg?q=70',0,1799,100,'men\'s Slim Fit Brown Jeans',3),(4,'Blue Edge','blue','2025-03-03 18:25:25.404719','These skinny fit blue jeans provide a sleek, stylish look for the modern man. The rich blue tone and stretchable fabric make them both fashionable and comfortable, perfect for everyday wear or a night out on the town.',31,1099,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/8/d/h/36-kttmensjeans81-kotty-original-imah3z2ymkumczfp.jpeg?q=70',0,1599,100,'men\'s Skinny Fit Blue Jeans',3),(5,'Urban Green','green','2025-03-03 18:25:25.421687','Add some greenery to your wardrobe with these slim fit green jeans. Their bold color adds vibrancy to your casual or semi-formal outfits, while the cotton blend fabric provides comfort and flexibility for all-day wear.',37,949,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/r/b/x/32-29554766-roadster-original-imah66qwhjspzskx.jpeg?q=70',0,1499,100,'men\'s Slim Fit Green Jeans',3),(6,'Neon Days','yellow','2025-03-03 18:25:25.439711','Make a bold statement with these regular fit yellow jeans. The bright, cheerful color adds a pop to any outfit, while the soft and stretchy fabric ensures comfort and flexibility throughout your day.',38,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/k/t/w/32-ss24sqedison-kk-style-quotient-original-imagz6kgq98bj6st.jpeg?q=70',0,1299,100,'men\'s Regular Fit Yellow Jeans',3),(7,'Purple Style','purple','2025-03-03 18:25:25.455903','For a striking, unconventional look, these straight fit purple jeans are the way to go. Whether you\'re going for a bold, statement-making style or just want to experiment with color, these jeans offer a fresh twist to your wardrobe.',41,999,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/i/k/s/-original-imah3q6cvvtqf49y.jpeg?q=70',0,1699,100,'men\'s Straight Fit Purple Jeans',3),(8,'Snow Denim','white','2025-03-03 18:25:25.476611','Sleek and clean, these slim fit white jeans will give you a modern, sharp appearance. Their minimalist design and comfortable stretch fabric make them a perfect choice for both relaxed and refined looks.',33,1199,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/f/e/i/30-mv-wt-plain-jean-r-markview-original-imah2hs9nmef7tgt.jpeg?q=70',0,1799,100,'men\'s Slim Fit White Jeans',3),(9,'Breeze Denim','beige','2025-03-03 18:25:25.496090','A versatile wardrobe addition, these tapered fit beige jeans provide a stylish and comfortable fit. The neutral tone pairs well with various tops, making them an ideal option for both work and play.',39,849,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/g/z/4/44-susum23-csmssjeanplus1001-instafab-plus-original-imagm2gsubzqcuvg.jpeg?q=70',0,1399,100,'men\'s Tapered Fit Beige Jeans',3),(10,'Rustic Wear','brown','2025-03-03 18:25:25.515846','These brown jeans feature a relaxed fit that makes them perfect for any casual outing. The earthy tone is easy to match with almost any color, and the soft denim fabric ensures comfort all day long.',43,849,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/e/d/o/28-brown-baggy-jeans-0001-tissu-amour-original-imah3wgw7qmxf5fy.jpeg?q=70',0,1499,100,'men\'s Regular Fit Brown Jeans',3),(11,'Kotty','blue','2025-03-03 18:25:25.534737','Casual yet stylish, these relaxed fit blue jeans offer a laid-back look. The timeless blue color and comfortable design make them a great choice for both everyday wear and weekend activities.',43,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/a/n/s/34-kttmensjeans223-kotty-original-imah7ftycyfzxyks.jpeg?q=70',0,1399,100,'men\'s Relaxed Fit Blue Jeans',3),(12,'Fresh Greens','green','2025-03-03 18:25:25.557144','Relaxed fit green jeans that provide both style and comfort. The deep green color gives them a unique twist compared to regular denim, making them a great addition to a casual wardrobe.',33,999,'https://rukminim2.flixcart.com/image/612/612/xif0q/jean/b/z/s/28-30464161-mast-harbour-original-imah6r2rbpksyh4t.jpeg?q=70',0,1499,100,'men\'s Relaxed Fit Green Jeans',3),(13,'Luxus','beige','2025-03-03 18:25:47.734814','This beige cotton blend kurta is a perfect addition to any wardrobe. The lightweight fabric and simple design make it a great choice for casual occasions.',63,699,'https://rukminim2.flixcart.com/image/612/612/l2jcccw0/kurta/m/r/r/s-kurta-mr-button-tap-in-original-imagduxujhvhygkd.jpeg?q=70',0,1899,100,'men Cotton Blend Straight Kurta (Beige)',4),(14,'Winter','beige','2025-03-03 18:25:47.749921','This simple beige kurta brings comfort and class together. Its breathable cotton fabric and minimalist design make it versatile for everyday wear.',69,499,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/t/c/w/xl-geo-kurta-001-nivick-original-imahfep2nsgtvgve.jpeg?q=70',0,1599,100,'men Solid Cotton Kurta (Beige)',4),(15,'Hamsa','beige','2025-03-03 18:25:47.765286','Crafted from a fine linen blend, this beige kurta offers both elegance and comfort. Perfect for semi-formal events or festive occasions.',23,1699,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/f/h/m/m-1038396beige-fabindia-original-imah4qjvhkywxty9.jpeg?q=70',0,2299,100,'men Linen Blend Straight Kurta (Beige)',4),(16,'KrstXnx','green','2025-03-03 18:25:47.781106','This green cotton kurta is perfect for casual or semi-formal occasions. The soft fabric and classic fit ensure comfort while adding a stylish touch.',62,999,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/k/9/i/m-men-cotton-plean-wedding-wear-kurta-galaxy-zone-original-imagnd7f59fhhyng.jpeg?q=70',0,2599,100,'men Cotton Straight Kurta (Green)',4),(17,'MTB','green','2025-03-03 18:25:47.796482','A classic green cotton kurta that combines traditional style with modern comfort. The soft cotton fabric is perfect for daily wear or any festive occasion.',65,699,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/n/e/8/s-pista-spoque-original-imagdd3kpy3gxqhj-bb.jpeg?q=70',0,1999,100,'men Solid Cotton Kurta (Green)',4),(18,'Fox Dimensions','green','2025-03-03 18:25:47.813159','A vibrant green kurta with a unique printed design that stands out. The breathable cotton fabric and relaxed fit make it ideal for casual gatherings.',60,1299,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/o/c/y/m-t107co-thechikanlabel-original-imah6ad4gwy4dekw.jpeg?q=70',0,3299,100,'men Printed Cotton Straight Kurta (Green)',4),(19,'TSK','blue','2025-03-03 18:25:47.829284','This blue cotton kurta features a simple yet stylish design. Ideal for any occasion, it is made with soft fabric to provide comfort all day long.',64,899,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/w/a/7/l-ko-5108blue-jompers-original-imah7n6eqgxya6nx.jpeg?q=70',0,2499,100,'men Plain Cotton Kurta (Blue)',4),(20,'Mikii','blue','2025-03-03 18:25:47.843668','This blue kurta adds a touch of color to your wardrobe with its classic print design. Perfect for casual outings, it offers both comfort and style.',42,1599,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/4/q/t/xxl-navyblue-kurta-swayatt-original-imagxksqwgwgbgmw.jpeg?q=70',0,2599,100,'men Printed Cotton Kurta (Blue)',4),(21,'Vibrant','brown','2025-03-03 18:25:47.859393','This brown kurta is made of cotton blend fabric, offering comfort and durability. Ideal for casual or semi-formal occasions, it is a versatile wardrobe addition.',60,999,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/4/q/t/xxl-navyblue-kurta-swayatt-original-imagxksqwgwgbgmw.jpeg?q=70',0,2499,100,'men Cotton Blend Kurta (Brown)',4),(22,'Katsh','brown','2025-03-03 18:25:47.874719','A classic brown cotton blend kurta with a comfortable fit and clean design. Perfect for casual wear or informal gatherings.',61,699,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/t/z/z/xxl-krt-btn04-vida-loca-original-imah6tdxf25hj3g6.jpeg?q=70',0,1799,100,'men Solid Cotton Blend Kurta (Brown)',4),(23,'Heiden','brown','2025-03-03 18:25:47.889096','This simple brown cotton kurta offers effortless style. The soft fabric and relaxed fit make it a great option for casual occasions.',25,1499,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/g/c/e/s-18635570-house-of-pataudi-original-imagmy56gvygsdbq.jpeg?q=70',0,1999,100,'men Solid Cotton Kurta (Brown)',4),(24,'Mikii','purple','2025-03-03 18:25:47.905180','This rich purple kurta with delicate embroidery adds a touch of elegance. Perfect for festive occasions or evening gatherings, it combines traditional design with modern comfort.',58,1499,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/7/4/v/s-trnglptrn-lkrtset06-yugnik-original-imahfgznpgjarum6.jpeg?q=70',0,3599,100,'men Embroidered Cotton Kurta (Purple)',4),(25,'Dedicated','purple','2025-03-03 18:25:47.920643','A striking purple cotton rayon kurta with a minimalist design. Ideal for casual wear or special events, it offers a comfortable fit and sleek style.',58,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/u/h/t/m-vasmk007pu-vastramay-original-imagwbd5fftmhgxk.jpeg?q=70',0,1899,100,'men Cotton Rayon Kurta (Purple)',4),(26,'Clifford','blue','2025-03-03 18:25:47.937525','This blue cotton kurta combines simplicity and comfort. The relaxed fit and clean lines make it a great choice for both casual and semi-formal occasions.',61,899,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/a/h/m/xxl-sy-sk-3008-fz-sanwara-original-imahyz3nvhvz4bfw.jpeg?q=70',0,2299,100,'men Plain Cotton Kurta (Blue)',4),(27,'Ava Couture','green','2025-03-03 18:25:55.412128','Show off your lively personality with this emerald green dress. With a flattering cut and smooth fabric, it\'s perfect for any casual or semi-formal occasion. Pair it with minimal jewelry for a simple, yet stylish look.',46,749,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/3/c/f/free-3-4-sleeve-net-lengha-mert-india-original-imah3d3egyzqz3rv.jpeg?q=70',0,1399,80,'Women A-line Emerald Green Dress',7),(28,'Euphoria Fashions','green','2025-03-03 18:25:55.426285','A vibrant green dress perfect for sunny days. The flattering flare design creates a graceful silhouette, ideal for garden parties or an evening out with friends.',44,899,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/t/3/u/free-full-sleeve-9105-rokklike-original-imah7e45h4kp9ruh.jpeg?q=70',0,1599,100,'Women Fit and Flare Green Dress',7),(29,'Sanskriti Styles','green','2025-03-03 18:25:55.441622','A perfect green dress for a day in the park or casual brunch. Its long maxi length and breathable fabric make it comfortable, while the timeless design ensures you look great every time.',35,649,'https://rukminim2.flixcart.com/image/612/612/xif0q/kids-dress/y/q/d/11-12-years-fdgdrs00135-bgn-fashion-dream-original-imah6dkadq5hfmsk.jpeg?q=70',0,999,100,'Women Elegant Green Maxi Dress',7),(30,'Luxe Couture','beige','2025-03-03 18:25:55.456533','For those who appreciate simplicity and elegance, this beige dress is a must-have. The soft fabric and relaxed fit make it perfect for a day out or even casual office wear.',58,1059,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/l/c/r/s-dd-076-black-multi-drape-and-dazzle-original-imah6xw8cgcs2cmm.jpeg?q=70',0,2499,100,'Women Casual Beige Dress',7),(31,'Sasha Fashions','beige','2025-03-03 18:25:55.470596','A subtle beige dress designed with comfort and style in mind. Its A-line shape flatters all body types, and the simple design can easily be dressed up or down.',50,899,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/o/7/k/xl-sakshi-dress-75-sakshi-trader-original-imahf4k5eeaatgz7.jpeg?q=70',0,1799,80,'Women Beige A-line Dress',7),(32,'Twilight Styles','beige','2025-03-03 18:25:55.485309','This beige midi dress offers a combination of style and comfort. Its simple, yet elegant design makes it perfect for an afternoon coffee date or a walk through the city.',52,1399,'https://rukminim2.flixcart.com/image/612/612/kuof5ow0/kurta/7/h/2/xxl-dv322-daevish-original-imag7ry5axgtch5r.jpeg?q=70',0,2899,65,'Women Casual Beige Midi Dress',7),(33,'Luxe Diva','blue','2025-03-03 18:25:55.500344','A stunning blue gown that will leave everyone in awe. Perfect for special events and evening parties, its rich color and graceful fit make it a timeless addition to your wardrobe.',46,699,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/n/r/y/s-kr-216-6-krunal-raiyani-original-imah7d5gagjykgrg.jpeg?q=70',0,1299,100,'Women Royal Blue Gown Dress',7),(34,'Natura Designs','blue','2025-03-03 18:25:55.515883','This blue midi dress offers an effortlessly chic look. With its soft, breathable fabric and simple design, it’s perfect for daily wear or casual get-togethers.',45,599,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/y/m/s/m-drsbluekinnu-stylum-original-imah4ybrgrrp4swk.jpeg?q=70',0,1099,85,'Women Casual Blue Midi Dress',7),(35,'Viva Glam','blue','2025-03-03 18:25:55.529988','Brighten up your wardrobe with this fabulous blue flare dress. Perfect for casual events or summer nights out, its easy fit and cool tones will keep you stylish all season long.',50,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/0/z/0/l-888-blue-neysa-original-imah26haba2deznz.jpeg?q=70',0,1599,100,'Women Blue Flare Dress',7),(36,'Luna Couture','yellow','2025-03-03 18:25:55.545592','This yellow and green floral dress is perfect for spring days. Its bright colors and soft fabric bring out the best in your personality, making it ideal for casual outings or parties.',56,349,'https://rukminim2.flixcart.com/image/612/612/xif0q/shopsy-dress/y/0/j/m-shopsy-sr024yellow-gown-tanishqgarments-original-imah5hkzzbznrpgz.jpeg?q=70',0,799,100,'Women Yellow and Green Floral Dress',7),(37,'Summer Breeze','yellow','2025-03-03 18:25:55.559358','A bright and cheerful yellow dress that brings a smile to anyone who sees it. With its light and breezy design, it’s the perfect summer dress for beach trips or outdoor festivals.',50,499,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/z/n/a/m-maxi-n-25-fabflee-original-imagn68yy967wyuu.jpeg?q=70',0,999,90,'Women Vibrant Yellow Dress',7),(38,'Verona Styles','yellow','2025-03-03 18:25:55.574397','A fresh and cheerful floral yellow dress that brings life to your wardrobe. With its flattering fit and vibrant colors, this dress is perfect for spring outings or garden parties.',57,599,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/3/n/m/m-ttj6010751-tokyo-talkies-original-imah4np7zwxddh8j.jpeg?q=70',0,1399,100,'Women Floral Yellow and White Dress',7),(39,'Honky Tonky','brown','2025-03-03 18:25:55.590735','A timeless staple in every wardrobe, this black dress combines simplicity and sophistication. With a fitted bodice and a sleek skirt, it’s perfect for both office hours and evening events.',77,380,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/d/b/f/l-dress-vertaliindustries-original-imagxz2cxadeudyy.jpeg?q=70',0,1699,100,'Women Fit and Flare Dress',7),(40,'Natura Designs','brown','2025-03-03 18:25:55.605529','A timeless staple in every wardrobe, this black dress combines simplicity and sophistication. With a fitted bodice and a sleek skirt, it’s perfect for both office hours and evening events.',20,1300,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/m/p/e/l-ankita-gown-fashion2wear-original-imah2p4hvcxbcyyg.jpeg?q=70',0,1699,100,'Women Fit and Brown Dress',7),(41,'Juniper','white','2025-03-03 18:25:55.619892','Add a touch of romance to your wardrobe with this gorgeous lace dress. The intricate detailing and soft, flowing fabric make it perfect for date night or any special occasion where you want to turn heads.',69,1529,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/r/j/1/300-m-3-4-sleeve-stitched-butti-s-vanray-fashion-1000-original-imagxzdzhga479ka.jpeg?q=70',0,4999,100,'Women Fit and Flare White Dress',7),(42,'OTABU','purple','2025-03-03 18:25:55.635291','Embrace bohemian vibes with this flowy maxi dress. Its loose fit and detailed embroidery make it ideal for casual outings or summer festivals. Paired with sandals or wedges, it\'s a true wardrobe staple.',77,399,'https://rukminim2.flixcart.com/image/612/612/xif0q/ethnic-set/v/n/l/s-greenpatti1247purple-motka-original-imags5h8g7mrj8zz.jpeg?q=70',0,1599,100,'Women Fit and Flare Purple Dress',7),(43,'Avenue Fashion','white','2025-03-03 18:25:55.649155','A sleek and modern dress, this white piece offers a flattering fit that can be dressed up or down. Perfect for a sophisticated office look or a chic evening event.',32,2698,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/v/d/o/xs-pwdrsss221342-quiero-original-imagmfzhynt2abh9.jpeg?q=70',0,3999,100,'Women Stylish White Dress',7),(44,'Kriti','brown','2025-03-03 18:25:55.663471','This simple yet chic brown dress is perfect for both casual days and evenings. The slim fit and subtle detailing make it easy to pair with your favorite accessories.',78,349,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/m/m/l/s-brown-emb-s-alief-collection-original-imags2yg7mxzghzt.jpeg?q=70',0,1599,100,'Women Elegant Brown Dress',7),(45,'sadhnazon','green','2025-03-03 18:25:55.678335','Show off your playful side with this charming polka dot dress. With a flattering fit and flare silhouette, it\'s perfect for everything from brunch dates to weekend getaways. Pair it with heels for a polished look.',20,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/m/x/q/m-sr023green-gown-tanishqgarments-original-imah5hkgsyvjhhq7.jpeg?q=70',0,1099,100,'Women A-line Green Dress',7),(46,'Stylum','beige','2025-03-03 18:25:55.693581','A versatile addition to any wardrobe, this casual denim dress offers comfort without compromising on style. Its simple button-down design and rolled sleeves make it perfect for laid-back days or casual outings.',58,1239,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/p/g/x/xxl-drsbeigesomil-stylum-original-imah7uz6nunhggp2.jpeg?q=70',0,2699,100,'Women Fit and Flare Beige Dress',7),(47,'Jash Creation','blue','2025-03-03 18:25:55.707377','Exude grace and sophistication with this satin midi dress. The luxurious fabric and flattering cut make it a perfect choice for weddings, formal dinners, or any event where you want to make a statement.',22,499,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/n/1/f/na-l-3-4-sleeve-stitched-ss00095-femvy-na-original-imahy9kdeffstpev.jpeg?q=70',0,1099,100,'Women Fit and Flare Blue Dress',7),(48,'Sheetal Associates','yellow','2025-03-03 18:25:55.722851','A beautifully designed dress featuring delicate floral patterns, perfect for a spring picnic or a day out. The lightweight fabric keeps you comfortable while the flowy silhouette adds a touch of elegance.',85,295,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/h/l/3/xxl-6101-sheetal-associates-original-imagmnemtrdhgrnc.jpeg?q=70',0,1099,100,'Women Fit and Flare Yellow, White, Green Dress',7),(49,'Honky Tonky','brown','2025-03-03 18:25:55.737185','A timeless staple in every wardrobe, this black dress combines simplicity and sophistication. With a fitted bodice and a sleek skirt, it’s perfect for both office hours and evening events.',77,380,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/k/w/z/l-6103-sheetal-associates-original-imagmneh9asfefuz.jpeg?q=70',0,1699,100,'Women Fit and Flare Dress',7),(50,'Juniper','white','2025-03-03 18:25:55.750748',' Add a touch of romance to your wardrobe with this gorgeous lace dress. The intricate detailing and soft, flowing fabric make it perfect for date night or any special occasion where you want to turn heads.',69,1529,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/s/j/s/s-3785skyblue-juniper-original-imahygkygg5zgzaz.jpeg?q=70',0,4999,100,'Women Fit and Flare White Dress ',7),(51,'OTABU','purple','2025-03-03 18:25:55.765738','Embrace bohemian vibes with this flowy maxi dress. Its loose fit and detailed embroidery make it ideal for casual outings or summer festivals. Paired with sandals or wedges, it\'s a true wardrobe staple.',77,399,'https://rukminim2.flixcart.com/image/612/612/xif0q/dress/3/k/c/s-5001-brush-zwerlon-original-imahfbestjrfcnm3.jpeg?q=70',0,1599,100,'Women Fit and Flare Purple Dress',7),(52,'ganpatibazar','blue','2025-03-03 18:26:03.500726','Embrace elegance with this stunning evening gown, featuring a flowing chiffon skirt and delicate lace detailing. Perfect for formal events, weddings, or any occasion where you want to shine.',32,859,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/w/k/f/18-free-full-sleeve-semi-stitched-anamika-embroidery-gown-original-imagh6ndsegsbg2z.jpeg?q=70',0,1299,100,'Floral Print Georgette Stitched Anarkali Gown',8),(53,'Natural Designs','blue','2025-03-03 18:26:03.519462','Look your best in this beautiful floral printed gown. Made from georgette, the elegant floral design is perfect for any evening party or formal gathering.',29,999,'https://rukminim2.flixcart.com/image/612/612/xif0q/ethnic-set/a/f/c/l-k-e6125-fashion-basket-original-imah4cdgazqwgkte.jpeg?q=70',0,1399,100,'Floral Print Georgette Anarkali Gown',8),(54,'Kedar Fab','blue','2025-03-03 18:26:03.535268','A beautiful blue georgette gown with delicate beadwork along the neckline. The perfect piece for weddings or a night out.',35,1300,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/h/x/t/18-l-full-sleeve-stitched-dvd-blue-gown-6-l-85-mogal-fashion-60-original-imah79vdzryfhkbn.jpeg?q=70',0,2000,100,'Georgette Blue Stitched Anarkali Gown',8),(55,'ARMH LIFESTYLE','green','2025-03-03 18:26:03.550393','Channel your inner goddess with this ethereal gown. Crafted from soft, flowing fabric, this dress combines romance and modernity with its off-the-shoulder design and asymmetrical hemline.',75,499,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/s/y/v/200-m-short-sleeve-stitched-pintex-dress-19567-ladik-way-4500-original-imah3usdcmw2shg9.jpeg?q=70',0,1099,100,'Floral Print Rayon Blend Stitched Anarkali Gown',8),(56,'Kedar Fab','green','2025-03-03 18:26:03.565432','Graceful and chic, this green floral gown is made from soft rayon fabric, ideal for casual gatherings, evening parties, or brunch with friends.',50,599,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/u/d/k/na-s-full-sleeve-stitched-green-flower-gown-ridhhi-trendes-na-original-imahfzxazupgdvjn.jpeg?q=70',0,1199,100,'Floral Rayon Stitched Anarkali Gown',8),(57,'H&M','green','2025-03-03 18:26:03.579532','A fresh and vibrant floral gown that adds a touch of nature to your wardrobe. Ideal for semi-formal events and day parties.',53,699,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/r/e/o/18-xxl-3-4-sleeve-stitched-6207-wedani-lifestyle-60-original-imah5bwatuzsebbm.jpeg?q=70',0,1499,100,'Green Floral Georgette Stitched Gown',8),(58,'Honky Tonky','purple','2025-03-03 18:26:03.595232','This timeless purple gown offers sophistication with a contemporary twist. Featuring a V-neckline and flowing skirt, it’s perfect for formal dinners, galas, or any occasion where elegance is a must.',64,892,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/m/7/h/na-xl-full-sleeve-stitched-geetanjalikf-kedar-fab-na-original-imah7zgzxbzftteh.jpeg?q=70',0,2499,100,'Printed Georgette Stitched Anarkali Gown',8),(59,'Juniper','purple','2025-03-03 18:26:03.610527','Make a statement with this dazzling sequined gown. The shimmering material catches the light beautifully, making it perfect for a night at the theater or a glamorous party.',69,1529,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/y/r/e/18-m-full-sleeve-stitched-62228-wedani-lifestyle-60-original-imah82ne8c2yjb3u.jpeg?q=70',0,4999,100,'Floral Print Georgette Stitched Flared/A-line Gown',8),(60,'Juniper','yellow','2025-03-03 18:26:03.626278','Add sunshine to your wardrobe with this bright yellow floral gown. Perfect for daytime gatherings and casual evening affairs.',57,650,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/b/w/c/36-free-full-sleeve-semi-stitched-5704-rudraprayag-120-original-imah5f7ged7mztrz.jpeg?q=70',0,1499,100,'Floral Printed Yellow Stitched Anarkali Gown',8),(61,'HM','yellow','2025-03-03 18:26:03.641333','This bright and cheerful yellow gown is perfect for your daytime outings or spring celebrations, with a flattering fit and floral design.',58,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/w/m/g/na-xl-half-sleeve-stitched-ct-128-odd-by-chansi-trendz-na-original-imah4eazcvqvsjpj.jpeg?q=70',0,1899,100,'Floral Yellow A-line Stitched Gown',8),(62,'Juniper','beige','2025-03-03 18:26:03.655133','Soft and elegant beige floral gown, a beautiful piece perfect for weddings or special events. Flattering A-line silhouette and soft fabric.',60,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/gown/o/p/c/na-xxl-full-sleeve-stitched-02-pompom-siyako-na-original-imah7suf5awrzhad.jpeg?q=70',0,1999,100,'Beige Floral A-line Gown',8),(63,'SANSKAR','beige','2025-03-03 18:26:03.669524','This simple yet chic beige gown features a stunning design and relaxed fit, perfect for a laid-back evening party or dinner.',55,899,'https://rukminim2.flixcart.com/image/612/612/kzk6bgw0/kurta/e/1/z/s-anu1185-annu-paridhan-original-imagbjknjhhffpwb.jpeg?q=70',0,1999,100,'Beige Stitched A-line Gown',8),(64,'Urban Chic','white','2025-03-03 18:26:11.128325','A breathable cotton kurta with delicate detailing, perfect for everyday wear. The simple yet elegant design makes it a must-have for your wardrobe.',73,349,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/s/w/u/s-504-aashu-original-imah9f275nytbdxq.jpeg?q=70',0,1299,100,'women Solid Cotton A-line Kurta',9),(65,'Classic Vibe','white','2025-03-03 18:26:11.142180','This embroidered kurta offers a refined look with intricate designs that make it perfect for both casual and festive occasions.',73,399,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/x/o/j/l-kota-c-w-rifa-teen-and-moms-original-imah8qqwryjxb7se.jpeg?q=70',0,1499,100,'women Embroidered Cotton A-line Kurta',9),(66,'Vivid Vogue','white','2025-03-03 18:26:11.154073','A chic printed kurta with a modern twist, offering a sleek and fashionable look that\'s perfect for day or night wear.',75,249,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/c/s/t/l-vrt-erskf-d3-varutri-original-imah8za52g98wpfe.jpeg?q=70',0,999,100,'women Printed Viscose Rayon A-line Kurta',9),(67,'Ethno Glow','beige','2025-03-03 18:26:11.168462','Crafted with elegant chikankari embroidery, this cotton kurta brings timeless traditional design into the modern fashion world.',70,599,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/b/8/y/xs-1062-shortkurta-sangouri-original-imah8jd8cgctmyec.jpeg?q=70',0,1999,100,'women Chikankari Cotton A-line Kurta',9),(68,'Indigo Threads','beige','2025-03-03 18:26:11.182415','A beautifully crafted block print kurta made from soft rayon, bringing a touch of rustic elegance for casual outings.',73,399,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/w/8/4/s-gul263krtkashish-sa-rasa-original-imahfg27xteajawh.jpeg?q=70',0,1499,100,'women Block Print Rayon A-line Kurta',9),(69,'Heritage Bloom','blue','2025-03-03 18:26:11.197152','A serene solid blue kurta made from viscose fabric, perfect for a fresh and calm look, whether at work or a casual gathering.',45,1200,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/3/3/h/3xl-sk-21-indigo-blue-kurta-kjfab-original-imah7tj9rxz9zj9b.jpeg?q=70',0,2199,100,'women Solid Viscose A-line Kurta',9),(70,'Mystic Aura','blue','2025-03-03 18:26:11.211367','A vibrant geometric printed kurta with eye-catching patterns, perfect for women who love a bold and stylish look.',52,1100,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/o/6/v/4xl-sf-1004-bl-kurti-mf-hayat-original-imah2mfdkxjzyzrg.jpeg?q=70',0,2299,100,'women Geometric Print Rayon A-line Kurta',9),(71,'Royal Finesse','blue','2025-03-03 18:26:11.225271','This embellished viscose kurta is the perfect mix of tradition and style, featuring fine detailing and rich fabric for a regal touch.',50,1250,'https://rukminim2.flixcart.com/image/612/612/xif0q/ethnic-set/f/f/s/xl-jh012-bandhej-naira-cut-set-jh-fashion-original-imah3sbpjq2dtzf2.jpeg?q=70',0,2499,100,'women Embellished Viscose Kurta',9),(72,'Navy Heritage','brown','2025-03-03 18:26:11.238011','A charming brown kurta in cotton, featuring a fresh print pattern perfect for adding a little nature-inspired vibe to your daily wear.',52,1199,'https://rukminim2.flixcart.com/image/612/612/klwmufk0/kurta/9/v/j/xl-zm68-darkbrown-zamaisha-original-imagyx6y7wrjhbnf.jpeg?q=70',0,2499,100,'women Printed Cotton A-line Kurta',9),(73,'queen Consort','green','2025-03-03 18:26:11.250957','A lightweight, short-sleeve blouse adorned with an intricate floral print in soft, pastel tones, ideal for a breezy summer day, exuding effortless elegance and charm.',85,299,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/m/5/r/xxl-003-patti-print-5-guljar-fashion-original-imag277fhhamp5yg-bb.jpeg?q=70',0,1099,100,'women Solid Viscose Rayon A-line Kurta',9),(74,'BRAVAL TEXTILE','beige','2025-03-03 18:26:11.264449','A form-fitting turtleneck sweater in deep burgundy, crafted from a cozy wool blend, perfect for layering under jackets or standing alone for a sleek, chic winter look.',22,694,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/l/9/o/3xl-kd04-braval-textile-original-imah5renthrmfdpn.jpeg?q=70',0,899,100,'women Floral Print, Printed Viscose Rayon Anarkali Kurta With Attached Dupatta',9),(75,'Jalatofive','blue','2025-03-03 18:26:11.277364','An oversized, chunky knit sweater with a high, ribbed collar and a relaxed, slouchy fit, made from ultra-soft cotton to keep you snug while giving off that laid-back, off-duty vibe.',22,499,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/f/u/r/xl-women-anarkali-aqua-blue-dupatta-set-braval-textile-original-imah7xb3sfg37kda.jpeg?q=70',0,1099,100,'women Printed Viscose Rayon Anarkali Kurta With Attached Dupatta',9),(76,'kc fashion','yellow','2025-03-03 18:26:11.291576','A crisp white button-down shirt with neatly rolled-up sleeves and a flattering tailored cut, offering an effortlessly sophisticated look for both professional and casual settings.',87,246,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/o/s/4/xxl-stylish-kurta-k-c-fashion-original-imah58ghjuvdgxvw.jpeg?q=70',0,1895,100,'women Floral Print Cotton Blend Straight Kurta',9),(77,'Nikhat','brown','2025-03-03 18:26:11.305842','A cropped, tie-dye tank top featuring vibrant shades of purple, pink, and blue, with a playful design that evokes sunny days, music festivals, and carefree summer moments.',77,380,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/h/h/d/l-6272-anr-nikhat-original-imah6zmmpyczqwjf.jpeg?q=70',0,1699,100,'women Embroidered Viscose Rayon Anarkali Kurta ',9),(78,'Gopi Mohan','white','2025-03-03 18:26:11.321314','A delicate chiffon blouse with soft pleats and a high-low hemline, designed with fluttering sleeves and a subtle sheen, perfect for elevating your office outfit or evening date look.',77,399,'https://rukminim2.flixcart.com/image/612/612/xif0q/kurta/s/y/g/xl-rd-008-kurta-lavandis-original-imah7bvh8gruafnd.jpeg?q=70',0,1599,100,'women Embroidered Viscose Rayon Anarkali Kurta ',9),(79,'Purvija Kurties','purple','2025-03-03 18:26:11.340420','A soft v-neck cardigan made from luxurious merino wool, with dainty pearl buttons and a slim fit that can be worn buttoned up for a sleek appearance or casually open for a more relaxed style.',77,399,'https://rukminim2.flixcart.com/image/612/612/l3q7jww0/kurta/s/f/g/m-flaredstr-purple-purvija-kurties-original-imageskygpsk3ygr.jpeg?q=70',0,1599,100,'women Chikan Embroidery, Embroidered Viscose Rayon Straight Kurta',9),(80,'Nishka','green','2025-03-03 18:26:18.392131','A beautiful green lehenga with intricate silver embroidery, perfect for traditional ceremonies.',55,699,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/d/9/i/free-half-sleeve-narayanpet-myntra-fabcartz-original-imah4qp3us9szhgz.jpeg?q=70',0,1599,110,'Embroidered Semi Stitched Lehenga Choli',10),(81,'Ridhi Mehra','green','2025-03-03 18:26:18.405862','A stunning floral design with a green lehenga, ideal for summer weddings.',87,499,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/p/h/v/free-sleeveless-lehenga-lehenga-for-women-lehenga-choli-lehenga-original-imah2tnjzq72xvds.jpeg?q=70',0,3999,120,'Floral Embroidered Lehenga Choli',10),(82,'Kavya Couture','green','2025-03-03 18:26:18.419312','A traditional green lehenga with golden accents, perfect for weddings and festivals.',64,3799,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/z/y/g/free-half-sleeve-ak7-a-n-blue-rani-nm-swamistudio-original-imahfps5cvn8qwh4.jpeg?q=70',0,10499,100,'Embroidered Lehenga Choli (Green)',10),(83,'Sushmita','beige','2025-03-03 18:26:18.432851','A soft beige lehenga with delicate floral embroidery, perfect for festive gatherings.',66,999,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/a/y/w/free-half-sleeve-rk3994-oyepattu-kv-yellow-unstitched-fabcartz-original-imah6ryfmsz7vzfz.jpeg?q=70',0,2999,105,'Beige Embroidered Lehenga Choli',10),(84,'Saavi','beige','2025-03-03 18:26:18.443855','Elegant beige lehenga with floral prints and a soft choli, perfect for light celebrations.',62,2999,'https://rukminim2.flixcart.com/image/612/612/xif0q/shopsy-lehenga-choli/v/f/1/free-na-semi-stitched-b4u-3-lehenga-choli-bart-original-imagfsx48z7kxwjf.jpeg?q=70',0,7999,100,'Floral Print Semi Stitched Lehenga Choli',10),(85,'Diva Style','blue','2025-03-03 18:26:18.456859','A rich blue lehenga with intricate mirror work, perfect for modern brides.',62,3799,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/l/p/q/free-sleeveless-lihaaz-purvaja-original-imagqapj3taqfgzr.jpeg?q=70',0,9999,120,'Semi Stitched Lehenga Choli with Mirror Work',10),(86,'Pavitra','blue','2025-03-03 18:26:18.467793','A beautifully embroidered blue lehenga with golden accents, ideal for evening wear.',89,799,'https://rukminim2.flixcart.com/image/612/612/kxkqavk0/lehenga-choli/g/q/q/free-short-sleeve-amayra-purvaja-original-imagay3uemfrqyfg.jpeg?q=70',0,6999,110,'Embroidered Lehenga Choli (Blue)',10),(87,'Karishma Couture','yellow','2025-03-03 18:26:18.481270','A stunning yellow lehenga with golden embroidery, perfect for traditional festivals.',61,2499,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/z/w/z/free-half-sleeve-yellow5060-vd-tng-original-imah4srsvufs62zq.jpeg?q=70',0,6499,100,'Semi Stitched Lehenga Choli (Yellow)',10),(88,NULL,'yellow','2025-03-03 18:26:18.493749','A classic yellow lehenga with a gorgeous border and delicate choli for festivals.',44,1399,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/6/p/c/free-short-sleeve-white-flower-katariya-collection-original-imagkycqz7qwkyrs.jpeg?q=70',0,2599,105,'Elegant Yellow Lehenga Choli',10),(89,'Dream Couture','white','2025-03-03 18:26:18.505498','A delicate white lehenga with floral designs, perfect for a summer wedding or celebration.',61,3899,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/j/j/x/free-jiya-fabcartz-unstitched-original-imahfja9xmxjdhu2.jpeg?q=70',0,9999,120,'White Semi Stitched Lehenga Choli',10),(90,'Luxe Couture','white','2025-03-03 18:26:18.518147','A sophisticated white lehenga with exquisite gold embroidery for upscale events.',65,863,'https://rukminim2.flixcart.com/image/612/612/xif0q/lehenga-choli/x/t/o/free-3-4-sleeve-south-indian-haf-sarees-lehengas-pure-silk-zari-original-imah86dyhfwbhj52.jpeg?q=70',0,2999,125,'Chic White Lehenga Choli',10),(91,'Royal Export','blue','2025-03-03 18:26:25.657424','A stunning blue georgette women-sarees with exquisite embroidery, perfect for festive occasions and traditional events.',54,2299,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/e/5/q/free-fk-ys-p1-sulochna-rama-yashika-unstitched-original-imah8j9wguzhp7uw.jpeg?q=70',0,4999,100,'Embroidered Georgette women-sarees',11),(92,'Nashit','blue','2025-03-03 18:26:25.668367','This sky-blue women-sarees with elegant zari work offers traditional charm with a modern twist.',73,569,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/b/o/8/free-gp-blouse-firozi-miracletex-stitched-original-imah7sr2ptz2fhez.jpeg?q=70',0,3799,100,'Traditional Sky Blue women-sarees with Zari Work',11),(93,'Nithyasin','blue','2025-03-03 18:26:25.682430','A luxurious wedding women-sarees in blue with intricate embroidery, perfect for your special day.',76,259,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/y/w/m/free-power-blue-yashika-unstitched-original-imah5fa63bakaqvr.jpeg?q=70',0,1108,100,'Embroidered Blue Wedding women-sarees',11),(94,'Ashoka','beige','2025-03-03 18:26:25.696027','A refined beige silk women-sarees with embossed patterns, ideal for traditional events.',83,674,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/3/v/i/free-hal-chiku-winklecart-unstitched-original-imah2hz2apzswdhq.jpeg?q=70',0,3999,100,'Beige Embossed Silk women-sarees',11),(95,'Manohari','beige','2025-03-03 18:26:25.708655','A premium beige Kanjivaram silk women-sarees with traditional zari borders, perfect for weddings.',77,689,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/r/r/j/free-rekha11-the-private-lable-unstitched-original-imahfck5m2qxyjcf.jpeg?q=70',0,2999,100,'Traditional Beige Kanjivaram Silk women-sarees',11),(96,'Royal Silks','brown','2025-03-03 18:26:25.721939','Elegant ash brown jacquard silk women-sarees with intricate designs, perfect for formal occasions.',84,479,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/o/n/f/free-designer-women-sarees-for-women-snijafashion-unstitched-original-imahfewqjwbzzxtg.jpeg?q=70',0,2999,100,'Ash Brown Silk Jacquard women-sarees',11),(97,'Krithi','brown','2025-03-03 18:26:25.735931','Classic brown silk women-sarees with traditional weaving and rich textures, ideal for festivals.',68,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/t/g/v/free-selina-rekhamaniyar-unstitched-original-imagreusqfzyufyc.jpeg?q=70',0,3699,100,'Traditional Brown Silk women-sarees',11),(98,'Madhurani','brown','2025-03-03 18:26:25.752041','A beautiful tan brown silk women-sarees with golden borders, perfect for traditional ceremonies.',60,3199,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/x/o/h/free-sf-swami-studio-unstitched-original-imah2d6gwhq2mayv.jpeg?q=70',0,7999,100,'Golden Border Tan Brown Silk women-sarees',11),(99,'Silk Sari','purple','2025-03-03 18:26:25.765103','Luxurious violet Kanjeevaram silk women-sarees with intricate weaving, perfect for weddings and festivals.',56,3999,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/z/x/v/free-dola-seq-wine-fk-online-bazaaar-unstitched-original-imah79zkkxyv3chz.jpeg?q=70',0,8999,100,'Violet Kanjeevaram Silk women-sarees',11),(100,'Silk Empress','purple','2025-03-03 18:26:25.775763','A timeless purple Kanjeevaram silk women-sarees with luxurious zari borders for a grand occasion.',56,549,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/a/p/s/free-260-almaari-fashion-unstitched-original-imagzm7q9w7g7d9x.jpeg?q=70',0,1799,100,'Purple Silk Kanjeevaram women-sarees',11),(101,'Khadi Festive','pink','2025-03-03 18:26:25.789936','Celebrate festivals in style with this pink georgette women-sarees, ideal for joyous occasions.',68,1299,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/3/4/y/free-f-rani-morpinchh-veeraethnic-unstitched-original-imah7pbutuzkecmn.jpeg?q=70',0,3999,100,'Festive Pink Georgette women-sarees',11),(102,'Dariyo','yellow','2025-03-03 18:26:25.803351','Bright yellow women-sarees with intricate lace borders, a cheerful and vibrant choice for summer events.',73,799,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/6/z/b/free-chinon-embroidered-work-pd-cloth-villa-unstitched-original-imah2w5sefn2cr8s.jpeg?q=70',0,2999,100,'Yellow women-sarees with Lace Border',11),(103,'Saffron Creations','yellow','2025-03-03 18:26:25.822635','Elegant saffron yellow georgette women-sarees with a soft flow, perfect for casual daytime events.',77,299,'https://rukminim2.flixcart.com/image/612/612/xif0q/sari/v/b/b/free-moq-as-1545-2-kashvi-unstitched-original-imagw7t7cfhf78gq.jpeg?q=70',0,1299,100,'Saffron Yellow Georgette women-sarees',11),(104,'TIMEWEAR','white','2025-03-03 18:26:32.359921','A white women’s watch is a chic and versatile accessory, offering a clean, elegant look. Perfect for any occasion, it adds a touch of sophistication with its simple yet stylish design.',75,269,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/c/j/d/-original-imagrgwxcwxqzhh6.jpeg?q=70',0,1099,20,'TIMEWEAR White Number Dial Stainless Steel Strap Analog Watch',13),(105,'Fossil','black','2025-03-03 18:26:32.372786','This Fossil watch features a minimalist design with a black leather strap, perfect for a sleek and modern look.',40,1200,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/e/a/y/-original-imagsmxcdugczjmp.jpeg?q=70',0,2000,15,'Fossil Minimalist Black Leather Strap Watch',13),(106,'Casio','blue','2025-03-03 18:26:32.384072','A classic digital watch by Casio, known for its durability and timeless design.',29,500,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/0/r/k/-original-imagr5tpzzxqhrky.jpeg?q=70',0,700,30,'Casio Classic Digital Watch',13),(107,'Seiko','silver','2025-03-03 18:26:32.395075','This Seiko watch is powered by light, eliminating the need for battery replacements.',40,300,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/p/w/o/1-pr722155-1ybdn-saint-honore-paris-women-original-imah8bhsgnbpbdn2.jpeg?q=70',0,500,10,'Seiko Solar Powered Watch',13),(108,'Citizen','gold','2025-03-03 18:26:32.405727','Citizen\'s Eco-Drive technology harnesses the power of light to keep your watch running with precision.',38,2500,'https://encrypted-tbn2.gstatic.com/shopping?q=tbn:ANd9GcRmf52kWJ1cWQInfLPqUWgV7Lfc4n4dTLPrhSsjKMirYd0LaVn4pXL_cAhd6ZV0RHLplC6iFgGvm2Vi0Ax5tAIUKdjVEiraeFMGK5EwJMQb2jP38rv_ZFUmZw',0,4000,25,'Citizen Eco-Drive Watch',13),(109,'Swatch','red','2025-03-03 18:26:32.416278','Bright and bold, this Swatch watch is a statement piece for any casual outfit.',25,750,'https://rukminim2.flixcart.com/image/612/612/ksdjma80/watch/d/x/o/s700lhvvmd-dbd-strand-by-obaku-original-imag5yc9fqeddb3y.jpeg?q=70',0,1000,40,'Swatch Originals Gent Watch',13),(110,'Tissot','brown','2025-03-03 18:26:32.428095','Experience luxury with this Tissot watch, featuring a genuine leather strap and elegant design.',33,4000,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/m/b/r/-original-imah38ehkejeyjhy.jpeg?q=70',0,6000,5,'Tissot Luxury Leather Watch',13),(111,'Omega','blue','2025-03-03 18:26:32.440732','The Omega Seamaster is a symbol of prestige and performance, ideal for professional and casual settings.',30,3500,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/0/r/k/-original-imagr5tpzzxqhrky.jpeg?q=70',0,5000,8,'Omega Seamaster Professional',13),(112,'Rolex','silver','2025-03-03 18:26:32.456901','The Rolex Datejust is a timeless classic, combining elegance and functionality in a sleek design.',20,8000,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/j/e/6/-original-imah2knyxhqdz7s6.jpeg?q=70',0,10000,3,'Rolex Datejust',13),(113,'Michael Kors','rose gold','2025-03-03 18:26:32.469763','This Michael Kors watch features a slim runway design with a rose gold finish, perfect for a modern and stylish look.',40,150,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/v/o/d/1-mk5799-michael-kors-women-original-imagys6y48thcngh.jpeg?q=70',0,250,12,'Michael Kors Slim Runway Watch',13),(114,'Skagen','black','2025-03-03 18:26:32.479011','Skagen\'s minimalist mesh watch is a sleek and lightweight accessory, ideal for everyday wear.',40,900,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/s/y/v/-original-imagt7fh2etmfnzu.jpeg?q=70',0,1500,18,'Skagen Minimalist Mesh Watch',13),(115,'Anne Klein','gold','2025-03-03 18:26:32.489502','This Anne Klein watch features diamond accents and a gold-tone finish, adding a touch of glamour to any outfit.',40,120,'https://rukminim2.flixcart.com/image/612/612/kl2mljk0/watch/u/q/d/mk5798-michael-kors-original-imagya2fgp8fzmgr.jpeg?q=70',0,200,10,'Anne Klein Diamond-Accented Watch',13),(116,'Guess','pink','2025-03-03 18:26:32.498144','The Guess Connect Smartwatch combines style and functionality, offering smart features in a trendy pink design.',44,100,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/q/8/r/-original-imagt7fhrraxhgxw.jpeg?q=70',0,180,7,'Guess Connect Smartwatch',13),(117,'Diesel','black','2025-03-03 18:26:32.507990','This Diesel watch features an oversized chronograph design, making it a bold and fashionable statement piece.',43,200,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/g/i/1/1-ct-2041-black-carlington-women-original-imah3chzrmqezgge.jpeg?q=70',0,350,9,'Diesel Oversized Chronograph Watch',13),(118,'Emporio Armani','white','2025-03-03 18:26:32.518750','The Emporio Armani ceramic watch is a luxurious and durable timepiece, perfect for modern women.',40,300,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/c/c/4/1-amww538-joker-witch-women-original-imaggjugwkts8xxv.jpeg?q=70',0,500,6,'Emporio Armani Ceramic Watch',13),(119,'Tommy Hilfiger','blue','2025-03-03 18:26:32.529875','This Tommy Hilfiger sport watch is designed for active women, combining style and functionality.',41,1300,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/h/f/t/1-square-silver-tone-watch-stainless-steel-bracelet-blue-dial-original-imah5xyd7mddmt5n.jpeg?q=70',0,2200,4,'Tommy Hilfiger Sport Watch',13),(120,'Coach','brown','2025-03-03 18:26:32.540364','The Coach Signature watch features a classic brown leather strap and a timeless design.',40,180,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/g/h/m/1-jw8608-jainx-women-original-imah4ze4xxvergga.jpeg?q=70',0,300,8,'Coach Signature Watch',13),(121,'Kate Spade','rose gold','2025-03-03 18:26:32.552092','This Kate Spade watch features a playful bow design and a rose gold finish, perfect for adding a touch of fun to your outfit.',42,240,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/k/8/b/1-analog-wrist-watches-watches-for-women-s-girls-miss-ladies-original-imahycy8ymgpckcr.jpeg?q=70',0,340,10,'Kate Spade New York Bow Watch',13),(122,'Bulova','silver','2025-03-03 18:26:32.564598','The Bulova watch features crystal accents and a sleek silver design, making it a luxurious and elegant accessory.',45,220,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/o/y/q/-original-imagq9jfzryr2mzv.jpeg?q=70',0,400,7,'Bulova Crystal Accented Watch',13),(123,'Fossil','gold','2025-03-03 18:26:32.575327','The Fossil Jacqueline watch features a gold-tone finish and a minimalist design, perfect for everyday elegance.',39,410,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/7/z/o/1-bracelet-flower-pattern-rose-gold-white-daniel-jubile-girls-original-imah4ze3gq4ycdr5.jpeg?q=70',0,780,14,'Fossil Jacqueline Watch',13),(124,'Titan','black','2025-03-03 18:26:32.586687','The Casio Vintage Series watch combines retro style with modern functionality, making it a versatile accessory.',33,600,'https://rukminim2.flixcart.com/image/612/612/xif0q/watch/y/9/f/-original-imagta7ugkswugps.jpeg?q=70',0,900,22,'Titan Vintage Series Watch',13);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_seq`
--

DROP TABLE IF EXISTS `product_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_seq`
--

LOCK TABLES `product_seq` WRITE;
/*!40000 ALTER TABLE `product_seq` DISABLE KEYS */;
INSERT INTO `product_seq` VALUES (201);
/*!40000 ALTER TABLE `product_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_sizes`
--

DROP TABLE IF EXISTS `product_sizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_sizes` (
  `product_id` bigint NOT NULL,
  `in_stock` bit(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  KEY `FK4w69qsh5hd062xv3hqkpgpdpu` (`product_id`),
  CONSTRAINT `FK4w69qsh5hd062xv3hqkpgpdpu` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_sizes`
--

LOCK TABLES `product_sizes` WRITE;
/*!40000 ALTER TABLE `product_sizes` DISABLE KEYS */;
INSERT INTO `product_sizes` VALUES (1,_binary '','M',30),(1,_binary '','S',25),(1,_binary '','L',45),(2,_binary '','L',50),(2,_binary '','M',40),(2,_binary '','S',30),(3,_binary '','M',50),(3,_binary '','L',30),(3,_binary '','S',20),(4,_binary '','M',35),(4,_binary '','S',25),(4,_binary '','L',40),(5,_binary '','M',35),(5,_binary '','L',35),(5,_binary '','S',30),(6,_binary '','M',30),(6,_binary '','S',25),(6,_binary '','L',45),(7,_binary '','L',30),(7,_binary '','M',40),(7,_binary '','S',30),(8,_binary '','M',30),(8,_binary '','S',25),(8,_binary '','L',45),(9,_binary '','M',35),(9,_binary '','L',35),(9,_binary '','S',30),(10,_binary '','M',35),(10,_binary '','S',25),(10,_binary '','L',40),(11,_binary '','L',30),(11,_binary '','S',25),(11,_binary '','M',45),(12,_binary '','L',50),(12,_binary '','M',30),(12,_binary '','S',20),(13,_binary '','L',50),(13,_binary '','M',30),(13,_binary '','S',20),(14,_binary '','L',50),(14,_binary '','M',30),(14,_binary '','S',20),(15,_binary '','L',50),(15,_binary '','M',30),(15,_binary '','S',20),(16,_binary '','L',50),(16,_binary '','M',30),(16,_binary '','S',20),(17,_binary '','L',50),(17,_binary '','M',30),(17,_binary '','S',20),(18,_binary '','L',50),(18,_binary '','M',30),(18,_binary '','S',20),(19,_binary '','L',50),(19,_binary '','M',30),(19,_binary '','S',20),(20,_binary '','L',50),(20,_binary '','M',30),(20,_binary '','S',20),(21,_binary '','L',50),(21,_binary '','M',30),(21,_binary '','S',20),(22,_binary '','L',50),(22,_binary '','M',30),(22,_binary '','S',20),(23,_binary '','L',50),(23,_binary '','M',30),(23,_binary '','S',20),(24,_binary '','L',50),(24,_binary '','M',30),(24,_binary '','S',20),(25,_binary '','L',50),(25,_binary '','M',30),(25,_binary '','S',20),(26,_binary '','L',50),(26,_binary '','M',30),(26,_binary '','S',20),(27,_binary '','M',25),(27,_binary '','S',15),(27,_binary '','L',40),(28,_binary '','L',50),(28,_binary '','M',30),(28,_binary '','S',20),(29,_binary '','M',35),(29,_binary '','S',25),(29,_binary '','L',40),(30,_binary '','L',50),(30,_binary '','M',30),(30,_binary '','S',20),(31,_binary '','M',25),(31,_binary '','S',15),(31,_binary '','L',40),(32,_binary '','S',10),(32,_binary '','L',35),(32,_binary '','M',20),(33,_binary '','M',30),(33,_binary '','L',40),(33,_binary '','S',30),(34,_binary '','M',25),(34,_binary '','L',40),(34,_binary '','S',20),(35,_binary '','L',50),(35,_binary '','M',30),(35,_binary '','S',20),(36,_binary '','L',55),(36,_binary '','S',15),(36,_binary '','M',30),(37,_binary '','L',30),(37,_binary '','M',40),(37,_binary '','S',20),(38,_binary '','L',50),(38,_binary '','M',35),(38,_binary '','S',15),(39,_binary '','L',50),(39,_binary '','M',30),(39,_binary '','S',20),(40,_binary '','L',50),(40,_binary '','M',30),(40,_binary '','S',20),(41,_binary '','L',50),(41,_binary '','M',30),(41,_binary '','S',20),(42,_binary '','L',50),(42,_binary '','M',30),(42,_binary '','S',20),(43,_binary '','L',50),(43,_binary '','M',30),(43,_binary '','S',20),(44,_binary '','L',50),(44,_binary '','M',30),(44,_binary '','S',20),(45,_binary '','L',50),(45,_binary '','M',30),(45,_binary '','S',20),(46,_binary '','L',50),(46,_binary '','M',30),(46,_binary '','S',20),(47,_binary '','L',50),(47,_binary '','M',30),(47,_binary '','S',20),(48,_binary '','L',50),(48,_binary '','M',30),(48,_binary '','S',20),(49,_binary '','L',50),(49,_binary '','M',30),(49,_binary '','S',20),(50,_binary '','L',50),(50,_binary '','M',30),(50,_binary '','S',20),(51,_binary '','L',50),(51,_binary '','M',30),(51,_binary '','S',20),(52,_binary '','L',50),(52,_binary '','M',30),(52,_binary '','S',20),(53,_binary '','S',15),(53,_binary '','M',40),(53,_binary '','L',45),(54,_binary '','S',25),(54,_binary '','M',40),(54,_binary '','L',35),(55,_binary '','L',50),(55,_binary '','M',30),(55,_binary '','S',20),(56,_binary '','L',50),(56,_binary '','M',30),(56,_binary '','S',20),(57,_binary '','L',50),(57,_binary '','M',30),(57,_binary '','S',20),(58,_binary '','L',50),(58,_binary '','M',30),(58,_binary '','S',20),(59,_binary '','L',50),(59,_binary '','M',30),(59,_binary '','S',20),(60,_binary '','L',50),(60,_binary '','M',30),(60,_binary '','S',20),(61,_binary '','L',50),(61,_binary '','M',30),(61,_binary '','S',20),(62,_binary '','L',50),(62,_binary '','M',30),(62,_binary '','S',20),(63,_binary '','L',50),(63,_binary '','M',30),(63,_binary '','S',20),(64,_binary '','M',35),(64,_binary '','S',25),(64,_binary '','L',40),(65,_binary '','L',50),(65,_binary '','M',30),(65,_binary '','S',20),(66,_binary '','M',50),(66,_binary '','L',20),(66,_binary '','S',30),(67,_binary '','M',25),(67,_binary '','S',15),(67,_binary '','L',60),(68,_binary '','L',50),(68,_binary '','M',30),(68,_binary '','S',20),(69,_binary '','L',30),(69,_binary '','M',40),(69,_binary '','S',30),(70,_binary '','L',25),(70,_binary '','M',50),(70,_binary '','S',25),(71,_binary '','M',25),(71,_binary '','S',15),(71,_binary '','L',60),(72,_binary '','L',30),(72,_binary '','M',40),(72,_binary '','S',30),(73,_binary '','L',50),(73,_binary '','M',30),(73,_binary '','S',20),(74,_binary '','L',50),(74,_binary '','M',30),(74,_binary '','S',20),(75,_binary '','L',50),(75,_binary '','M',30),(75,_binary '','S',20),(76,_binary '','L',50),(76,_binary '','M',30),(76,_binary '','S',20),(77,_binary '','L',50),(77,_binary '','M',30),(77,_binary '','S',20),(78,_binary '','L',50),(78,_binary '','M',30),(78,_binary '','S',20),(79,_binary '','L',50),(79,_binary '','M',30),(79,_binary '','S',20),(80,_binary '','L',50),(80,_binary '','M',35),(80,_binary '','S',25),(81,_binary '','L',50),(81,_binary '','M',40),(81,_binary '','S',30),(82,_binary '','L',50),(82,_binary '','M',40),(82,_binary '','S',30),(83,_binary '','L',50),(83,_binary '','M',35),(83,_binary '','S',20),(84,_binary '','L',50),(84,_binary '','M',35),(84,_binary '','S',25),(85,_binary '','L',50),(85,_binary '','M',40),(85,_binary '','S',20),(86,_binary '','L',50),(86,_binary '','M',30),(86,_binary '','S',25),(87,_binary '','L',50),(87,_binary '','M',30),(87,_binary '','S',25),(88,_binary '','L',50),(88,_binary '','M',35),(88,_binary '','S',25),(89,_binary '','L',50),(89,_binary '','M',35),(89,_binary '','S',20),(90,_binary '','L',50),(90,_binary '','M',40),(90,_binary '','S',30),(91,_binary '','L',50),(91,_binary '','M',30),(91,_binary '','S',20),(92,_binary '','L',50),(92,_binary '','M',30),(92,_binary '','S',20),(93,_binary '','L',50),(93,_binary '','M',30),(93,_binary '','S',20),(94,_binary '','L',50),(94,_binary '','M',30),(94,_binary '','S',20),(95,_binary '','L',50),(95,_binary '','M',30),(95,_binary '','S',20),(96,_binary '','L',50),(96,_binary '','M',30),(96,_binary '','S',20),(97,_binary '','L',50),(97,_binary '','M',30),(97,_binary '','S',20),(98,_binary '','L',50),(98,_binary '','M',30),(98,_binary '','S',20),(99,_binary '','L',50),(99,_binary '','M',30),(99,_binary '','S',20),(100,_binary '','L',50),(100,_binary '','M',30),(100,_binary '','S',20),(101,_binary '','L',50),(101,_binary '','M',30),(101,_binary '','S',20),(102,_binary '','L',50),(102,_binary '','M',30),(102,_binary '','S',20),(103,_binary '','L',50),(103,_binary '','M',30),(103,_binary '','S',20),(104,_binary '','Round',20),(105,_binary '','Round',15),(106,_binary '','Round',30),(107,_binary '','Rectangle',10),(108,_binary '','Rectangle',25),(109,_binary '','Round',40),(110,_binary '','Square',5),(111,_binary '','Square',8),(112,_binary '','Square',3),(113,_binary '','Round',12),(114,_binary '','Round',18),(115,_binary '','Round',10),(116,_binary '','Rectangle',7),(117,_binary '','Rectangle',9),(118,_binary '','Rectangle',6),(119,_binary '','Square',4),(120,_binary '','Square',8),(121,_binary '','Square',10),(122,_binary '','Square',7),(123,_binary '','Round',14),(124,_binary '','Round',22);
/*!40000 ALTER TABLE `product_sizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rating`
--

DROP TABLE IF EXISTS `rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rating` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `rating` double DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKlkuwie0au2dru36asng9nywmh` (`product_id`),
  KEY `FKf68lgbsbxl310n0jifwpfqgfh` (`user_id`),
  CONSTRAINT `FKf68lgbsbxl310n0jifwpfqgfh` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKlkuwie0au2dru36asng9nywmh` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rating`
--

LOCK TABLES `rating` WRITE;
/*!40000 ALTER TABLE `rating` DISABLE KEYS */;
/*!40000 ALTER TABLE `rating` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `review` varchar(255) DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKiyof1sindb9qiqr9o8npj8klt` (`product_id`),
  KEY `FK6cpw2nlklblpvc7hyt7ko6v3e` (`user_id`),
  CONSTRAINT `FK6cpw2nlklblpvc7hyt7ko6v3e` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKiyof1sindb9qiqr9o8npj8klt` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review_seq`
--

DROP TABLE IF EXISTS `review_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_seq`
--

LOCK TABLES `review_seq` WRITE;
/*!40000 ALTER TABLE `review_seq` DISABLE KEYS */;
INSERT INTO `review_seq` VALUES (1);
/*!40000 ALTER TABLE `review_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,'admin@gmail.com','admin','',NULL,'$2a$10$fZFPAjJ9RM8KfBeiGhxGGuviTXSSKrGPXETUyPmvYLRCjHp1iJ5Aq','ROLE_ADMIN'),(2,NULL,'customer1@gmail.com','customer','1',NULL,'$2a$10$XMlSpTGaMg0TtGULmkihPeF1eT5IcSUFLTrOCKPpe5t4bx/9XSzDu','ROLE_CUSTOMER');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-03 18:31:21
