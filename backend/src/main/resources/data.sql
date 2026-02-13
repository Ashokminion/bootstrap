-- H2 Compatible Schema and Data

-- Dropping tables to ensure clean state
DROP TABLE IF EXISTS timetable;
DROP TABLE IF EXISTS fees;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;

-- Users Table
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Departments Table
CREATE TABLE departments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(500),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

-- Staff Table
CREATE TABLE staff (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    employee_id VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    address VARCHAR(500),
    department_id BIGINT NOT NULL,
    subject VARCHAR(100),
    designation VARCHAR(50),
    qualification VARCHAR(50),
    joining_date DATE NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    user_id BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Students Table
CREATE TABLE students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    roll_number VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    address VARCHAR(500),
    department_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    year INT NOT NULL,
    section VARCHAR(10),
    admission_date DATE NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    user_id BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Attendance Table
CREATE TABLE attendance (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    remarks VARCHAR(500),
    marked_by BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (marked_by) REFERENCES staff(id)
);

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
    status VARCHAR(20) NOT NULL,
    payment_method VARCHAR(50),
    transaction_id VARCHAR(100),
    remarks VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id)
);

-- Timetable Table
CREATE TABLE timetable (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_id BIGINT NOT NULL,
    staff_id BIGINT NOT NULL,
    year INT NOT NULL,
    section VARCHAR(10),
    day_of_week VARCHAR(20) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    subject VARCHAR(100),
    room_number VARCHAR(50),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (staff_id) REFERENCES staff(id)
);


-- DATA INSERTION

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

