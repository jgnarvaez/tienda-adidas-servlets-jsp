package com.adidas.tienda.servlet;

import com.adidas.tienda.dao.UsuarioDAO;
import com.adidas.tienda.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegistroServlet extends HttpServlet {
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

        String nombreCompleto = request.getParameter("nombre");
        String email = request.getParameter("email");
        String contrasena = request.getParameter("password");
        String confirmarContrasena = request.getParameter("confirm_password");
        String telefono = request.getParameter("telefono");
        String ciudad = request.getParameter("ciudad");
        String terminos = request.getParameter("terminos");

        // Validaciones en servidor
        if (nombreCompleto == null || email == null || contrasena == null || confirmarContrasena == null || terminos == null
                || nombreCompleto.trim().isEmpty() || email.trim().isEmpty() || contrasena.trim().isEmpty()) {
            response.sendRedirect("error.jsp?msg=Campos+obligatorios+vacios");
            return;
        }

        if (!contrasena.equals(confirmarContrasena)) {
            response.sendRedirect("error.jsp?msg=Las+contrasenas+no+coinciden");
            return;
        }

        Usuario nuevoUsuario = new Usuario(nombreCompleto, email, contrasena, telefono, ciudad);
        boolean registrado = usuarioDAO.registrar(nuevoUsuario);

        if (registrado) {
            response.sendRedirect("exito.jsp");
        } else {
            response.sendRedirect("error.jsp?msg=El+correo+ya+esta+registrado");
        }
    }
}
