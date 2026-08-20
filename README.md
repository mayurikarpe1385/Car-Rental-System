# **🚗 Car Rental System**

A web-based **Car Rental System** developed using **Java JSP, Servlets, JDBC, HTML, CSS, and Microsoft SQL Server**. The system allows customers to register, log in, browse available cars, make bookings, manage payments, and view booking history. An admin panel is provided to manage cars, customers, bookings, payments, and reports.

## ✨ Features

### 👤 Customer

* User Registration & Login
* Browse Available Cars
* Rent/Book Cars
* Payment Management
* Booking Confirmation
* Booking History
* Cancel Booking
* Logout

### 🔐 Admin

* Admin Login
* Admin Dashboard
* Manage Cars
* Add, Edit & Delete Cars
* Manage Customers
* Manage Bookings
* Manage Payments
* View Reports
* View Dashboard Statistics

## 🛠️ Technologies Used

* **Java**
* **JSP (JavaServer Pages)**
* **Servlets**
* **JDBC**
* **HTML5**
* **CSS3**
* **Microsoft SQL Server**
* **Apache Tomcat**
* **Eclipse IDE**
* **Font Awesome**

## 📂 Project Structure

```text
CarRentalSystem/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/carrental/
│       │       ├── dao/
│       │       └── servlet/
│       │
│       └── webapp/
│           ├── JSP Pages
│           ├── images/
│           └── META-INF/
│
├── lib/
├── build/
├── .classpath
└── .project
```

## 🗄️ Database

This project uses **Microsoft SQL Server** with the database name **CarRental**.

The application connects to the database using **JDBC**.

Before running the project, configure your SQL Server connection details in `DBConnection.java`.

## ▶️ How to Run

1. Install **JDK** and **Apache Tomcat**.
2. Install **Microsoft SQL Server**.
3. Create the `CarRental` database.
4. Configure the database connection in:

```text
src/main/java/com/carrental/dao/DBConnection.java
```

5. Open the project in **Eclipse**.
6. Configure the project with **Apache Tomcat**.
7. Start the Tomcat server.
8. Open the application in your browser.

## 🌐 Main Pages

* Home Page
* About Page
* Contact Page
* Car Listing
* Login
* Registration
* Booking
* Payment
* Booking History
* Admin Login
* Admin Dashboard
* Admin Cars
* Admin Customers
* Admin Bookings
* Admin Payments
* Admin Reports

## 🎯 Objective

The main objective of this project is to provide an easy-to-use online platform for **car rental management**, reducing manual work and allowing customers and administrators to manage rental operations efficiently.

## 👩‍💻 Author

**Mayuri Karpe**

---

⭐ If you find this project useful, consider giving it a star!
