# API Documentation - College ERP System

## Base URL
```
http://localhost:8080/api
```

## Authentication

All endpoints except `/auth/login` and `/auth/register` require JWT authentication.

Include the token in the Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

---

## Authentication Endpoints

### 1. Login
```http
POST /api/auth/login
```

**Request Body:**
```json
{
  "username": "admin",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "token": "eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZG1pbiIsImlhdCI6MTcwNzc1NjAwMCwiZXhwIjoxNzA3ODQyNDAwfQ...",
  "type": "Bearer",
  "id": 1,
  "username": "admin",
  "email": "admin@college.edu",
  "fullName": "System Administrator",
  "role": "ADMIN"
}
```

**Error Response (401 Unauthorized):**
```json
{
  "timestamp": "2024-02-12T11:30:00",
  "status": 401,
  "error": "Unauthorized",
  "message": "Invalid username or password",
  "path": "/api/auth/login"
}
```

### 2. Register
```http
POST /api/auth/register
```

**Request Body:**
```json
{
  "username": "johndoe",
  "email": "john@college.edu",
  "fullName": "John Doe",
  "password": "password123",
  "role": "STUDENT"
}
```

**Response (200 OK):**
```json
{
  "message": "User registered successfully"
}
```

---

## Student Endpoints

### 1. Get All Students (Paginated)
```http
GET /api/students?page=0&size=10&sortBy=id&sortOrder=asc
```

**Query Parameters:**
- `page` (optional): Page number (default: 0)
- `size` (optional): Page size (default: 10)
- `sortBy` (optional): Sort field (default: id)
- `sortOrder` (optional): asc or desc (default: asc)

**Response (200 OK):**
```json
{
  "content": [
    {
      "id": 1,
      "rollNumber": "2024CS001",
      "firstName": "Emily",
      "lastName": "Johnson",
      "email": "emily.johnson@student.college.edu",
      "phone": "9876543210",
      "dateOfBirth": "2005-03-10",
      "gender": "FEMALE",
      "address": "789 Student Lane",
      "departmentId": 1,
      "departmentName": "Computer Science",
      "courseId": 1,
      "courseName": "Introduction to Programming",
      "year": 1,
      "section": "A",
      "admissionDate": "2024-08-01",
      "active": true
    }
  ],
  "totalElements": 150,
  "totalPages": 15,
  "size": 10,
  "number": 0
}
```

### 2. Search Students
```http
GET /api/students/search?query=emily&page=0&size=10
```

### 3. Get Student by ID
```http
GET /api/students/{id}
```

### 4. Create Student (ADMIN/STAFF)
```http
POST /api/students
```

**Request Body:**
```json
{
  "rollNumber": "2024CS004",
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.doe@student.college.edu",
  "phone": "9876543213",
  "dateOfBirth": "2005-05-15",
  "gender": "MALE",
  "address": "123 Main Street",
  "departmentId": 1,
  "courseId": 1,
  "year": 1,
  "section": "A",
  "admissionDate": "2024-08-01"
}
```

### 5. Update Student (ADMIN/STAFF)
```http
PUT /api/students/{id}
```

### 6. Delete Student (ADMIN)
```http
DELETE /api/students/{id}
```

---

## Department Endpoints

### 1. Get All Departments
```http
GET /api/departments
```

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "code": "CS",
    "name": "Computer Science",
    "description": "Department of Computer Science and Engineering",
    "active": true,
    "studentCount": 120,
    "staffCount": 15
  }
]
```

### 2. Create Department (ADMIN)
```http
POST /api/departments
```

**Request Body:**
```json
{
  "code": "ME",
  "name": "Mechanical Engineering",
  "description": "Department of Mechanical Engineering"
}
```

---

## Dashboard Endpoints

### 1. Get Statistics
```http
GET /api/dashboard/stats
```

**Response (200 OK):**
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

---

## Common Error Responses

### 400 Bad Request
```json
{
  "timestamp": "2024-02-12T11:30:00",
  "status": 400,
  "error": "Bad Request",
  "message": "Email already exists",
  "path": "/api/students"
}
```

### 401 Unauthorized
```json
{
  "timestamp": "2024-02-12T11:30:00",
  "status": 401,
  "error": "Unauthorized",
  "message": "Invalid username or password",
  "path": "/api/auth/login"
}
```

### 403 Forbidden
```json
{
  "timestamp": "2024-02-12T11:30:00",
  "status": 403,
  "error": "Forbidden",
  "message": "You don't have permission to access this resource",
  "path": "/api/students/1"
}
```

### 404 Not Found
```json
{
  "timestamp": "2024-02-12T11:30:00",
  "status": 404,
  "error": "Not Found",
  "message": "Student not found with id: '999'",
  "path": "/api/students/999"
}
```

### 422 Validation Error
```json
{
  "timestamp": "2024-02-12T11:30:00",
  "status": 400,
  "error": "Validation Failed",
  "errors": {
    "email": "Email must be valid",
    "firstName": "First name is required"
  },
  "path": "/api/students"
}
```

---

## Role-Based Access Control

| Endpoint | ADMIN | STAFF | STUDENT |
|----------|--------|-------|---------|
| POST /students | ✅ | ✅ | ❌ |
| PUT /students | ✅ | ✅ | ❌ |
| DELETE /students | ✅ | ❌ | ❌ |
| GET /students | ✅ | ✅ | ✅ |
| POST /departments | ✅ | ❌ | ❌ |
| DELETE /departments | ✅ | ❌ | ❌ |
| GET /dashboard/stats | ✅ | ✅ | ❌ |

---

## Testing with cURL

### Login
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password123"}'
```

### Get Students (with auth)
```bash
curl -X GET http://localhost:8080/api/students \
  -H "Authorization: Bearer <your-token-here>"
```

### Create Student
```bash
curl -X POST http://localhost:8080/api/students \
  -H "Authorization: Bearer <your-token-here>" \
  -H "Content-Type: application/json" \
  -d '{
    "rollNumber": "2024CS005",
    "firstName": "Jane",
    "lastName": "Smith",
    "email": "jane@student.college.edu",
    "dateOfBirth": "2005-06-20",
    "gender": "FEMALE",
    "departmentId": 1,
    "courseId": 1,
    "year": 1,
    "section": "A",
    "admissionDate": "2024-08-01"
  }'
```
