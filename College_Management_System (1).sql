CREATE DATABASE  IF NOT EXISTS `college_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `college_db`;


DROP TABLE IF EXISTS `courses`;

CREATE TABLE `courses` (
  `course_id` int NOT NULL,
  `course_name` varchar(100) DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `credits` int DEFAULT NULL,
  PRIMARY KEY (`course_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `courses_chk_1` CHECK ((`credits` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



LOCK TABLES `courses` WRITE;
INSERT INTO `courses` VALUES (1,'DBMS',1,4),(2,'Python',1,3),(3,'Web Development',2,4),(4,'Data Structures',2,3),(5,'Digital Electronics',3,4),(6,'Thermodynamics',4,4),(7,'Surveying',5,3),(8,'Environmental Studies',5,2);
UNLOCK TABLES;


DROP TABLE IF EXISTS `departments`;

CREATE TABLE `departments` (
  `department_id` int NOT NULL,
  `department_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



LOCK TABLES `departments` WRITE;

INSERT INTO `departments` VALUES (1,'Computer Science'),(2,'IT'),(3,'Electronics'),(4,'Mechanical'),(5,'Civil');

UNLOCK TABLES;



DROP TABLE IF EXISTS `enrollments`;
CREATE TABLE `enrollments` (
  `enrollment_id` int NOT NULL,
  `student_id` int DEFAULT NULL,
  `course_id` int DEFAULT NULL,
  `enrollment_date` date DEFAULT NULL,
  PRIMARY KEY (`enrollment_id`),
  KEY `student_id` (`student_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;




LOCK TABLES `enrollments` WRITE;
INSERT INTO `enrollments` VALUES (1,1,1,'2024-01-10'),(2,1,2,'2024-01-11'),(3,2,1,'2024-01-12'),(4,3,3,'2024-01-13'),(5,4,4,'2024-01-14'),(6,5,5,'2024-01-15'),(7,6,5,'2024-01-16'),(8,7,6,'2024-01-17'),(9,8,6,'2024-01-18'),(10,9,7,'2024-01-19'),(11,10,7,'2024-01-20'),(12,3,4,'2024-01-21'),(13,2,2,'2024-01-22'),(14,4,3,'2024-01-23'),(15,5,1,'2024-01-24');
UNLOCK TABLES;

--
-- Table structure for table `marks`
--

DROP TABLE IF EXISTS `marks`;
CREATE TABLE `marks` (
  `mark_id` int NOT NULL,
  `student_id` int DEFAULT NULL,
  `course_id` int DEFAULT NULL,
  `marks_obtained` int DEFAULT NULL,
  PRIMARY KEY (`mark_id`),
  KEY `student_id` (`student_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `marks_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `marks_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `marks_chk_1` CHECK ((`marks_obtained` between 0 and 100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



LOCK TABLES `marks` WRITE;
INSERT INTO `marks` VALUES (1,1,1,85),(2,1,2,78),(3,2,1,72),(4,3,3,88),(5,4,4,91),(6,5,5,67),(7,6,5,74),(8,7,6,69),(9,8,6,80),(10,9,7,76),(11,10,7,82),(12,3,4,90),(13,2,2,65),(14,4,3,84),(15,5,1,70);
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
CREATE TABLE `students` (
  `student_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `email` (`email`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `students_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


LOCK TABLES `students` WRITE;

INSERT INTO `students` VALUES (1,'Shree','shree@gmail.com','Male','2003-01-01',1),(2,'Virat','virat@gmail.com','Male','2003-02-02',1),(3,'Mahi','mahi@gmail.com','Male','2003-03-03',2),(4,'Rohit','rohit@gmail.com','Male','2003-04-04',2),(5,'Vani','vani@gmail.com','Female','2003-05-05',3),(6,'Neha','neha@gmail.com','Female','2003-06-06',3),(7,'Smriti','smriti@gmail.com','Female','2003-07-07',4),(8,'Shravya','shravya@gmail.com','Female','2003-08-08',4),(9,'Bhumika','bhumika@gmail.com','Female','2003-09-09',5),(10,'Khushi','khushi@gmail.com','Female','2003-10-10',5);

UNLOCK TABLES;



-- Display all students
SELECT * FROM Students;

-- Students from Computer Science department
SELECT * FROM Students WHERE department_id = 1;

-- Courses with department names
SELECT c.course_name, d.department_name
FROM Courses c
JOIN Departments d ON c.department_id = d.department_id;

-- Students enrolled in more than one course
SELECT student_id
FROM Enrollments
GROUP BY student_id
HAVING COUNT(course_id) > 1;

-- Students with marks greater than 75
SELECT s.name, m.marks_obtained
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
WHERE m.marks_obtained > 75;
