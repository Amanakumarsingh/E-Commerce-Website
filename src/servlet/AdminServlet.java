package servlet;

import dao.ProductDao;
import model.Product;
import model.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDao productDao;

    public void init() {
        productDao = new ProductDao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("admin.jsp");
            return;
        }

        switch (action) {
            case "delete":
                deleteProduct(request, response);
                break;
            default:
                response.sendRedirect("admin.jsp");
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addProduct(request, response);
        } else if ("update".equals(action)) {
            updateProduct(request, response);
        }
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession();
        User auth = (User) session.getAttribute("auth");
        return auth != null && "admin".equals(auth.getRole());
    }

    private void addProduct(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Product p = new Product();
        p.setName(request.getParameter("name"));
        p.setDescription(request.getParameter("description"));
        p.setPrice(Double.parseDouble(request.getParameter("price")));
        p.setCategory(request.getParameter("category"));
        p.setImage(request.getParameter("image"));

        productDao.addProduct(p);
        response.sendRedirect("admin.jsp?msg=added");
    }

    private void updateProduct(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Product p = new Product();
        p.setId(Integer.parseInt(request.getParameter("id")));
        p.setName(request.getParameter("name"));
        p.setDescription(request.getParameter("description"));
        p.setPrice(Double.parseDouble(request.getParameter("price")));
        p.setCategory(request.getParameter("category"));
        p.setImage(request.getParameter("image"));

        productDao.updateProduct(p);
        response.sendRedirect("admin.jsp?msg=updated");
    }

    private void deleteProduct(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        productDao.deleteProduct(id);
        response.sendRedirect("admin.jsp?msg=deleted");
    }
}
