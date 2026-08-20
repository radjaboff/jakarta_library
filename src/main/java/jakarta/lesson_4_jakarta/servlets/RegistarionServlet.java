package jakarta.lesson_4_jakarta.servlets;

import jakarta.lesson_4_jakarta.entity.Book;
import jakarta.lesson_4_jakarta.entity.User;
import jakarta.lesson_4_jakarta.repository.UserRepository;
import jakarta.lesson_4_jakarta.service.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "Registration", urlPatterns = "/register")
public class RegistarionServlet extends HttpServlet {

   UserRepository userRepository = UserRepository.getInstance();


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            req.getRequestDispatcher("/html/registration.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fullName = req.getParameter("fullName");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        userRepository.addUser(User.builder().fullName(fullName).username(username).password(password).build());
        resp.sendRedirect("/login");
    }
}
