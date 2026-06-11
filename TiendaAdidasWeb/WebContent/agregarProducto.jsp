<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.adidas.tienda.model.Usuario" %>
<%
    // Protección de sesión
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp?error=Por+favor,+inicie+sesion+para+agregar+productos");
        return;
    }
%>
<%@ include file="header.jsp" %>

<div class="form-wrapper">
    <div class="form-card large">
        <div class="back-link-container">
            <a href="CrudProductoServlet?action=list" class="back-link">← Volver al Inventario</a>
        </div>
        <h2>Agregar Nuevo Producto</h2>
        <p class="form-subtitle">Ingresa los datos para registrar un nuevo producto en la tienda Adidas</p>

        <form action="CrudProductoServlet?action=insert" method="POST" class="adidas-form">
            <div class="form-group">
                <label for="nombre">Nombre del Producto *</label>
                <input type="text" id="nombre" name="nombre" required placeholder="Ej. Ultraboost Light">
            </div>

            <div class="form-group">
                <label for="descripcion">Descripción</label>
                <textarea id="descripcion" name="descripcion" rows="4" placeholder="Escribe detalles del producto, materiales, tecnologías..."></textarea>
            </div>

            <div class="form-group-row">
                <div class="form-group">
                    <label for="precio">Precio (COP) *</label>
                    <input type="number" id="precio" name="precio" min="0" step="0.01" required placeholder="Ej. 450000">
                </div>
                <div class="form-group">
                    <label for="stock">Stock Inicial *</label>
                    <input type="number" id="stock" name="stock" min="0" required placeholder="Ej. 15">
                </div>
            </div>

            <div class="form-group">
                <label for="categoria">Categoría *</label>
                <select id="categoria" name="categoria" required>
                    <option value="">Selecciona una categoría</option>
                    <option value="Calzado">Calzado</option>
                    <option value="Ropa">Ropa</option>
                    <option value="Accesorios">Accesorios</option>
                </select>
            </div>

            <button type="submit" class="btn-primary">Registrar Producto</button>
        </form>
    </div>
</div>

</main>
</body>
</html>
