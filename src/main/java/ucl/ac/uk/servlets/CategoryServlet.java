package ucl.ac.uk.servlets;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;
import ucl.ac.uk.model.CategoryManager;

@WebServlet("/category")
public class CategoryServlet extends HttpServlet {
    private final CategoryManager categoryManager = CategoryManager.getInstance();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String categoryName = request.getParameter("category");

        if (action != null && categoryName != null && !categoryName.trim().isEmpty()) {
            switch (action) {
                case "add":
                    categoryManager.addCategory(categoryName.trim());
                    break;
                case "delete":
                    categoryManager.deleteCategory(categoryName.trim());
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
                    return;
            }
        }
        response.sendRedirect("categories.jsp");
    }
}
