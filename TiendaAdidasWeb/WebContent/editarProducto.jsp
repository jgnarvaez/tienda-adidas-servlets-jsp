<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.adidas.tienda.model.Producto" %>
<%@ page import="com.adidas.tienda.model.Usuario" %>
<%
    // Protección de sesión
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp?error=Por+favor,+inicie+sesion+para+editar+productos");
        return;
    }

    // Obtener producto cargado por el Servlet
    Producto producto = (Producto) request.getAttribute("producto");
    if (producto == null) {
        response.sendRedirect("CrudProductoServlet?action=list&error=No+se+cargaron+datos+de+producto");
        return;
    }
%>
<%@ include file="header.jsp" %>

<div class="form-wrapper">
    <div class="form-card large">
        <div class="back-link-container">
            <a href="CrudProductoServlet?action=list" class="back-link">← Cancelar y Volver</a>
        </div>
        <h2>Editar Producto #<%= producto.getIdProducto() %></h2>
        <p class="form-subtitle">Modifica los detalles del producto en el catálogo</p>

        <form action="CrudProductoServlet?action=update" method="POST" class="adidas-form">
            <!-- Campo oculto con ID -->
            <input type="hidden" name="id" value="<%= producto.getIdProducto() %>">

            <div class="form-group">
                <label for="nombre">Nombre del Producto *</label>
                <input type="text" id="nombre" name="nombre" value="<%= producto.getNombre() %>" required placeholder="Nombre del producto">
            </div>

            <div class="form-group">
                <label for="descripcion">Descripción</label>
                <textarea id="descripcion" name="descripcion" rows="4" placeholder="Descripción..."><%= producto.getDescripcion() %></textarea>
            </div>

            <div class="form-group-row">
                <div class="form-group">
                    <label for="precio">Precio (COP) *</label>
                    <input type="number" id="precio" name="precio" min="0" step="0.01" value="<%= producto.getPrecio() %>" required placeholder="Precio">
                </div>
                <div class="form-group">
                    <label for="stock">Stock Disponible *</label>
                    <input type="number" id="stock" name="stock" min="0" value="<%= producto.getStock() %>" required placeholder="Stock">
                </div>
            </div>

            <div class="form-group">
                <label for="categoria">Categoría *</label>
                <select id="categoria" name="categoria" required>
                    <option value="">Selecciona una categoría</option>
                    <option value="Calzado" <%= "Calzado".equals(producto.getCategoria()) ? "selected" : "" %>>Calzado</option>
                    <option value="Ropa" <%= "Ropa".equals(producto.getCategoria()) ? "selected" : "" %>>Ropa</option>
                    <option value="Accesorios" <%= "Accesorios".equals(producto.getCategoria()) ? "selected" : "" %>>Accesorios</option>
                </select>
            </div>

            <button type="submit" class="btn-primary">Actualizar Producto</button>
        </form>
    </div>
</div>

</main>
</body>
</html>
