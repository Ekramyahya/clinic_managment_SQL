-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 07, 2026 at 02:55 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `clinin_managment`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `Appointment_ID` int(11) NOT NULL,
  `Patient_ID` int(11) NOT NULL,
  `Doctor_ID` int(11) NOT NULL,
  `Appointment_Date` date NOT NULL,
  `Appointment_Time` time NOT NULL,
  `Status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`Appointment_ID`, `Patient_ID`, `Doctor_ID`, `Appointment_Date`, `Appointment_Time`, `Status`) VALUES
(1, 1, 2, '2026-10-01', '09:00:00', 'Completed'),
(2, 2, 1, '2026-10-02', '10:00:00', 'Completed'),
(3, 3, 4, '2026-10-03', '11:00:00', 'Completed'),
(4, 4, 3, '2026-10-04', '12:00:00', 'Cancelled'),
(5, 5, 5, '2026-10-05', '09:30:00', 'Completed'),
(6, 6, 6, '2026-10-06', '10:30:00', 'Scheduled'),
(7, 7, 7, '2026-10-07', '11:30:00', 'Completed'),
(8, 8, 8, '2026-10-08', '12:30:00', 'Scheduled'),
(9, 9, 9, '2026-10-09', '13:00:00', 'Completed'),
(10, 10, 10, '2026-10-10', '14:00:00', 'Scheduled'),
(11, 1, 1, '2026-10-11', '09:00:00', 'Completed'),
(12, 2, 2, '2026-10-12', '10:00:00', 'Cancelled');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `Doctor_ID` int(11) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Specialty` varchar(100) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`Doctor_ID`, `First_Name`, `Last_Name`, `Specialty`, `Phone`, `Email`) VALUES
(1, 'Ali', 'Hassan', 'General Medicine', '0551111111', 'ali.doctor@gmail.com'),
(2, 'Mona', 'Ahmed', 'Dermatology', '0552222222', 'mona.doctor@gmail.com'),
(3, 'fawziah', 'gharib', 'Dentistry', '0553333333', 'fawziah.doctor@gmail.com'),
(4, 'Ekram', 'Yahya', 'Pediatrics', '0554444444', 'ekram.doctor@gmail.com'),
(5, 'Fahad', 'Ali', 'Cardiology', '0555555555', 'fahad.doctor@gmail.com'),
(6, 'Rana', 'Faisal', 'Ophthalmology', '0556666666', 'rana.doctor@gmail.com'),
(7, 'Esmaeel', 'Khalid', 'Orthopedics', '0557777777', 'esmaeel.doctor@gmail.com'),
(8, 'loloah', 'Saleh', 'Neurology', '0558888888', 'loloah.doctor@gmail.com'),
(9, 'shahen', 'Yousef', 'General Medicine', '0559999999', 'shahen.doctor@gmail.com'),
(10, 'Lina', 'Mohammed', 'Dermatology', '0550000000', 'lina.doctor@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `medications`
--

CREATE TABLE `medications` (
  `Medication_ID` int(11) NOT NULL,
  `Medication_Name` varchar(100) NOT NULL,
  `Category` varchar(50) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `Stock` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medications`
--

INSERT INTO `medications` (`Medication_ID`, `Medication_Name`, `Category`, `Price`, `Stock`) VALUES
(1, 'Panadol', 'Painkiller', 10.00, 50),
(2, 'Vitamin D', 'Vitamin', 25.00, 40),
(3, 'Amoxicillin', 'Antibiotic', 30.00, 35),
(4, 'Ibuprofen', 'Painkiller', 15.00, 60),
(5, 'Cetirizine', 'Antihistamine', 12.00, 45),
(6, 'Omeprazole', 'Antacid', 20.00, 30),
(7, 'Vitamin C', 'Vitamin', 18.00, 55),
(8, 'Loratadine', 'Antihistamine', 14.00, 25),
(9, 'Metformin', 'Antidiabetic', 22.00, 40),
(10, 'Calcium', 'Supplement', 28.00, 35);

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `Patient_ID` int(11) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Date_of_Birth` date NOT NULL,
  `Gender` varchar(10) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`Patient_ID`, `First_Name`, `Last_Name`, `Date_of_Birth`, `Gender`, `Phone`, `Email`) VALUES
(1, 'Sara', 'Ahmed', '2002-03-15', 'Female', '0501234567', 'sara@gmail.com'),
(2, 'Ahmed', 'Ali', '1998-07-20', 'Male', '0502345678', 'ahmed@gmail.com'),
(3, 'Noura', 'Khalid', '2001-11-05', 'Female', '0503456789', 'noura@gmail.com'),
(4, 'Omar', 'Hassan', '1995-01-12', 'Male', '0504567890', 'omar@gmail.com'),
(5, 'Lama', 'Saleh', '2003-06-25', 'Female', '0505678901', 'lama@gmail.com'),
(6, 'Faisal', 'Mohammed', '1999-09-10', 'Male', '0506789012', 'faisal@gmail.com'),
(7, 'Reem', 'Abdullah', '2000-12-18', 'Female', '0507890123', 'reem@gmail.com'),
(8, 'Khalid', 'Yousef', '1997-04-22', 'Male', '0508901234', 'khalid@gmail.com'),
(9, 'Maha', 'Ibrahim', '2002-08-30', 'Female', '0509012345', 'maha@gmail.com'),
(10, 'Yasser', 'Nasser', '1996-02-14', 'Male', '0500123456', 'yasser@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `Prescription_ID` int(11) NOT NULL,
  `Patient_ID` int(11) NOT NULL,
  `Doctor_ID` int(11) NOT NULL,
  `Prescription_Date` date NOT NULL,
  `Notes` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`Prescription_ID`, `Patient_ID`, `Doctor_ID`, `Prescription_Date`, `Notes`) VALUES
(101, 1, 2, '2026-10-01', 'Skin treatment'),
(102, 2, 1, '2026-10-02', 'Pain relief'),
(103, 3, 4, '2026-10-03', 'General treatment'),
(104, 4, 3, '2026-10-04', 'Dental treatment'),
(105, 5, 5, '2026-10-05', 'Heart health follow-up'),
(106, 6, 6, '2026-10-06', 'Eye treatment'),
(107, 7, 7, '2026-10-07', 'Joint pain treatment'),
(108, 8, 8, '2026-10-08', 'Medical follow-up'),
(109, 9, 9, '2026-10-09', 'General treatment'),
(110, 10, 10, '2026-10-10', 'Skin treatment');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_details`
--

CREATE TABLE `prescription_details` (
  `Prescription_ID` int(11) NOT NULL,
  `Medication_ID` int(11) NOT NULL,
  `Dosage` varchar(100) NOT NULL,
  `Duration` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescription_details`
--

INSERT INTO `prescription_details` (`Prescription_ID`, `Medication_ID`, `Dosage`, `Duration`) VALUES
(101, 1, '1 tablet twice daily', '5 days'),
(101, 2, '1 tablet daily', '10 days'),
(102, 1, '1 tablet when needed', '3 days'),
(102, 4, '1 tablet twice daily', '3 days'),
(103, 5, '1 tablet daily', '5 days'),
(103, 7, '1 tablet daily', '7 days'),
(104, 3, 'As prescribed by doctor', '7 days'),
(105, 9, 'As prescribed by doctor', '30 days'),
(106, 2, '1 tablet daily', '14 days'),
(107, 4, '1 tablet daily', '5 days'),
(108, 6, '1 capsule daily', '14 days'),
(109, 7, '1 tablet daily', '10 days'),
(109, 10, '1 tablet daily', '15 days'),
(110, 5, '1 tablet daily', '5 days'),
(110, 8, '1 tablet daily', '5 days');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`Appointment_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Doctor_ID` (`Doctor_ID`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`Doctor_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `medications`
--
ALTER TABLE `medications`
  ADD PRIMARY KEY (`Medication_ID`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`Patient_ID`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD KEY `idx_patient_email` (`Email`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`Prescription_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Doctor_ID` (`Doctor_ID`);

--
-- Indexes for table `prescription_details`
--
ALTER TABLE `prescription_details`
  ADD PRIMARY KEY (`Prescription_ID`,`Medication_ID`),
  ADD KEY `Medication_ID` (`Medication_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`Patient_ID`) REFERENCES `patients` (`Patient_ID`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`Doctor_ID`) REFERENCES `doctors` (`Doctor_ID`);

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`Patient_ID`) REFERENCES `patients` (`Patient_ID`),
  ADD CONSTRAINT `prescriptions_ibfk_2` FOREIGN KEY (`Doctor_ID`) REFERENCES `doctors` (`Doctor_ID`);

--
-- Constraints for table `prescription_details`
--
ALTER TABLE `prescription_details`
  ADD CONSTRAINT `prescription_details_ibfk_1` FOREIGN KEY (`Prescription_ID`) REFERENCES `prescriptions` (`Prescription_ID`),
  ADD CONSTRAINT `prescription_details_ibfk_2` FOREIGN KEY (`Medication_ID`) REFERENCES `medications` (`Medication_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
