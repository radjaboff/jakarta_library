package jakarta.lesson_4_jakarta.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
@WebFilter(urlPatterns = {"/*"})
public class Myfilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse  response = (HttpServletResponse) resp;
        String username = (String) request.getSession().getAttribute("username");
        String requestURI = request.getRequestURI();

        if (requestURI.endsWith(".css") || requestURI.endsWith(".js")) {
            chain.doFilter(request, response);
            return;
        }


        if (    requestURI.equals("/home") || requestURI.equals("/register") || requestURI.equals("/login" )  || requestURI.equals("/logout") )  {
            chain.doFilter(request, response);
        }else {
            if( username == null ) {
                response.sendRedirect("/login");
            } else {
                chain.doFilter(request, response);
            }
        }

    }
}
