<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.adidas.tienda.model.Producto" %>
<%
    // Obtener la lista del request
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    
    // Si acceden directamente a productos.jsp sin pasar por el servlet, redirigir
    if (productos == null) {
        response.sendRedirect("ProductoServlet");
        return;
    }
%>

<%! 
    // Declaración JSP obligatoria según requisitos
    public String formatearPrecio(double precio) {
        // Formatear a pesos colombianos
        java.text.NumberFormat nf = java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO"));
        return nf.format(precio);
    }
%>

<%@ include file="header.jsp" %>

<div class="container-fluid">
    <div class="page-header-section">
        <h1>Catálogo de Productos</h1>
        <p>Explora la colección más reciente de Adidas Colombia</p>
    </div>

    <div class="table-responsive-wrapper">
        <table class="adidas-table">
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
                        <td colspan="7" class="empty-table-msg">No hay productos disponibles en este momento.</td>
                    </tr>
                <% } else { %>
                    <% for (Producto p : productos) { %>
                        <tr>
                            <td><%= p.getIdProducto() %></td>
                            <td class="product-name-col"><%= p.getNombre() %></td>
                            <td><%= p.getDescripcion() %></td>
                            <td class="price-col"><%= formatearPrecio(p.getPrecio()) %></td>
                            <td>
                                <span class="stock-badge <%= p.getStock() > 10 ? "in-stock" : "low-stock" %>">
                                    <%= p.getStock() %> uds
                                </span>
                            </td>
                            <td><span class="category-tag"><%= p.getCategoria() %></span></td>
                            <td class="actions-col">
                                <a href="CrudProductoServlet?action=edit&id=<%= p.getIdProducto() %>" class="btn-action edit" title="Editar">Editar</a>
                                <a href="CrudProductoServlet?action=delete&id=<%= p.getIdProducto() %>" class="btn-action delete" onclick="return confirm('¿Seguro que deseas eliminar este producto?');" title="Eliminar">Eliminar</a>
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
