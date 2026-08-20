package jakarta.lesson_4_jakarta.servlets;

import jakarta.lesson_4_jakarta.repository.BookRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "Delete", urlPatterns = "/book/delete/*")
public class DeleteBookServlet extends HttpServlet {
    BookRepository bookRepository=BookRepository.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id= Integer.parseInt(req.getPathInfo().substring(1));
         bookRepository.deleteBook(id);
        resp.sendRedirect("/book/list");
    }
}
