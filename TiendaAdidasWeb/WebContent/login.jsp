<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<%
    String error = (String) request.getAttribute("error");
    String loginErrorQuery = request.getParameter("error"); // También capturar si viene por redirect query param
    if (error == null && loginErrorQuery != null) {
        error = loginErrorQuery;
    }
    
    // Buscar la cookie de "Recordarme"
    String emailCookie = "";
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("remember_email".equals(c.getName())) {
                emailCookie = c.getValue();
                break;
            }
        }
    }
%>

<div class="form-wrapper">
    <div class="form-card">
        <h2>Iniciar Sesión</h2>
        <p class="form-subtitle">Ingresa a tu cuenta oficial de Adidas</p>

        <% if (error != null) { %>
            <div class="alert-box error">
                <strong>Error:</strong> <%= error %>
            </div>
        <% } %>

        <form action="LoginServlet" method="POST" class="adidas-form">
            <div class="form-group">
                <label for="email">Correo Electrónico *</label>
                <input type="email" id="email" name="email" value="<%= emailCookie %>" required placeholder="ejemplo@adidas.com">
            </div>

            <div class="form-group">
                <label for="password">Contraseña *</label>
                <input type="password" id="password" name="password" required placeholder="Ingresa tu contraseña">
            </div>

            <div class="form-group checkbox-group remember-me">
                <input type="checkbox" id="remember" name="remember" value="true" <%= !emailCookie.isEmpty() ? "checked" : "" %>>
                <label for="remember">Recordarme en este equipo</label>
            </div>

            <button type="submit" class="btn-primary">Ingresar</button>
        </form>

        <div class="form-footer">
            ¿No tienes una cuenta aún? <a href="registro.jsp">Regístrate aquí</a>
        </div>
    </div>
</div>

</main>
</body>
</html>
