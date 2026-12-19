
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;
SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '67a44084-ed62-11f1-ae12-fdfcf8e48d18:1-62';
DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` varchar(50) NOT NULL,
  `customer_unique_id` varchar(50) DEFAULT NULL,
  `customer_zip_code_prefix` int DEFAULT NULL,
  `customer_city` varchar(100) DEFAULT NULL,
  `customer_state` char(2) DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `geolocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `geolocation` (
  `geolocation_id` bigint NOT NULL AUTO_INCREMENT,
  `geolocation_zip_code_prefix` int DEFAULT NULL,
  `geolocation_lat` decimal(30,25) DEFAULT NULL,
  `geolocation_lng` decimal(30,25) DEFAULT NULL,
  `geolocation_city` varchar(100) DEFAULT NULL,
  `geolocation_state` char(2) DEFAULT NULL,
  PRIMARY KEY (`geolocation_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1000164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_id` varchar(50) NOT NULL,
  `order_item_id` int NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `seller_id` varchar(50) NOT NULL,
  `shipping_limit_date` datetime DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `freight_value` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_id`,`order_item_id`),
  KEY `fk_items_products` (`product_id`),
  KEY `fk_items_sellers` (`seller_id`),
  CONSTRAINT `fk_items_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `fk_items_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `fk_items_sellers` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`seller_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `order_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_payments` (
  `order_id` varchar(50) NOT NULL,
  `payment_sequential` int NOT NULL,
  `payment_type` varchar(30) DEFAULT NULL,
  `payment_installments` int DEFAULT NULL,
  `payment_value` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_id`,`payment_sequential`),
  CONSTRAINT `fk_payments_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `order_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_reviews` (
  `review_row_id` bigint NOT NULL AUTO_INCREMENT,
  `review_id` varchar(50) DEFAULT NULL,
  `order_id` varchar(50) NOT NULL,
  `review_score` int DEFAULT NULL,
  `review_comment_title` text,
  `review_comment_message` text,
  `review_creation_date` datetime DEFAULT NULL,
  `review_answer_timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`review_row_id`),
  KEY `idx_review_id` (`review_id`),
  KEY `idx_review_order_id` (`order_id`),
  CONSTRAINT `fk_order_reviews_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=131071 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `order_reviews_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_reviews_backup` (
  `review_id` varchar(50) NOT NULL,
  `order_id` varchar(50) NOT NULL,
  `review_score` int DEFAULT NULL,
  `review_comment_title` text,
  `review_comment_message` text,
  `review_creation_date` datetime DEFAULT NULL,
  `review_answer_timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `fk_reviews_orders` (`order_id`),
  CONSTRAINT `fk_reviews_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `order_reviews_staging`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_reviews_staging` (
  `source_row_id` bigint NOT NULL AUTO_INCREMENT,
  `review_id` varchar(50) DEFAULT NULL,
  `order_id` varchar(50) DEFAULT NULL,
  `review_score` int DEFAULT NULL,
  `review_comment_title` text,
  `review_comment_message` text,
  `review_creation_date` datetime DEFAULT NULL,
  `review_answer_timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`source_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=99224 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `order_reviews_test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_reviews_test` (
  `source_row_id` bigint NOT NULL AUTO_INCREMENT,
  `review_id` varchar(50) DEFAULT NULL,
  `order_id` varchar(50) DEFAULT NULL,
  `review_score` int DEFAULT NULL,
  `review_comment_title` text,
  `review_comment_message` text,
  `review_creation_date` datetime DEFAULT NULL,
  `review_answer_timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`source_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=99225 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` varchar(50) NOT NULL,
  `customer_id` varchar(50) NOT NULL,
  `order_status` varchar(30) DEFAULT NULL,
  `order_purchase_timestamp` datetime DEFAULT NULL,
  `order_approved_at` datetime DEFAULT NULL,
  `order_delivered_carrier_date` datetime DEFAULT NULL,
  `order_delivered_customer_date` datetime DEFAULT NULL,
  `order_estimated_delivery_date` datetime DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_customers` (`customer_id`),
  CONSTRAINT `fk_orders_customers` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `product_category_translation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_category_translation` (
  `product_category_name` varchar(100) NOT NULL,
  `product_category_name_english` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`product_category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` varchar(50) NOT NULL,
  `product_category_name` varchar(100) DEFAULT NULL,
  `product_name_length` int DEFAULT NULL,
  `product_description_length` int DEFAULT NULL,
  `product_photos_qty` int DEFAULT NULL,
  `product_weight_g` int DEFAULT NULL,
  `product_length_cm` int DEFAULT NULL,
  `product_height_cm` int DEFAULT NULL,
  `product_width_cm` int DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sellers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sellers` (
  `seller_id` varchar(50) NOT NULL,
  `seller_zip_code_prefix` int DEFAULT NULL,
  `seller_city` varchar(100) DEFAULT NULL,
  `seller_state` char(2) DEFAULT NULL,
  PRIMARY KEY (`seller_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `vw_category_performance`;
/*!50001 DROP VIEW IF EXISTS `vw_category_performance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_category_performance` AS SELECT 
 1 AS `product_category`,
 1 AS `total_orders`,
 1 AS `total_revenue`,
 1 AS `total_freight`,
 1 AS `revenue_contribution_percentage`*/;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `vw_customer_purchase_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_customer_purchase_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_customer_purchase_summary` AS SELECT 
 1 AS `customer_unique_id`,
 1 AS `customer_city`,
 1 AS `customer_state`,
 1 AS `total_orders`,
 1 AS `total_product_revenue`,
 1 AS `average_item_value`,
 1 AS `last_purchase_date`*/;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `vw_customer_rfm_segments`;
/*!50001 DROP VIEW IF EXISTS `vw_customer_rfm_segments`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_customer_rfm_segments` AS SELECT 
 1 AS `customer_unique_id`,
 1 AS `recency_days`,
 1 AS `frequency`,
 1 AS `monetary_value`,
 1 AS `r_score`,
 1 AS `f_score`,
 1 AS `m_score`,
 1 AS `customer_segment`*/;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `vw_delivery_performance`;
/*!50001 DROP VIEW IF EXISTS `vw_delivery_performance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_delivery_performance` AS SELECT 
 1 AS `order_status`,
 1 AS `total_orders`,
 1 AS `average_delivery_days`,
 1 AS `average_days_before_estimated_date`*/;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `vw_monthly_sales_performance`;
/*!50001 DROP VIEW IF EXISTS `vw_monthly_sales_performance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_monthly_sales_performance` AS SELECT 
 1 AS `sales_month`,
 1 AS `monthly_revenue`,
 1 AS `previous_month_revenue`,
 1 AS `revenue_change`,
 1 AS `growth_percentage`*/;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `vw_payment_performance`;
/*!50001 DROP VIEW IF EXISTS `vw_payment_performance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_payment_performance` AS SELECT 
 1 AS `payment_type`,
 1 AS `total_transactions`,
 1 AS `total_orders`,
 1 AS `total_payment_value`,
 1 AS `average_payment_value`,
 1 AS `payment_contribution_percentage`*/;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `vw_seller_performance`;
/*!50001 DROP VIEW IF EXISTS `vw_seller_performance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_seller_performance` AS SELECT 
 1 AS `seller_id`,
 1 AS `seller_city`,
 1 AS `seller_state`,
 1 AS `total_orders`,
 1 AS `unique_products_sold`,
 1 AS `total_revenue`,
 1 AS `total_freight`*/;
SET character_set_client = @saved_cs_client;
/*!50001 DROP VIEW IF EXISTS `vw_category_performance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_category_performance` AS with `category_sales` as (select coalesce(`pct`.`product_category_name_english`,`p`.`product_category_name`,'Uncategorized') AS `product_category`,count(distinct `o`.`order_id`) AS `total_orders`,sum(`oi`.`price`) AS `total_revenue`,sum(`oi`.`freight_value`) AS `total_freight` from (((`orders` `o` join `order_items` `oi` on((`o`.`order_id` = `oi`.`order_id`))) join `products` `p` on((`oi`.`product_id` = `p`.`product_id`))) left join `product_category_translation` `pct` on((`p`.`product_category_name` = `pct`.`product_category_name`))) where (`o`.`order_status` = 'delivered') group by `product_category`) select `category_sales`.`product_category` AS `product_category`,`category_sales`.`total_orders` AS `total_orders`,round(`category_sales`.`total_revenue`,2) AS `total_revenue`,round(`category_sales`.`total_freight`,2) AS `total_freight`,round(((`category_sales`.`total_revenue` * 100.0) / sum(`category_sales`.`total_revenue`) OVER () ),2) AS `revenue_contribution_percentage` from `category_sales` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `vw_customer_purchase_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_customer_purchase_summary` AS select `c`.`customer_unique_id` AS `customer_unique_id`,`c`.`customer_city` AS `customer_city`,`c`.`customer_state` AS `customer_state`,count(distinct `o`.`order_id`) AS `total_orders`,round(sum(`oi`.`price`),2) AS `total_product_revenue`,round(avg(`oi`.`price`),2) AS `average_item_value`,max(`o`.`order_purchase_timestamp`) AS `last_purchase_date` from ((`customers` `c` join `orders` `o` on((`c`.`customer_id` = `o`.`customer_id`))) join `order_items` `oi` on((`o`.`order_id` = `oi`.`order_id`))) where (`o`.`order_status` = 'delivered') group by `c`.`customer_unique_id`,`c`.`customer_city`,`c`.`customer_state` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `vw_customer_rfm_segments`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_customer_rfm_segments` AS with `order_values` as (select `o`.`order_id` AS `order_id`,`c`.`customer_unique_id` AS `customer_unique_id`,`o`.`order_purchase_timestamp` AS `order_purchase_timestamp`,sum(`oi`.`price`) AS `order_product_sales` from ((`orders` `o` join `customers` `c` on((`o`.`customer_id` = `c`.`customer_id`))) join `order_items` `oi` on((`o`.`order_id` = `oi`.`order_id`))) where (`o`.`order_status` = 'delivered') group by `o`.`order_id`,`c`.`customer_unique_id`,`o`.`order_purchase_timestamp`), `rfm` as (select `order_values`.`customer_unique_id` AS `customer_unique_id`,(to_days((select max(`order_values`.`order_purchase_timestamp`) from `order_values`)) - to_days(max(`order_values`.`order_purchase_timestamp`))) AS `recency_days`,count(distinct `order_values`.`order_id`) AS `frequency`,sum(`order_values`.`order_product_sales`) AS `monetary_value` from `order_values` group by `order_values`.`customer_unique_id`), `rfm_scores` as (select `rfm`.`customer_unique_id` AS `customer_unique_id`,`rfm`.`recency_days` AS `recency_days`,`rfm`.`frequency` AS `frequency`,`rfm`.`monetary_value` AS `monetary_value`,(6 - ntile(5) OVER (ORDER BY `rfm`.`recency_days` ) ) AS `r_score`,ntile(5) OVER (ORDER BY `rfm`.`frequency` )  AS `f_score`,ntile(5) OVER (ORDER BY `rfm`.`monetary_value` )  AS `m_score` from `rfm`) select `rfm_scores`.`customer_unique_id` AS `customer_unique_id`,`rfm_scores`.`recency_days` AS `recency_days`,`rfm_scores`.`frequency` AS `frequency`,round(`rfm_scores`.`monetary_value`,2) AS `monetary_value`,`rfm_scores`.`r_score` AS `r_score`,`rfm_scores`.`f_score` AS `f_score`,`rfm_scores`.`m_score` AS `m_score`,(case when ((`rfm_scores`.`r_score` >= 4) and (`rfm_scores`.`f_score` >= 4)) then 'Champions' when ((`rfm_scores`.`r_score` >= 3) and (`rfm_scores`.`f_score` >= 4)) then 'Loyal Customers' when ((`rfm_scores`.`r_score` >= 4) and (`rfm_scores`.`f_score` <= 2)) then 'Recent Customers' when ((`rfm_scores`.`r_score` <= 2) and (`rfm_scores`.`f_score` >= 3)) then 'At Risk' when ((`rfm_scores`.`r_score` <= 2) and (`rfm_scores`.`f_score` <= 2)) then 'Hibernating' else 'Potential Loyalists' end) AS `customer_segment` from `rfm_scores` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `vw_delivery_performance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_delivery_performance` AS select `orders`.`order_status` AS `order_status`,count(0) AS `total_orders`,round(avg((to_days(`orders`.`order_delivered_customer_date`) - to_days(`orders`.`order_purchase_timestamp`))),2) AS `average_delivery_days`,round(avg((to_days(`orders`.`order_estimated_delivery_date`) - to_days(`orders`.`order_delivered_customer_date`))),2) AS `average_days_before_estimated_date` from `orders` where (`orders`.`order_status` = 'delivered') group by `orders`.`order_status` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `vw_monthly_sales_performance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_monthly_sales_performance` AS with `monthly_sales` as (select str_to_date(date_format(`o`.`order_purchase_timestamp`,'%Y-%m-01'),'%Y-%m-%d') AS `sales_month`,sum(`oi`.`price`) AS `monthly_revenue` from (`orders` `o` join `order_items` `oi` on((`o`.`order_id` = `oi`.`order_id`))) where (`o`.`order_status` = 'delivered') group by `sales_month`) select `current_month`.`sales_month` AS `sales_month`,round(`current_month`.`monthly_revenue`,2) AS `monthly_revenue`,round(`previous_month`.`monthly_revenue`,2) AS `previous_month_revenue`,round((`current_month`.`monthly_revenue` - `previous_month`.`monthly_revenue`),2) AS `revenue_change`,round((((`current_month`.`monthly_revenue` - `previous_month`.`monthly_revenue`) / nullif(`previous_month`.`monthly_revenue`,0)) * 100),2) AS `growth_percentage` from (`monthly_sales` `current_month` left join `monthly_sales` `previous_month` on((`previous_month`.`sales_month` = (`current_month`.`sales_month` - interval 1 month)))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `vw_payment_performance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_payment_performance` AS select `op`.`payment_type` AS `payment_type`,count(0) AS `total_transactions`,count(distinct `op`.`order_id`) AS `total_orders`,round(sum(`op`.`payment_value`),2) AS `total_payment_value`,round(avg(`op`.`payment_value`),2) AS `average_payment_value`,round(((sum(`op`.`payment_value`) * 100.0) / sum(sum(`op`.`payment_value`)) OVER () ),2) AS `payment_contribution_percentage` from (`order_payments` `op` join `orders` `o` on((`op`.`order_id` = `o`.`order_id`))) where (`o`.`order_status` = 'delivered') group by `op`.`payment_type` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `vw_seller_performance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_seller_performance` AS select `s`.`seller_id` AS `seller_id`,`s`.`seller_city` AS `seller_city`,`s`.`seller_state` AS `seller_state`,count(distinct `o`.`order_id`) AS `total_orders`,count(distinct `oi`.`product_id`) AS `unique_products_sold`,round(sum(`oi`.`price`),2) AS `total_revenue`,round(sum(`oi`.`freight_value`),2) AS `total_freight` from ((`sellers` `s` join `order_items` `oi` on((`s`.`seller_id` = `oi`.`seller_id`))) join `orders` `o` on((`oi`.`order_id` = `o`.`order_id`))) where (`o`.`order_status` = 'delivered') group by `s`.`seller_id`,`s`.`seller_city`,`s`.`seller_state` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

