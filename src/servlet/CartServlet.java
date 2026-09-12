package servlet;

import model.CartItem;
import model.Product;
import dao.ProductDao;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("cart.jsp");
            return;
        }

        try {
            switch (action) {
                case "add":
                    addToCart(request, response);
                    break;
                case "remove":
                    removeFromCart(request, response);
                    break;
                case "update":
                    updateCart(request, response);
                    break;
                default:
                    response.sendRedirect("cart.jsp");
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    private void addToCart(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            int id = Integer.parseInt(request.getParameter("id"));
            HttpSession session = request.getSession();
            
            ArrayList<CartItem> cartList = (ArrayList<CartItem>) session.getAttribute("cart-list");
            if (cartList == null) {
                cartList = new ArrayList<>();
                ProductDao pDao = new ProductDao();
                Product p = pDao.getProductById(id);
                if(p != null) {
                    cartList.add(new CartItem(p, 1));
                }
                session.setAttribute("cart-list", cartList);
                response.sendRedirect("product");
            } else {
                boolean exist = false;
                for (CartItem c : cartList) {
                    if (c.getId() == id) {
                        exist = true;
                        out.println("<h3 style='color:red; text-align: center'>Item Already in Cart. <a href='cart.jsp'>GO to Cart Page</a></h3>");
                        return;
                    }
                }
                if (!exist) {
                    ProductDao pDao = new ProductDao();
                    Product p = pDao.getProductById(id);
                    if(p != null) {
                        cartList.add(new CartItem(p, 1));
                    }
                    response.sendRedirect("product");
                }
            }
        }
    }

    private void removeFromCart(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String bookId = request.getParameter("id");
        if (bookId != null) {
            int id = Integer.parseInt(bookId);
            HttpSession session = request.getSession();
            ArrayList<CartItem> cartList = (ArrayList<CartItem>) session.getAttribute("cart-list");
            if (cartList != null) {
                for (CartItem c : cartList) {
                    if (c.getId() == id) {
                        cartList.remove(cartList.indexOf(c));
                        break;
                    }
                }
            }
            response.sendRedirect("cart.jsp");
        } else {
            response.sendRedirect("cart.jsp");
        }
    }

    private void updateCart(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String act = request.getParameter("act"); // inc or dec
        int id = Integer.parseInt(request.getParameter("id"));
        
        HttpSession session = request.getSession();
        ArrayList<CartItem> cartList = (ArrayList<CartItem>) session.getAttribute("cart-list");
        
        if (act != null && id >= 1 && cartList != null) {
            for (CartItem c : cartList) {
                if (c.getId() == id) {
                    int quantity = c.getQuantity();
                    if (act.equals("inc")) {
                        c.setQuantity(quantity + 1);
                    } else if (act.equals("dec") && quantity > 1) {
                        c.setQuantity(quantity - 1);
                    }
                    break;
                }
            }
        }
        response.sendRedirect("cart.jsp");
    }
}
