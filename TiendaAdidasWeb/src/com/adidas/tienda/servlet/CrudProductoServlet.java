package com.adidas.tienda.servlet;

import com.adidas.tienda.dao.ProductoDAO;
import com.adidas.tienda.model.Producto;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class CrudProductoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductoDAO productoDAO;

    @Override
    public void init() throws ServletException {
        productoDAO = new ProductoDAO();
    }

    private boolean validarSesion(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect("login.jsp?error=Debe+iniciar+sesion+para+gestionar+productos");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        if (!validarSesion(request, response)) {
            return;
        }
        
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "edit":
                    cargarProductoEditar(request, response);
                    break;
                case "delete":
                    eliminarProducto(request, response);
                    break;
                case "list":
                default:
                    listarProductosAdmin(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?msg=Error+procesando+operacion+de+productos");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        if (!validarSesion(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("insert".equals(action)) {
                insertarProducto(request, response);
            } else if ("update".equals(action)) {
                actualizarProducto(request, response);
            } else {
                response.sendRedirect("CrudProductoServlet?action=list");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?msg=Error+guardando+cambios+del+producto");
        }
    }

    private void listarProductosAdmin(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Producto> lista = productoDAO.listarTodos();
        request.setAttribute("productos", lista);
        request.getRequestDispatcher("listaProductos.jsp").forward(request, response);
    }

    private void cargarProductoEditar(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Producto producto = productoDAO.buscarPorId(id);
        if (producto != null) {
            request.setAttribute("producto", producto);
            request.getRequestDispatcher("editarProducto.jsp").forward(request, response);
        } else {
            response.sendRedirect("CrudProductoServlet?action=list&error=Producto+no+encontrado");
        }
    }

    private void eliminarProducto(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        productoDAO.eliminar(id);
        response.sendRedirect("CrudProductoServlet?action=list");
    }

    private void insertarProducto(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        String categoria = request.getParameter("categoria");

        Producto nuevo = new Producto(nombre, descripcion, precio, stock, categoria);
        productoDAO.insertar(nuevo);
        response.sendRedirect("CrudProductoServlet?action=list");
    }

    private void actualizarProducto(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        String categoria = request.getParameter("categoria");

        Producto editado = new Producto();
        editado.setIdProducto(id);
        editado.setNombre(nombre);
        editado.setDescripcion(descripcion);
        editado.setPrecio(precio);
        editado.setStock(stock);
        editado.setCategoria(categoria);

        productoDAO.actualizar(editado);
        response.sendRedirect("CrudProductoServlet?action=list");
    }
}
