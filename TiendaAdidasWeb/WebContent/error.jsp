<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<%
    String errorMsg = request.getParameter("msg");
    if (errorMsg == null || errorMsg.trim().isEmpty()) {
        errorMsg = "Ha ocurrido un error inesperado al procesar la solicitud.";
    }
%>

<div class="status-container">
    <div class="status-card error">
        <div class="status-icon">✗</div>
        <h2>Error en la Operación</h2>
        <p class="error-detail"><%= errorMsg %></p>
        <p>Por favor, verifica los datos e inténtalo de nuevo.</p>
        <div class="status-actions">
            <a href="javascript:history.back()" class="btn-secondary">Volver Atrás</a>
            <a href="registro.jsp" class="btn-primary">Registrarse</a>
        </div>
    </div>
</div>

</main>
</body>
</html>
