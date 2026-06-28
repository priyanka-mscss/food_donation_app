-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.1.53-community


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema food_donate
--

CREATE DATABASE IF NOT EXISTS food_donate;
USE food_donate;

--
-- Definition of table `aa`
--

DROP TABLE IF EXISTS `aa`;
CREATE TABLE `aa` (
  `sample` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `date` datetime NOT NULL,
  PRIMARY KEY (`sample`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `aa`
--

/*!40000 ALTER TABLE `aa` DISABLE KEYS */;
/*!40000 ALTER TABLE `aa` ENABLE KEYS */;


--
-- Definition of table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `Aid` int(11) NOT NULL AUTO_INCREMENT,
  `name` text NOT NULL,
  `email` varchar(60) DEFAULT NULL,
  `password` text NOT NULL,
  `location` text NOT NULL,
  `address` text NOT NULL,
  PRIMARY KEY (`Aid`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` (`Aid`,`name`,`email`,`password`,`location`,`address`) VALUES 
 (3,'priyanka','priyanka@gmail.com','$2y$10$4LK0/uie7Cx1H0UmvPIxp.9Hv1366v4KYcTA2tv2mIppV6552s1UG','coimbatore','Coimbatore');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;


--
-- Definition of table `delivery_persons`
--

DROP TABLE IF EXISTS `delivery_persons`;
CREATE TABLE `delivery_persons` (
  `Did` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `city` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Did`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `delivery_persons`
--

/*!40000 ALTER TABLE `delivery_persons` DISABLE KEYS */;
INSERT INTO `delivery_persons` (`Did`,`name`,`email`,`password`,`city`) VALUES 
 (5,'deva','deva@gmail.com','$2y$10$oEYPTYBbh9oTifEelWr3A.i2RfeceKhd3FpxquASi5jAYTM70Br.m','coimbatore');
/*!40000 ALTER TABLE `delivery_persons` ENABLE KEYS */;


--
-- Definition of table `food_donations`
--

DROP TABLE IF EXISTS `food_donations`;
CREATE TABLE `food_donations` (
  `Fid` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `email` varchar(60) NOT NULL,
  `food` varchar(50) NOT NULL,
  `type` text NOT NULL,
  `category` text NOT NULL,
  `quantity` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `address` text NOT NULL,
  `location` varchar(50) NOT NULL,
  `phoneno` varchar(25) NOT NULL,
  `assigned_to` int(11) DEFAULT NULL,
  `delivery_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`Fid`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `food_donations`
--

/*!40000 ALTER TABLE `food_donations` DISABLE KEYS */;
INSERT INTO `food_donations` (`Fid`,`name`,`email`,`food`,`type`,`category`,`quantity`,`date`,`address`,`location`,`phoneno`,`assigned_to`,`delivery_by`) VALUES 
 (26,'senthil','senthil@gmail.com','meals','veg','cooked-food','20','2025-08-11 09:12:43','coimbatore','coimbatore','8754060431',3,5),
 (27,'senthil','senthil@gmail.com','meals','veg','cooked-food','30','2025-08-11 09:41:28','coimbatore','coimbatore','8754060431',NULL,NULL);
/*!40000 ALTER TABLE `food_donations` ENABLE KEYS */;


--
-- Definition of table `login`
--

DROP TABLE IF EXISTS `login`;
CREATE TABLE `login` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text NOT NULL,
  `email` varchar(60) NOT NULL,
  `password` text NOT NULL,
  `gender` text NOT NULL,
  PRIMARY KEY (`email`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `login`
--

/*!40000 ALTER TABLE `login` DISABLE KEYS */;
INSERT INTO `login` (`id`,`name`,`email`,`password`,`gender`) VALUES 
 (17,'senthil','senthil@gmail.com','$2y$10$m.pFfQodsCNfFaAZuxKoteMpPAccE2OfjXMfqntByWrbfGK8itju6','male');
/*!40000 ALTER TABLE `login` ENABLE KEYS */;


--
-- Definition of table `user_feedback`
--

DROP TABLE IF EXISTS `user_feedback`;
CREATE TABLE `user_feedback` (
  `feedback_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `message` text,
  PRIMARY KEY (`feedback_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user_feedback`
--

/*!40000 ALTER TABLE `user_feedback` DISABLE KEYS */;
INSERT INTO `user_feedback` (`feedback_id`,`name`,`email`,`message`) VALUES 
 (1,'prabha','prabha@example.com','I really enjoyed using your product!');
/*!40000 ALTER TABLE `user_feedback` ENABLE KEYS */;




/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
