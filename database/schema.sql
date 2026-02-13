-- College ERP System - MySQL Database Schema

-- Drop existing database if exists
DROP DATABASE IF EXISTS college_erp;
CREATE DATABASE college_erp;
USE college_erp;

-- Users Table
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    role ENUM('ADMIN', 'STAFF', 'STUDENT') NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Departments Table
CREATE TABLE departments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(500),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_code (code),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Courses Table
CREATE TABLE courses (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    credits INT NOT NULL,
    semester INT NOT NULL,
    department_id BIGINT NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE RESTRICT,
    INDEX idx_code (code),
    INDEX idx_department (department_id),
    INDEX idx_semester (semester)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Students Table
CREATE TABLE students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    roll_number VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    date_of_birth DATE NOT NULL,
    gender ENUM('MALE', 'FEMALE', 'OTHER') NOT NULL,
    address VARCHAR(500),
    department_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    year INT NOT NULL,
    section VARCHAR(10),
    admission_date DATE NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    user_id BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE RESTRICT,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE RESTRICT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_roll_number (roll_number),
    INDEX idx_email (email),
    INDEX idx_department (department_id),
    INDEX idx_course (course_id),
    INDEX idx_year_section (year, section)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Staff Table
CREATE TABLE staff (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    date_of_birth DATE NOT NULL,
    gender ENUM('MALE', 'FEMALE', 'OTHER') NOT NULL,
    address VARCHAR(500),
    department_id BIGINT NOT NULL,
    subject VARCHAR(100),
    designation VARCHAR(50),
    qualification VARCHAR(50),
    joining_date DATE NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    user_id BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE RESTRICT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_employee_id (employee_id),
    INDEX idx_email (email),
    INDEX idx_department (department_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Attendance Table
CREATE TABLE attendance (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    date DATE NOT NULL,
    status ENUM('PRESENT', 'ABSENT', 'LATE', 'EXCUSED') NOT NULL,
    remarks VARCHAR(500),
    marked_by BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (marked_by) REFERENCES staff(id) ON DELETE SET NULL,
    UNIQUE KEY unique_student_date (student_id, date),
    INDEX idx_date (date),
    INDEX idx_status (status),
    INDEX idx_student_date (student_id, date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Fees Table
CREATE TABLE fees (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    fee_type VARCHAR(50) NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    paid_amount DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    balance_amount DECIMAL(10, 2) NOT NULL,
    due_date DATE NOT NULL,
    paid_date DATE,
    status ENUM('PENDING', 'PARTIAL', 'PAID', 'OVERDUE') NOT NULL,
    payment_method VARCHAR(50),
    transaction_id VARCHAR(100),
    remarks VARCHAR(500),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    INDEX idx_student (student_id),
    INDEX idx_status (status),
    INDEX idx_due_date (due_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Timetable Table
CREATE TABLE timetable (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_id BIGINT NOT NULL,
    staff_id BIGINT NOT NULL,
    year INT NOT NULL,
    section VARCHAR(10),
    day_of_week ENUM('MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY') NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    subject VARCHAR(100),
    room_number VARCHAR(50),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (staff_id) REFERENCES staff(id) ON DELETE CASCADE,
    INDEX idx_course_year_section (course_id, year, section),
    INDEX idx_staff (staff_id),
    INDEX idx_day (day_of_week)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sample Data Inserts

-- Insert Admin User
INSERT INTO users (username, password, email, full_name, role, active) VALUES
('admin', '$2a$10$ZuZ9OE6Y6pQCqOmZ8.N2J.xPdpP8Vr9Jz7eX7qALL3I6cq3zyVZ8m', 'admin@college.edu', 'System Administrator', 'ADMIN', TRUE),
('staff1', '$2a$10$ZuZ9OE6Y6pQCqOmZ8.N2J.xPdpP8Vr9Jz7eX7qALL3I6cq3zyVZ8m', 'staff1@college.edu', 'John Smith', 'STAFF', TRUE),
('student1', '$2a$10$ZuZ9OE6Y6pQCqOmZ8.N2J.xPdpP8Vr9Jz7eX7qALL3I6cq3zyVZ8m', 'student1@college.edu', 'Emily Johnson', 'STUDENT', TRUE);

-- Insert Departments
INSERT INTO departments (code, name, description, active) VALUES
('CS', 'Computer Science', 'Department of Computer Science and Engineering', TRUE),
('ECE', 'Electronics & Communication', 'Department of Electronics and Communication Engineering', TRUE),
('ME', 'Mechanical Engineering', 'Department of Mechanical Engineering', TRUE),
('CE', 'Civil Engineering', 'Department of Civil Engineering', TRUE),
('EE', 'Electrical Engineering', 'Department of Electrical Engineering', TRUE);

-- Insert Courses
INSERT INTO courses (code, name, description, credits, semester, department_id, active) VALUES
('CS101', 'Introduction to Programming', 'Fundamentals of programming using Python', 4, 1, 1, TRUE),
('CS102', 'Data Structures', 'Advanced data structures and algorithms', 4, 2, 1, TRUE),
('CS201', 'Database Management', 'Relational databases and SQL', 3, 3, 1, TRUE),
('CS202', 'Web Development', 'Full stack web development', 4, 4, 1, TRUE),
('ECE101', 'Digital Electronics', 'Digital circuits and logic design', 4, 1, 2, TRUE),
('ME101', 'Engineering Mechanics', 'Statics and dynamics', 3, 1, 3, TRUE);

-- Insert Staff
INSERT INTO staff (employee_id, first_name, last_name, email, phone, date_of_birth, gender, address, department_id, subject, designation, qualification, joining_date, active, user_id) VALUES
('EMP001', 'John', 'Smith', 'john.smith@college.edu', '1234567890', '1985-05-15', 'MALE', '123 Faculty Street', 1, 'Data Structures', 'Associate Professor', 'Ph.D.', '2015-08-01', TRUE, 2),
('EMP002', 'Sarah', 'Davis', 'sarah.davis@college.edu', '1234567891', '1988-09-20', 'FEMALE', '456 Campus Road', 1, 'Database Management', 'Assistant Professor', 'M.Tech', '2018-07-15', TRUE, NULL);

-- Insert Students
INSERT INTO students (roll_number, first_name, last_name, email, phone, date_of_birth, gender, address, department_id, course_id, year, section, admission_date, active, user_id) VALUES
('2024CS001', 'Emily', 'Johnson', 'emily.johnson@student.college.edu', '9876543210', '2005-03-10', 'FEMALE', '789 Student Lane', 1, 1, 1, 'A', '2024-08-01', TRUE, 3),
('2024CS002', 'Michael', 'Brown', 'michael.brown@student.college.edu', '9876543211', '2005-07-22', 'MALE', '321 Dorm Street', 1, 1, 1, 'A', '2024-08-01', TRUE, NULL),
('2024CS003', 'Sophia', 'Williams', 'sophia.williams@student.college.edu', '9876543212', '2005-11-05', 'FEMALE', '654 Campus Drive', 1, 2, 2, 'B', '2023-08-01', TRUE, NULL);

-- Insert Attendance Records
INSERT INTO attendance (student_id, date, status, remarks, marked_by) VALUES
(1, '2024-02-01', 'PRESENT', NULL, 1),
(1, '2024-02-02', 'PRESENT', NULL, 1),
(2, '2024-02-01', 'ABSENT', 'Sick leave', 1),
(2, '2024-02-02', 'PRESENT', NULL, 1),
(3, '2024-02-01', 'PRESENT', NULL, 1);

-- Insert Fee Records
INSERT INTO fees (student_id, fee_type, total_amount, paid_amount, balance_amount, due_date, paid_date, status, payment_method, transaction_id) VALUES
(1, 'Tuition Fee - Semester 1', 50000.00, 50000.00, 0.00, '2024-08-15', '2024-08-10', 'PAID', 'Online', 'TXN001'),
(2, 'Tuition Fee - Semester 1', 50000.00, 30000.00, 20000.00, '2024-08-15', '2024-08-10', 'PARTIAL', 'Online', 'TXN002'),
(3, 'Tuition Fee - Semester 1', 50000.00, 0.00, 50000.00, '2024-08-15', NULL, 'PENDING', NULL, NULL);

-- Insert Timetable
INSERT INTO timetable (course_id, staff_id, year, section, day_of_week, start_time, end_time, subject, room_number, active) VALUES
(1, 1, 1, 'A', 'MONDAY', '09:00:00', '10:30:00', 'Introduction to Programming', 'CS-101', TRUE),
(2, 1, 2, 'B', 'MONDAY', '11:00:00', '12:30:00', 'Data Structures', 'CS-102', TRUE),
(3, 2, 3, 'A', 'TUESDAY', '09:00:00', '10:30:00', 'Database Management', 'CS-201', TRUE);

-- Note: Default password for all users is "password123"
-- Password hash: $2a$10$ZuZ9OE6Y6pQCqOmZ8.N2J.xPdpP8Vr9Jz7eX7qALL3I6cq3zyVZ8m
