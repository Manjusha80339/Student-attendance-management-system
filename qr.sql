/*
SQLyog Community v12.4.3 (32 bit)
MySQL - 5.5.29 : Database - qr
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`qr` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `qr`;

/*Table structure for table `admin` */

DROP TABLE IF EXISTS `admin`;

CREATE TABLE `admin` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `pass` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `admin` */

insert  into `admin`(`id`,`name`,`pass`) values 
(1,'admin','admin');

/*Table structure for table `attendance` */

DROP TABLE IF EXISTS `attendance`;

CREATE TABLE `attendance` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `s_reg` varchar(100) DEFAULT NULL,
  `s_name` varchar(100) DEFAULT NULL,
  `s_ip` varchar(100) DEFAULT NULL,
  `time` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT 'present',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `attendance` */

insert  into `attendance`(`id`,`s_reg`,`s_name`,`s_ip`,`time`,`date`,`status`) values 
(1,'dinesh','002','192.168.1.2','07:47 PM','09 Apr 2018','present'),
(2,'Bhuvana','003','192.168.1.25','07:52 PM','09 Apr 2018','present'),
(3,'Bhuvana','003','192.168.1.25','07:52 PM','09 Apr 2018','present'),
(4,'dinesh','002','192.168.1.2','01:04 PM','11 Apr 2018','present'),
(5,'sadhan','005','10.143.228.247','01:19 PM','11 Apr 2018','present');

/*Table structure for table `register` */

DROP TABLE IF EXISTS `register`;

CREATE TABLE `register` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE latin1_bin DEFAULT NULL,
  `pass` varchar(100) COLLATE latin1_bin DEFAULT NULL,
  `mobile` varchar(100) COLLATE latin1_bin DEFAULT NULL,
  `email` varchar(100) COLLATE latin1_bin DEFAULT NULL,
  `address` varchar(100) COLLATE latin1_bin DEFAULT NULL,
  `dob` varchar(100) COLLATE latin1_bin DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

/*Data for the table `register` */

insert  into `register`(`id`,`name`,`pass`,`mobile`,`email`,`address`,`dob`) values 
(1,'david','david','9940934119','dinesh@gmail.com','Chennai','01/05/1992'),
(2,'Dinesh','dinewsh','9940934119','dinesh@gmail.com','Chennai','01/05/1992');

/*Table structure for table `students_details` */

DROP TABLE IF EXISTS `students_details`;

CREATE TABLE `students_details` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) DEFAULT NULL,
  `reg` varchar(100) DEFAULT NULL,
  `ip` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `students_details` */

insert  into `students_details`(`id`,`username`,`reg`,`ip`) values 
(2,'david','001','192.168.1.19'),
(3,'dinesh','002','192.168.1.2'),
(4,'Bhuvana','003','192.168.1.25'),
(5,'sadhan m','005','10.143.228.247');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
