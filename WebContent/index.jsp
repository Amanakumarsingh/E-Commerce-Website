<%@page import="model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    User auth = (User) request.getSession().getAttribute("auth");
    if (auth != null) {
        request.setAttribute("person", auth);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Commerce | Home</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link href="css/style.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp"><i class="fa-solid fa-cart-shopping me-2"></i>E-Shop</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item">
                        <a class="nav-link active" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="product?action=list">Products</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="cart.jsp">
                            <i class="fa-solid fa-cart-plus"></i> Cart 
                            <span class="badge bg-danger rounded-pill">
                                ${sessionScope['cart-list'] != null ? sessionScope['cart-list'].size() : 0}
                            </span>
                        </a>
                    </li>
                    <% if (auth == null) { %>
                    <li class="nav-item ms-lg-3">
                        <a class="btn btn-outline-light btn-sm" href="login.jsp">Login</a>
                    </li>
                    <% } else { %>
                    <li class="nav-item dropdown ms-lg-3">
                        <a class="nav-link dropdown-toggle text-white" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="fa-solid fa-user"></i> <%= auth.getUsername() %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <% if("admin".equals(auth.getRole())) { %>
                                <li><a class="dropdown-item" href="admin.jsp">Dashboard</a></li>
                            <% } %>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="user?action=logout">Logout</a></li>
                        </ul>
                    </li>
                    <% } %>
                </ul>
            </div>
        </div>
    </nav>

    <main>
        <!-- Hero Section -->
        <div class="bg-primary text-white py-5 text-center">
            <div class="container py-5">
                <h1 class="display-4 fw-bold">Welcome to E-Shop</h1>
                <p class="lead mb-4">Discover the best products at unbeatable prices.</p>
                <a href="product?action=list" class="btn btn-light btn-lg px-4 rounded-pill fw-bold">Shop Now</a>
            </div>
        </div>

        <!-- Featured Categories -->
        <div class="container py-5">
            <h2 class="text-center mb-4 fw-bold">Shop by Category</h2>
            <div class="row g-4 justify-content-center">
                <div class="col-md-4">
                    <a href="product?action=category&category=Electronics" class="text-decoration-none">
                        <div class="card bg-dark text-white border-0 overflow-hidden rounded-3 shadow-sm product-card">
                            <img src="https://images.unsplash.com/photo-1498049794561-7780e7231661?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" class="card-img opacity-50" alt="Electronics" style="height: 200px; object-fit: cover;">
                            <div class="card-img-overlay d-flex align-items-center justify-content-center">
                                <h3 class="card-title fw-bold">Electronics</h3>
                            </div>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="product?action=category&category=Fashion" class="text-decoration-none">
                        <div class="card bg-dark text-white border-0 overflow-hidden rounded-3 shadow-sm product-card">
                            <img src="https://images.unsplash.com/photo-1445205170230-053b83016050?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" class="card-img opacity-50" alt="Fashion" style="height: 200px; object-fit: cover;">
                            <div class="card-img-overlay d-flex align-items-center justify-content-center">
                                <h3 class="card-title fw-bold">Fashion</h3>
                            </div>
                        </div>
                    </a>
                </div>











































































                
                <div class="col-md-4">
                    <a href="product?action=category&category=Home" class="text-decoration-none">
                        <div class="card bg-dark text-white border-0 overflow-hidden rounded-3 shadow-sm product-card">
                            <img src="https://images.unsplash.com/photo-1556020685-e631933fdd5e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" class="card-img opacity-50" alt="Home" style="height: 200px; object-fit: cover;">
                            <div class="card-img-overlay d-flex align-items-center justify-content-center">
                                <h3 class="card-title fw-bold">Home</h3>
                            </div>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="footer text-center">
        <div class="container">
            <p class="mb-0">&copy; 2026 E-Shop. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap & jQuery JS -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/script.js"></script>
</body>
</html>
