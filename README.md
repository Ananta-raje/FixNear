# FixNear – Local Services Booking Platform

FixNear is a Java-based web application that connects customers with nearby service professionals. Customers can explore services, view verified providers, and book services online. Providers can manage their services, availability, and customer bookings.

## 🚀 Features

### Customer
- Customer registration and login.
- Secure password hashing using BCrypt.
- Browse service categories.
- Search and explore available services.
- View verified service providers.
- Book services by selecting date, time, and address.
- View booking history and booking status.
- Manage customer profile.

### Service Provider
- Provider registration and login.
- Manage business profile.
- Add, edit, activate, and deactivate services.
- Set service charges.
- Manage availability.
- View customer bookings.
- Accept or reject bookings.
- Update booking status:
  - ACCEPTED
  - IN_PROGRESS
  - COMPLETED

### Admin
- Admin login and dashboard.
- View pending service providers.
- Verify or reject service providers.

## 🛠️ Technologies Used

| Category | Technology |
|---|---|
| Programming Language | Java 21 |
| Backend | Java Servlets, JSP |
| Database | MySQL 8 |
| Database Connectivity | JDBC |
| Frontend | HTML, CSS, JavaScript |
| UI Framework | Bootstrap 5 |
| Server | Apache Tomcat 10 |
| Build Tool | Maven |
| Security | BCrypt, HttpSession |
| Architecture | MVC |

## 🏗️ Project Architecture

The project follows the MVC architecture with layered backend organization.

```text
FixNear
│
├── src/main/java
│   └── com/fixnear
│       ├── controller
│       ├── service
│       ├── dao
│       ├── model
│       ├── filter
│       ├── util
│       └── exception
│
├── src/main/webapp
│   ├── assets
│   │   ├── css
│   │   ├── js
│   │   └── images
│   ├── WEB-INF
│   ├── index.jsp
│   ├── login.jsp
│   ├── customer-dashboard.jsp
│   └── provider-dashboard.jsp
│
└── pom.xml
```

### Request Flow

```text
User Request
     |
     v
Controller (Servlet)
     |
     v
Service Layer
     |
     v
DAO Layer
     |
     v
MySQL Database
     |
     v
JSP View
```

## 🗄️ Database Setup

1. Install MySQL 8.
2. Create the database:

```sql
CREATE DATABASE fixnear_db;
```

3. Create the required tables using the project's database schema.
4. Configure your database credentials through environment variables.

### Environment Variables

Configure these variables on your system:

```text
DB_USERNAME=your_mysql_username
DB_PASSWORD=your_mysql_password
```

Do not commit database passwords or other sensitive credentials to GitHub.

## ▶️ How to Run the Project

### Prerequisites

- JDK 21
- Apache Maven
- MySQL 8
- Apache Tomcat 10
- Eclipse IDE or another Java IDE

### Steps

1. Clone the repository.
2. Import the project into Eclipse as an existing Maven project.
3. Create and configure the MySQL database.
4. Configure the database environment variables.
5. Update the database connection configuration if required.
6. Run Maven Update Project.
7. Add the project to Apache Tomcat 10.
8. Start the Tomcat server.
9. Open the application:

```text
http://localhost:8080/FixNear/
```

## 🔐 Security Implementations

- BCrypt password hashing.
- PreparedStatement for database queries.
- Session-based authentication.
- Role-based access control.
- Server-side input validation.
- Provider ownership checks for service management.

## 📌 Future Enhancements

- Online payment integration.
- Customer reviews and ratings.
- Notifications for booking updates.
- Complaint management.
- Location-based provider search.
- Advanced admin analytics.

## 👨‍💻 Developer

Developed as a Java Full Stack portfolio project.

**Project Name:** FixNear  
**Domain:** Local Services Booking Platform  
**Backend:** Java, Servlets, JSP, JDBC  
**Database:** MySQL