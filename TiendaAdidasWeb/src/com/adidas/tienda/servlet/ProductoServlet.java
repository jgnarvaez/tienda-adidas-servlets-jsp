package com.adidas.tienda.servlet;

import com.adidas.tienda.dao.ProductoDAO;
import com.adidas.tienda.model.Producto;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ProductoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductoDAO productoDAO;

    @Override
    public void init() throws ServletException {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Producto> lista = productoDAO.listarTodos();
        request.setAttribute("productos", lista);
        request.getRequestDispatcher("productos.jsp").forward(request, response);
    }
}
