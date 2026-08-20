package jakarta.lesson_4_jakarta.servlets;

import jakarta.lesson_4_jakarta.repository.BookRepository;
import jakarta.lesson_4_jakarta.entity.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "BookList", urlPatterns = "/book/list")
public class BookListServlet extends HttpServlet {
    BookRepository bookRepository = BookRepository.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Book> bookList = bookRepository.getBooks();
        req.setAttribute("bookList",bookList);
        req.getRequestDispatcher("/html/book_list.jsp").forward(req,resp);
    }



}
