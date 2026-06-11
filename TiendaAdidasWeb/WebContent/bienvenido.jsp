<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.adidas.tienda.model.Usuario" %>
<%
    // Protección de sesión
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp?error=Por+favor,+inicie+sesion+primero");
        return;
    }
%>
<%@ include file="header.jsp" %>

<div class="welcome-container">
    <div class="welcome-card">
        <span class="badge">Mi Perfil Adidas</span>
        <h1>¡Hola, <%= usuario.getNombreCompleto() %>!</h1>
        <p class="welcome-message">Te damos la bienvenida a la plataforma administrativa y catálogo de Adidas Colombia.</p>
        
        <div class="user-details-grid">
            <div class="detail-item">
                <span class="detail-label">Nombre Completo</span>
                <span class="detail-value"><%= usuario.getNombreCompleto() %></span>
            </div>
            <div class="detail-item">
                <span class="detail-label">Correo Electrónico</span>
                <span class="detail-value"><%= usuario.getEmail() %></span>
            </div>
            <div class="detail-item">
                <span class="detail-label">Teléfono</span>
                <span class="detail-value"><%= (usuario.getTelefono() == null || usuario.getTelefono().isEmpty()) ? "No registrado" : usuario.getTelefono() %></span>
            </div>
            <div class="detail-item">
                <span class="detail-label">Ciudad</span>
                <span class="detail-value"><%= usuario.getCiudad() %></span>
            </div>
            <div class="detail-item full-width">
                <span class="detail-label">Fecha de Registro en el Sistema</span>
                <span class="detail-value"><%= usuario.getFechaRegistro() != null ? usuario.getFechaRegistro() : "Ahora mismo" %></span>
            </div>
        </div>

        <div class="welcome-actions">
            <a href="ProductoServlet" class="btn-primary">Ver Catálogo de Productos</a>
            <a href="CrudProductoServlet?action=list" class="btn-secondary">Administrar Inventario (CRUD)</a>
            <a href="LogoutServlet" class="btn-tertiary">Cerrar Sesión</a>
        </div>
    </div>
</div>

</main>
</body>
</html>
