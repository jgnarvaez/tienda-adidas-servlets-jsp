package com.adidas.tienda.servlet;

import com.adidas.tienda.dao.ProductoDAO;
import com.adidas.tienda.model.Producto;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class BuscarServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductoDAO productoDAO;

    @Override
    public void init() throws ServletException {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String categoria = request.getParameter("categoria");
        String precioMinStr = request.getParameter("precioMin");
        String precioMaxStr = request.getParameter("precioMax");

        Double precioMin = null;
        Double precioMax = null;

        try {
            if (precioMinStr != null && !precioMinStr.trim().isEmpty()) {
                precioMin = Double.parseDouble(precioMinStr);
            }
        } catch (NumberFormatException e) {
            // Ignorar o registrar error
        }

        try {
            if (precioMaxStr != null && !precioMaxStr.trim().isEmpty()) {
                precioMax = Double.parseDouble(precioMaxStr);
            }
        } catch (NumberFormatException e) {
            // Ignorar o registrar error
        }

        List<Producto> resultados = productoDAO.buscar(nombre, categoria, precioMin, precioMax);

        request.setAttribute("resultados", resultados);
        request.setAttribute("busqueda_nombre", nombre);
        request.setAttribute("busqueda_categoria", categoria);
        request.setAttribute("busqueda_precioMin", precioMinStr);
        request.setAttribute("busqueda_precioMax", precioMaxStr);

        request.getRequestDispatcher("resultados.jsp").forward(request, response);
    }
}
