package jakarta.lesson_4_jakarta.servlets;

import jakarta.lesson_4_jakarta.entity.Book;
import jakarta.lesson_4_jakarta.entity.User;
import jakarta.lesson_4_jakarta.repository.BookRepository;
import jakarta.lesson_4_jakarta.repository.UserRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "Login", urlPatterns = "/login")
public class LoginServlet extends HttpServlet {

    UserRepository userRepository = UserRepository.getInstance();


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            req.getRequestDispatcher("/html/login.jsp").forward(req,resp);
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        User user = userRepository.getByUserName(username);
        if (user == null || !user.getPassword().equals(password)) {
            resp.sendRedirect("/login");
        } else {
            req.getSession().setAttribute("username", user.getUsername());
            req.getSession().setMaxInactiveInterval(60 * 60); // Set session timeout to 1 hour
            resp.sendRedirect("/home");
        }


    }
}
