# Complete Full Stack E-Commerce Website

This is a complete full-stack e-commerce web application built using Java Web Technologies. 

## Screenshots

### Home Page
![Home Page](screenshots/home.png)

### Products & Search
![Products Page](screenshots/products.png)

### Shopping Cart
![Shopping Cart](screenshots/cart.png)

### Admin Dashboard
![Admin Dashboard](screenshots/admin.png)

---

## Demo Admin Credentials
- **Username**: `admin`
- **Password**: `admin123`
*(Note: For demo purposes only; use environment variables and hashed passwords in production.)*

## Project Overview

The project follows the MVC (Model-View-Controller) architecture using:
- **Frontend**: HTML5, CSS3, Bootstrap 5, JavaScript, jQuery
- **Backend**: Java Servlets, JSP (JavaServer Pages), JDBC
- **Database**: MySQL Server
- **Server**: Apache Tomcat 9/10

### Features

1. **User Module**: Register, Login, Logout, Session management.
2. **Product Module**: List all products, Filter by categories, Search by keywords.
3. **Cart Module**: Add items to cart, Update quantities, Remove items.
4. **Admin Module**: Login as admin, Add/Update/Delete products, View products.
5. **Database**: MySQL schema included with sample data.

---

## Folder Structure

```
Ecommerce/
│
├── src/
│   ├── model/           # JavaBeans representing DB entities (User, Product, CartItem, Order)
│   ├── dao/             # Data Access Objects for DB operations (UserDao, ProductDao, OrderDao)
│   ├── servlet/         # Controllers handling HTTP requests (UserServlet, ProductServlet, CartServlet, AdminServlet)
│   └── util/            # Utility classes (DBConnection)
│
├── WebContent/          # Web Root folder
│   ├── index.jsp        # Home Page
│   ├── login.jsp        # Login Page
│   ├── register.jsp     # Registration Page
│   ├── products.jsp     # Products Listing Page
│   ├── cart.jsp         # Shopping Cart Page
│   ├── admin.jsp        # Admin Dashboard
│   ├── css/
│   │   └── style.css    # Custom Stylesheet
│   ├── js/
│   │   └── script.js    # Custom JavaScript
│   └── WEB-INF/
│       ├── web.xml      # Deployment Descriptor
│       └── lib/         # External JAR libraries (Need to add MySQL Connector & JSTL)
│
└── database/
    └── ecommerce.sql    # Database Dump File
```

---

## Installation & Setup Guide

### 1. Software Requirements
- **Java Development Kit (JDK) 8 or higher**
- **Eclipse IDE for Enterprise Java Web Developers** (or IntelliJ IDEA Ultimate)
- **Apache Tomcat Server** (v9.0 or v10.0 depending on your Servlet API version)
- **MySQL Server** (and MySQL Workbench)

### 2. External Libraries Required (`WEB-INF/lib`)
You need to download the following `.jar` files and place them inside the `WebContent/WEB-INF/lib` folder:
- **MySQL Connector/J** (`mysql-connector-java-8.0.xx.jar`)
- **Servlet API** (Usually provided by Tomcat, but needed for compilation if not using Maven)
- **JSP API** (Provided by Tomcat)
- **JSTL** (Optional, if you wish to use JSTL tags later)

### 3. Database Setup (MySQL)
1. Open MySQL Workbench.
2. Open a new SQL script tab.
3. Copy the contents of `database/ecommerce.sql` or import the file.
4. Execute the script. It will:
   - Create a database named `ecommerce`.
   - Create tables: `users`, `products`, `orders`.
   - Insert an Admin user: Username: `admin`, Password: `admin123`.
   - Insert sample products.

### 4. JDBC Configuration
If your MySQL root password is not `password`, you need to update it:
1. Open `src/util/DBConnection.java`.
2. Change the `PASSWORD` constant to match your MySQL root password.
   ```java
   private static final String PASSWORD = "your_actual_password";
   ```

### 5. Importing Project in Eclipse
1. Open Eclipse IDE.
2. Go to **File > Import...**
3. Select **General > Projects from Folder or Archive**.
4. Click **Next**, and browse to select the `Ecommerce` folder.
5. Click **Finish**.
6. Right-click the project -> **Properties** -> **Targeted Runtimes** -> Ensure **Apache Tomcat** is checked.
7. Right-click the project -> **Properties** -> **Java Build Path** -> **Libraries** tab.
8. Click **Add External JARs** and add the downloaded MySQL Connector JAR file.

### 6. Running the Application on Apache Tomcat
1. Ensure your Tomcat Server is configured in Eclipse (Servers view).
2. Right-click the `Ecommerce` project.
3. Select **Run As > Run on Server**.
4. Choose your Tomcat Server instance and click **Finish**.
5. The application will launch in your default browser at `http://localhost:8080/Ecommerce/`.

---

## Troubleshooting Guide

- **`ClassNotFoundException: com.mysql.cj.jdbc.Driver`**
  - **Fix**: The MySQL Connector JAR is not in the build path or `WEB-INF/lib`. Copy it to `WebContent/WEB-INF/lib` and add it to the Java Build Path.
- **`SQLException: Access denied for user 'root'@'localhost'`**
  - **Fix**: Check `src/util/DBConnection.java`. Make sure the `PASSWORD` matches your MySQL database password.
- **`404 Not Found` when running on Tomcat**
  - **Fix**: Ensure your context root is configured correctly, and the `WebContent` folder is recognized as the deployment assembly. In Eclipse, check **Properties > Web Project Settings** and **Properties > Deployment Assembly**.
- **Servlets returning 500 errors or not found**
  - **Fix**: Make sure you have the `@WebServlet("/path")` annotations correct, or that Tomcat is compiling classes to `WEB-INF/classes`.



