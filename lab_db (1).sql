-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308
-- Generation Time: 14 مايو 2026 الساعة 11:04
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;



CREATE TABLE `category` (
  `category` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `category` (`category`) VALUES
(0);


CREATE TABLE `certificates` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `cert_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



INSERT INTO `certificates` (`id`, `title`, `description`, `cert_url`) VALUES
(1, 'Infographic Design Bootcamp', 'Learned how to design infographic visuals and simplify information through professional design tools.', 'https://drive.google.com/file/d/1GLzJfHUDKylINrQ3uX5mXljTUJwOq6GT/view'),
(2, 'Software Engineering Principles', 'Covered the software development lifecycle, requirements engineering, models, and quality assurance concepts.', 'https://drive.google.com/file/d/1CB14CgSm2iUdLzQRJ7j1rbZ4aHav4U6A/view'),
(3, 'Sustainable Business Ventures', 'Learned how to plan, execute, and manage sustainable business projects with a focus on long-term viability.', 'https://certificate.edapp.com/6580b692e0fb4f000c82217f/courses/675110033e19f33fe7e5d809/Abdulaziz%20Omar-2025-05-05T07%3A37%3A02.pdf'),
(4, 'IBM Data Fundamentals', 'Gained foundational knowledge about data types, storage architectures, and basic data handling techniques.', 'https://drive.google.com/file/d/1kowL8z0bpVb733P6abynWOK5fy3Rsemx/view'),
(5, 'Python Programming Basics', 'Mastered Python programming fundamentals including variables, loops, data structures, and simple algorithms.', 'https://drive.google.com/file/d/1lsXus19NQYi7f3oOQbOJMO0dNJHfi7fx/view'),
(6, 'Introduction to Cybersecurity', 'Comprehensive overview of cybersecurity basics, common attack vectors, and modern protection methods.', 'https://drive.google.com/file/d/1eJZeX_2_64gbqYNHqI4c2mFzLyB4sA-2/view');



CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `messages` (`id`, `name`, `email`, `message`, `created_at`) VALUES
(1, 'Abdulaziz', 'azizom555723@gmail.com', 'هلا', '2026-05-14 08:24:12'),
(2, 'Abdulaziz', 'azizom555723@gmail.com', '10', '2026-05-14 08:28:00');


CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `projects` (`id`, `title`, `description`, `image_url`) VALUES
(3, '  University Parking System ', 'Smart system for managing university parking and organizing entry and exit.', 'https://drive.google.com/file/d/1pDr6VeaMehWzcP6_zqdIXD2eAO4_op_5/view'),
(4, 'Software Ethics', 'A research project explaining the importance of ethics in software development.', 'https://drive.google.com/file/d/1OV6H5_J0xMEwww5CInkB5Ua8hX7mbYJF/view'),
(5, 'Performance & Scalability', 'A study on how to design streaming platforms that support millions of users.', 'https://drive.google.com/file/d/1kkn7i5-egESHGJD9x34kRsscA3bMPhf0/view'),
(6, 'Electronic Library System', 'A Java-based system for managing books, borrowing, and searching efficiently.', 'https://drive.google.com/file/d/19AHZ64wLFMrnyQumYhO2cOwQ3kqw2aqU/view'),
(7, 'User Experience Design', 'UX design for an application interface focusing on usability and clarity.', 'https://drive.google.com/file/d/1dzkxvCI4eR9qlDi7eu5P0tU3UZ1vpuhT/view'),
(8, 'R Programming Language', 'Data analysis and statistical operations using R programming.', 'https://drive.google.com/file/d/1G81hfaSla5OnzxKiY_ivuAImdfZpVpKK/view'),
(9, 'Smart Health & Fitness Tracker', 'A health tracking app that displays steps, calories, and daily activities.', 'https://docs.google.com/document/d/1YwtPPg7zWsmxnI0IkEPfAbZfapyK3oS1/edit?pli=1'),
(10, 'ProjectFlow System', 'A system that helps teams organize tasks, track progress, and manage projects.', 'https://scrupulous-project-flow-app.base44.app/');



CREATE TABLE `skills` (
  `id` int(11) NOT NULL,
  `skill_name` varchar(50) NOT NULL,
  `category` varchar(50) DEFAULT 'tech'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `skills` (`id`, `skill_name`, `category`) VALUES
(1, 'HTML', 'tech'),
(2, 'CSS', 'tech'),
(3, 'JavaScript', 'tech'),
(4, 'PHP', 'tech'),
(5, 'MySQL', 'tech'),
(7, 'Problem Solving', 'soft'),
(8, 'Teamwork', 'soft'),
(9, 'Time Management', 'soft'),
(10, 'Communication', 'soft'),
(11, 'HTML', 'tech'),
(12, 'CSS', 'tech'),
(13, 'JavaScript', 'tech'),
(14, 'PHP', 'tech'),
(15, 'MySQL', 'tech'),
(16, 'Problem Solving', 'soft'),
(17, 'Teamwork', 'soft'),
(18, 'Time Management', 'soft'),
(19, 'Communication', 'soft');


ALTER TABLE `certificates`
  ADD PRIMARY KEY (`id`);


ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);


ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`);


ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`);


ALTER TABLE `certificates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;


ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;


ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;


ALTER TABLE `skills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
