package servlet;

import dao.ProductDao;
import model.Product;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/product")
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDao productDao;

    public void init() {
        productDao = new ProductDao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "search":
                    searchProducts(request, response);
                    break;
                case "category":
                    filterByCategory(request, response);
                    break;
                case "list":
                default:
                    listProducts(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    private void listProducts(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Product> listProduct = productDao.getAllProducts();
        request.setAttribute("listProduct", listProduct);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }

    private void filterByCategory(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String category = request.getParameter("category");
        List<Product> listProduct;
        if (category != null && !category.isEmpty()) {
            listProduct = productDao.getProductsByCategory(category);
        } else {
            listProduct = productDao.getAllProducts();
        }
        request.setAttribute("listProduct", listProduct);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }

    private void searchProducts(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Product> listProduct = productDao.searchProducts(keyword);
        request.setAttribute("listProduct", listProduct);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
}
