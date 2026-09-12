<%@page import="model.Product"%>
<%@page import="java.util.List"%>
<%@page import="model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    User auth = (User) request.getSession().getAttribute("auth");
    if (auth != null) {
        request.setAttribute("person", auth);
    }
    List<Product> products = (List<Product>) request.getAttribute("listProduct");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Commerce | Products</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="css/style.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp"><i class="fa-solid fa-cart-shopping me-2"></i>E-Shop</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link active" href="product?action=list">Products</a></li>
                    <li class="nav-item">
                        <a class="nav-link" href="cart.jsp">
                            <i class="fa-solid fa-cart-plus"></i> Cart 
                            <span class="badge bg-danger rounded-pill">
                                ${sessionScope['cart-list'] != null ? sessionScope['cart-list'].size() : 0}
                            </span>
                        </a>
                    </li>
                    <% if (auth == null) { %>
                    <li class="nav-item ms-lg-3"><a class="btn btn-outline-light btn-sm" href="login.jsp">Login</a></li>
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

    <main class="container py-5">
        <div class="row mb-4 align-items-center">
            <div class="col-md-6">
                <h2 class="fw-bold">Our Products</h2>
            </div>
            <div class="col-md-6">
                <form action="product" method="get" class="d-flex">
                    <input type="hidden" name="action" value="search">
                    <input class="form-control me-2 rounded-pill" type="search" name="keyword" placeholder="Search products..." required>
                    <button class="btn btn-outline-primary rounded-pill px-4" type="submit">Search</button>
                </form>
            </div>
        </div>

        <div class="row mb-4">
            <div class="col-12 text-center">
                <a href="product?action=list" class="btn btn-outline-secondary rounded-pill me-2 mb-2">All</a>
                <a href="product?action=category&category=Electronics" class="btn btn-outline-secondary rounded-pill me-2 mb-2">Electronics</a>
                <a href="product?action=category&category=Fashion" class="btn btn-outline-secondary rounded-pill me-2 mb-2">Fashion</a>
                <a href="product?action=category&category=Home" class="btn btn-outline-secondary rounded-pill me-2 mb-2">Home</a>
            </div>
        </div>

        <div class="row g-4">
            <% 
            if(products != null && !products.isEmpty()) {
                for(Product p : products) { 
            %>
            <div class="col-md-4 col-lg-3">
                <div class="card h-100 border-0 shadow-sm product-card">
                    <img src="<%= p.getImage() %>" class="card-img-top" alt="<%= p.getName() %>">
                    <div class="card-body d-flex flex-column">
                        <div class="d-flex justify-content-between mb-2">
                            <h5 class="card-title fw-bold mb-0 text-truncate" title="<%= p.getName() %>"><%= p.getName() %></h5>
                            <span class="badge bg-primary text-white">$<%= String.format("%.2f", p.getPrice()) %></span>
                        </div>
                        <p class="card-text text-muted small flex-grow-1"><%= p.getDescription() %></p>
                        <div class="mt-auto">
                            <a href="cart?action=add&id=<%= p.getId() %>" class="btn btn-dark w-100 rounded-pill"><i class="fa-solid fa-cart-plus me-2"></i>Add to Cart</a>
                        </div>
                    </div>
                </div>
            </div>
            <% 
                } 
            } else { 
            %>
            <div class="col-12 text-center py-5">
                <h4 class="text-muted">No products found.</h4>
            </div>
            <% } %>
        </div>
    </main>

    <footer class="footer text-center">
        <div class="container">
            <p class="mb-0">&copy; 2026 E-Shop. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/script.js"></script>
</body>
</html>
