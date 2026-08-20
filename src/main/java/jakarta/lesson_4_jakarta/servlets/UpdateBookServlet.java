package jakarta.lesson_4_jakarta.servlets;

import jakarta.lesson_4_jakarta.repository.BookRepository;
import jakarta.lesson_4_jakarta.entity.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "Update", urlPatterns = "/book/update/*")
public class UpdateBookServlet extends HttpServlet {

    BookRepository bookRepository=BookRepository.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id= Integer.parseInt(req.getPathInfo().substring(1));
        Book currentBook = bookRepository.getById(id);
        req.setAttribute("book",currentBook);
        req.getRequestDispatcher("/html/book_update.jsp").forward(req, resp);
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = req.getParameter("title");
        String author = req.getParameter("author");
        int pages = Integer.parseInt(req.getParameter("pages"));
        int id= Integer.parseInt(req.getPathInfo().substring(1));
        bookRepository.updateBook(new Book(id,title,author,pages));
        resp.sendRedirect("/book/list");
    }
}
