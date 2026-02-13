# College ERP Mini System

A complete, production-ready College ERP (Enterprise Resource Planning) system built with Spring Boot, MySQL, and Bootstrap 5.

## Features

### ✅ Comprehensive Modules
- **Authentication & Authorization**: JWT-based authentication with role-based access control (ADMIN, STAFF, STUDENT)
- **Student Management**: Complete CRUD operations with search, pagination, and filtering
- **Staff Management**: Employee management with department assignments
- **Department Management**: Organize departments with student/staff tracking
- **Course Management**: Course catalog with department associations
- **Attendance Management**: Daily attendance tracking with reporting
- **Fee Management**: Fee structure, payment tracking, and financial reports
- **Timetable Management**: Class scheduling and staff assignments
- **Admin Dashboard**: Real-time statistics with Chart.js visualizations

### 🛠️ Technology Stack

**Backend:**
- Java 17
- Spring Boot 3.2.2
- Spring Security with JWT
- Spring Data JPA
- MySQL 8.0
- Lombok
- Maven

**Frontend:**
- Bootstrap 5.3
- Vanilla JavaScript (ES6+)
- Chart.js 4.4
- Bootstrap Icons

**Deployment:**
- Docker
- Docker Compose
- Nginx

## Project Structure

```
college-erp-system/
├── backend/
│   ├── src/main/java/com/college/erp/
│   │   ├── config/         # Security, CORS configuration
│   │   ├── controller/     # REST API controllers
│   │   ├── dto/            # Data Transfer Objects
│   │   ├── entity/         # JPA entities
│   │   ├── exception/      # Exception handling
│   │   ├── repository/     # JPA repositories
│   │   ├── security/       # JWT utilities
│   │   └── service/        # Business logic
│   ├── pom.xml
│   └── Dockerfile
├── frontend/
│   ├── pages/              # HTML pages
│   ├── css/                # Stylesheets
│   └── js/                 # JavaScript modules
├── database/
│   └── schema.sql          # Database schema
├── docker-compose.yml
├── nginx.conf
└── README.md
```

## Getting Started

### Prerequisites
- Java 17 or higher
- Maven 3.6+
- MySQL 8.0
- Docker & Docker Compose (for containerized deployment)

### Option 1: Docker Deployment (Recommended)

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd college-erp-system
   ```

2. **Start all services**
   ```bash
   docker-compose up -d
   ```

3. **Access the application**
   - Frontend: http://localhost
   - Backend API: http://localhost:8080/api

4. **Stop services**
   ```bash
   docker-compose down
   ```

### Option 2: Manual Setup

#### Backend Setup

1. **Configure MySQL**
   ```bash
   mysql -u root -p < database/schema.sql
   ```

2. **Configure application.properties**
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/college_erp
   spring.datasource.username=root
   spring.datasource.password=your_password
   ```

3. **Build and run**
   ```bash
   cd backend
   mvn clean package
   java -jar target/erp-system-1.0.0.jar
   ```

#### Frontend Setup

1. **Serve with any web server**
   ```bash
   cd frontend
   # Using Python
   python -m http.server 8081
   
   # Or using Node.js
   npx http-server -p 8081
   ```

2. **Update API URL in frontend/js/app.js**
   ```javascript
   const API_BASE_URL = 'http://localhost:8080/api';
   ```

## Default Credentials

| Role    | Username | Password    |
|---------|----------|-------------|
| Admin   | admin    | password123 |
| Staff   | staff1   | password123 |
| Student | student1 | password123 |

## API Documentation

### Authentication Endpoints

#### Login
- **POST** `/api/auth/login`
- **Body:**
  ```json
  {
    "username": "admin",
    "password": "password123"
  }
  ```
- **Response:**
  ```json
  {
    "token": "eyJhbGciOiJIUzUxMiJ9...",
    "type": "Bearer",
    "id": 1,
    "username": "admin",
    "email": "admin@college.edu",
    "fullName": "System Administrator",
    "role": "ADMIN"
  }
  ```

#### Register
- **POST** `/api/auth/register`
- **Body:**
  ```json
  {
    "username": "newuser",
    "email": "user@college.edu",
    "fullName": "New User",
    "password": "password123",
    "role": "STUDENT"
  }
  ```

### Student Endpoints

- **GET** `/api/students` - Get all students (with pagination)
- **GET** `/api/students/{id}` - Get student by ID
- **GET** `/api/students/search?query={search}` - Search students
- **POST** `/api/students` - Create student (ADMIN/STAFF only)
- **PUT** `/api/students/{id}` - Update student (ADMIN/STAFF only)
- **DELETE** `/api/students/{id}` - Delete student (ADMIN only)

### Department Endpoints

- **GET** `/api/departments` - Get all departments
- **GET** `/api/departments/{id}` - Get department by ID
- **POST** `/api/departments` - Create department (ADMIN only)
- **PUT** `/api/departments/{id}` - Update department (ADMIN only)
- **DELETE** `/api/departments/{id}` - Delete department (ADMIN only)

### Dashboard Endpoint

- **GET** `/api/dashboard/stats` - Get dashboard statistics (ADMIN/STAFF)
- **Response:**
  ```json
  {
    "totalStudents": 150,
    "totalStaff": 25,
    "totalDepartments": 5,
    "totalCourses": 30,
    "activeStudents": 145,
    "activeStaff": 24,
    "totalPendingFees": 500000.00,
    "totalCollectedFees": 7500000.00,
    "pendingFeeCount": 45,
    "paidFeeCount": 105
  }
  ```

## Database Schema

### Key Tables
- `users` - Authentication and user management
- `students` - Student records
- `staff` - Staff records
- `departments` - Department master data
- `courses` - Course catalog
- `attendance` - Daily attendance records
- `fees` - Fee structure and payments
- `timetable` - Class schedules

### Relationships
- Students ↔ Departments (Many-to-One)
- Students ↔ Courses (Many-to-One)
- Staff ↔ Departments (Many-to-One)
- Attendance ↔ Students (Many-to-One)
- Fees ↔ Students (Many-to-One)
- Timetable ↔ Courses & Staff (Many-to-One)

## Environment Variables

| Variable     | Description                  | Default                                             |
|--------------|------------------------------|-----------------------------------------------------|
| DB_HOST      | MySQL host                   | localhost                                           |
| DB_PORT      | MySQL port                   | 3306                                                |
| DB_NAME      | Database name                | college_erp                                         |
| DB_USER      | Database username            | root                                                |
| DB_PASSWORD  | Database password            | root                                                |
| JWT_SECRET   | JWT secret key               | CollegeERPSecretKeyForJWTTokenGenerationAndValidation2024 |

## Development

### Build Backend
```bash
cd backend
mvn clean install
```

### Run Tests
```bash
mvn test
```

### Hot Reload (DevTools)
```bash
mvn spring-boot:run
```

## Production Deployment

1. **Update environment variables in docker-compose.yml**
2. **Use strong passwords for database and JWT secret**
3. **Enable HTTPS with SSL certificates**
4. **Configure proper CORS origins**
5. **Set up database backups**
6. **Monitor application logs**

## Security Features

- JWT-based authentication
- Password encryption with BCrypt
- Role-based access control (RBAC)
- CORS protection
- SQL injection prevention (JPA)
- XSS protection
- CSRF protection disabled for stateless API

## License

This project is licensed under the MIT License.

## Support

For issues and questions, please create an issue in the repository.

---

**Built with ❤️ for educational institutions**
