# Quick Start Guide - College ERP System

## Current System Status
- ✅ Java 17 installed
- ❌ Maven NOT installed
- ❌ Docker NOT installed

## Option 1: Install Maven (Recommended)

### Download & Install Maven
1. Download Maven from: https://maven.apache.org/download.cgi
2. Extract to `C:\Program Files\Apache\maven`
3. Add to PATH:
   - Search "Environment Variables" in Windows
   - Edit "Path" under System Variables
   - Add: `C:\Program Files\Apache\maven\bin`
4. Restart terminal and run: `mvn -version`

### Then Run Backend
```powershell
cd C:\Users\ashok\OneDrive\Desktop\BOOtstrap\backend
mvn clean install
mvn spring-boot:run
```

### Run Frontend (Separate Terminal)
```powershell
cd C:\Users\ashok\OneDrive\Desktop\BOOtstrap\frontend
python -m http.server 80
# Or use: npx http-server -p 80
```

Access: http://localhost

---

## Option 2: Install Docker Desktop (Easiest)

### Download & Install
1. Download from: https://www.docker.com/products/docker-desktop
2. Install Docker Desktop
3. Restart computer

### Run Everything
```powershell
cd C:\Users\ashok\OneDrive\Desktop\BOOtstrap
docker-compose up -d
```

Access: http://localhost

---

## Option 3: Use Pre-built JAR (If Maven wrapper works)

Try this command:
```powershell
cd C:\Users\ashok\OneDrive\Desktop\BOOtstrap\backend
.\mvnw.cmd clean package spring-boot:run
```

---

## Database Setup Needed

Before running, you need MySQL installed and running:

### Install MySQL
1. Download from: https://dev.mysql.com/downloads/installer/
2. Install MySQL Server 8.0
3. Set root password as: `root`
4. Start MySQL service

### Import Schema
```powershell
mysql -u root -p < C:\Users\ashok\OneDrive\Desktop\BOOtstrap\database\schema.sql
# Enter password: root
```

---

## Default Login Credentials
- Username: `admin`
- Password: `password123`

---

## Recommended Path

For the easiest setup:
1. **Install Docker Desktop** (one-time setup, handles everything)
   - OR -
2. **Install Maven + MySQL** (for development)

Would you like me to guide you through either installation?
