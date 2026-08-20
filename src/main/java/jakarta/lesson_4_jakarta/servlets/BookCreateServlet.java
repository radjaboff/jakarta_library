package jakarta.lesson_4_jakarta.servlets;

import jakarta.lesson_4_jakarta.repository.BookRepository;
import jakarta.lesson_4_jakarta.entity.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "BookCreate", urlPatterns = "/book/create")
public class BookCreateServlet extends HttpServlet {
    BookRepository bookRepository=BookRepository.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            req.getRequestDispatcher("/html/book_create.jsp").forward(req,resp);
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = req.getParameter("title");
        String author = req.getParameter("author");
        int pages = Integer.parseInt(req.getParameter("pages"));
        bookRepository.addBook(Book.builder().title(title).author(author).pages(pages).build());
        resp.sendRedirect("/home");
    }
}
