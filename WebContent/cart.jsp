<%@page import="model.CartItem"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    User auth = (User) request.getSession().getAttribute("auth");
    if (auth != null) {
        request.setAttribute("person", auth);
    }
    ArrayList<CartItem> cartList = (ArrayList<CartItem>) session.getAttribute("cart-list");
    double total = 0;
    if (cartList != null) {
        for (CartItem c : cartList) {
            total += c.getTotalPrice();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Commerce | Cart</title>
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
                    <li class="nav-item"><a class="nav-link" href="product?action=list">Products</a></li>
                    <li class="nav-item">
                        <a class="nav-link active" href="cart.jsp">
                            <i class="fa-solid fa-cart-plus"></i> Cart 
                            <span class="badge bg-danger rounded-pill">
                                <%= (cartList != null) ? cartList.size() : 0 %>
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
        <h2 class="fw-bold mb-4">Shopping Cart</h2>
        
        <% if(cartList != null && !cartList.isEmpty()) { %>
        <div class="row">
            <div class="col-lg-8">
                <div class="card border-0 shadow-sm mb-4">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th scope="col">Product</th>
                                        <th scope="col">Price</th>
                                        <th scope="col" class="text-center">Quantity</th>
                                        <th scope="col" class="text-end">Total</th>
                                        <th scope="col"></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for(CartItem c : cartList) { %>
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <img src="<%= c.getImage() %>" alt="<%= c.getName() %>" class="rounded" style="width: 50px; height: 50px; object-fit: cover;">
                                                <div class="ms-3">
                                                    <p class="mb-0 fw-bold"><%= c.getName() %></p>
                                                    <small class="text-muted"><%= c.getCategory() %></small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>$<%= String.format("%.2f", c.getPrice()) %></td>
                                        <td>
                                            <div class="d-flex justify-content-center align-items-center">
                                                <a href="cart?action=update&act=dec&id=<%= c.getId() %>" class="btn btn-sm btn-outline-secondary"><i class="fa-solid fa-minus"></i></a>
                                                <span class="mx-3 fw-bold"><%= c.getQuantity() %></span>
                                                <a href="cart?action=update&act=inc&id=<%= c.getId() %>" class="btn btn-sm btn-outline-secondary"><i class="fa-solid fa-plus"></i></a>
                                            </div>
                                        </td>
                                        <td class="text-end fw-bold">$<%= String.format("%.2f", c.getTotalPrice()) %></td>
                                        <td class="text-end">
                                            <a href="cart?action=remove&id=<%= c.getId() %>" class="btn btn-sm btn-danger"><i class="fa-solid fa-trash"></i></a>
                                        </td>
                                    </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <h4 class="fw-bold mb-4">Order Summary</h4>
                        <div class="d-flex justify-content-between mb-3">
                            <span>Subtotal</span>
                            <span class="fw-bold">$<%= String.format("%.2f", total) %></span>
                        </div>
                        <div class="d-flex justify-content-between mb-3">
                            <span>Shipping</span>
                            <span class="fw-bold text-success">Free</span>
                        </div>
                        <hr>
                        <div class="d-flex justify-content-between mb-4">
                            <span class="fw-bold fs-5">Total</span>
                            <span class="fw-bold fs-5 text-primary">$<%= String.format("%.2f", total) %></span>
                        </div>
                        <% if(auth != null) { %>
                            <button class="btn btn-primary w-100 rounded-pill fw-bold py-2">Proceed to Checkout</button>
                        <% } else { %>
                            <a href="login.jsp" class="btn btn-warning w-100 rounded-pill fw-bold py-2">Login to Checkout</a>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
        <% } else { %>
        <div class="text-center py-5">
            <i class="fa-solid fa-cart-shopping fa-5x text-muted mb-4"></i>
            <h3>Your cart is empty!</h3>
            <p class="text-muted">Browse our categories and discover our best deals!</p>
            <a href="product?action=list" class="btn btn-primary rounded-pill px-4 mt-3">Start Shopping</a>
        </div>
        <% } %>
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
