<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.adidas.tienda.model.Producto" %>
<%@ page import="com.adidas.tienda.model.Usuario" %>
<%
    // Protección de sesión
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp?error=Por+favor,+inicie+sesion+para+el+area+administrativa");
        return;
    }

    // Obtener la lista
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    if (productos == null) {
        response.sendRedirect("CrudProductoServlet?action=list");
        return;
    }
%>
<%! 
    public String formatearPrecio(double precio) {
        java.text.NumberFormat nf = java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO"));
        return nf.format(precio);
    }
%>
<%@ include file="header.jsp" %>

<div class="container-fluid">
    <div class="page-header-section admin-header">
        <div>
            <h1>Administración de Inventario</h1>
            <p>Control de existencias y catálogo de productos</p>
        </div>
        <a href="agregarProducto.jsp" class="btn-primary btn-add">+ Agregar Nuevo Producto</a>
    </div>

    <div class="table-responsive-wrapper">
        <table class="adidas-table admin-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Descripción</th>
                    <th>Precio</th>
                    <th>Stock</th>
                    <th>Categoría</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <% if (productos.isEmpty()) { %>
                    <tr>
                        <td colspan="7" class="empty-table-msg">No hay productos registrados en el inventario.</td>
                    </tr>
                <% } else { %>
                    <% for (Producto p : productos) { %>
                        <tr>
                            <td><strong>#<%= p.getIdProducto() %></strong></td>
                            <td class="product-name-col"><%= p.getNombre() %></td>
                            <td class="desc-col"><%= p.getDescripcion() %></td>
                            <td class="price-col"><%= formatearPrecio(p.getPrecio()) %></td>
                            <td>
                                <span class="stock-badge <%= p.getStock() > 5 ? "in-stock" : "low-stock" %>">
                                    <%= p.getStock() %> unidades
                                </span>
                            </td>
                            <td><span class="category-tag"><%= p.getCategoria() %></span></td>
                            <td class="actions-col">
                                <div class="action-btn-group">
                                    <a href="CrudProductoServlet?action=edit&id=<%= p.getIdProducto() %>" class="btn-action edit">Editar</a>
                                    <a href="CrudProductoServlet?action=delete&id=<%= p.getIdProducto() %>" class="btn-action delete" onclick="return confirm('¿Está seguro de eliminar el producto &quot;<%= p.getNombre() %>&quot;?');">Eliminar</a>
                                </div>
                            </td>
                        </tr>
                    <% } %>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

</main>
</body>
</html>
