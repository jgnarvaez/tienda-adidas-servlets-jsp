package com.adidas.tienda.servlet;

import com.adidas.tienda.dao.UsuarioDAO;
import com.adidas.tienda.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UsuarioDAO usuarioDAO;

    @Override
    public void init() throws ServletException {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String contrasena = request.getParameter("password");
        String remember = request.getParameter("remember");

        Usuario usuario = usuarioDAO.validarLogin(email, contrasena);

        if (usuario != null) {
            // Crear sesión
            HttpSession session = request.getSession(true);
            session.setAttribute("usuario", usuario);

            // Recordar usuario usando cookies si se marcó la opción (opcional pero profesional)
            if (remember != null) {
                Cookie cookieEmail = new Cookie("remember_email", email);
                cookieEmail.setMaxAge(60 * 60 * 24 * 7); // 7 días
                response.addCookie(cookieEmail);
            } else {
                Cookie cookieEmail = new Cookie("remember_email", "");
                cookieEmail.setMaxAge(0); // Eliminar
                response.addCookie(cookieEmail);
            }

            response.sendRedirect("bienvenido.jsp");
        } else {
            // Si hay error, enviar mensaje y hacer forward
            request.setAttribute("error", "Credenciales incorrectas");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
