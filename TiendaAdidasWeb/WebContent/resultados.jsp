<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.adidas.tienda.model.Producto" %>
<%
    List<Producto> resultados = (List<Producto>) request.getAttribute("resultados");
    if (resultados == null) {
        response.sendRedirect("buscarProductos.jsp");
        return;
    }

    String bNombre = (String) request.getAttribute("busqueda_nombre");
    String bCategoria = (String) request.getAttribute("busqueda_categoria");
    String bPrecioMin = (String) request.getAttribute("busqueda_precioMin");
    String bPrecioMax = (String) request.getAttribute("busqueda_precioMax");
%>
<%! 
    public String formatearPrecio(double precio) {
        java.text.NumberFormat nf = java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO"));
        return nf.format(precio);
    }
%>
<%@ include file="header.jsp" %>

<div class="container-fluid">
    <div class="page-header-section search-results-header">
        <div>
            <h1>Resultados de Búsqueda</h1>
            <p>Se encontraron <%= resultados.size() %> coincidencia(s)</p>
        </div>
        <a href="buscarProductos.jsp" class="btn-secondary">Nueva Búsqueda</a>
    </div>

    <!-- Resumen de Filtros Aplicados -->
    <div class="filters-summary">
        <span>Filtros aplicados:</span>
        <% if (bNombre != null && !bNombre.trim().isEmpty()) { %>
            <span class="filter-badge">Nombre: <strong><%= bNombre %></strong></span>
        <% } %>
        <% if (bCategoria != null && !bCategoria.trim().isEmpty()) { %>
            <span class="filter-badge">Categoría: <strong><%= bCategoria %></strong></span>
        <% } %>
        <% if (bPrecioMin != null && !bPrecioMin.trim().isEmpty()) { %>
            <span class="filter-badge">Precio Mín: <strong><%= formatearPrecio(Double.parseDouble(bPrecioMin)) %></strong></span>
        <% } %>
        <% if (bPrecioMax != null && !bPrecioMax.trim().isEmpty()) { %>
            <span class="filter-badge">Precio Máx: <strong><%= formatearPrecio(Double.parseDouble(bPrecioMax)) %></strong></span>
        <% } %>
        <% if ((bNombre == null || bNombre.trim().isEmpty()) && 
               (bCategoria == null || bCategoria.trim().isEmpty() || bCategoria.equals("Todas")) && 
               (bPrecioMin == null || bPrecioMin.trim().isEmpty()) && 
               (bPrecioMax == null || bPrecioMax.trim().isEmpty())) { %>
            <span class="filter-badge">Ninguno (Listando todo)</span>
        <% } %>
    </div>

    <div class="table-responsive-wrapper">
        <table class="adidas-table search-results-table">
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
                <% if (resultados.isEmpty()) { %>
                    <tr>
                        <td colspan="7" class="empty-table-msg">
                            No se encontraron productos que coincidan con los filtros ingresados. 
                            <br><a href="buscarProductos.jsp" style="color: var(--adidas-black); text-decoration: underline; font-weight: 600;">Intentar de nuevo</a>
                        </td>
                    </tr>
                <% } else { %>
                    <% for (Producto p : resultados) { %>
                        <tr>
                            <td><%= p.getIdProducto() %></td>
                            <td class="product-name-col"><%= p.getNombre() %></td>
                            <td><%= p.getDescripcion() %></td>
                            <td class="price-col"><%= formatearPrecio(p.getPrecio()) %></td>
                            <td>
                                <span class="stock-badge <%= p.getStock() > 0 ? "in-stock" : "out-of-stock" %>">
                                    <%= p.getStock() > 0 ? p.getStock() + " uds" : "Agotado" %>
                                </span>
                            </td>
                            <td><span class="category-tag"><%= p.getCategoria() %></span></td>
                            <td class="actions-col">
                                <a href="CrudProductoServlet?action=edit&id=<%= p.getIdProducto() %>" class="btn-action edit">Editar</a>
                                <a href="CrudProductoServlet?action=delete&id=<%= p.getIdProducto() %>" class="btn-action delete" onclick="return confirm('¿Eliminar producto?');">Eliminar</a>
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
