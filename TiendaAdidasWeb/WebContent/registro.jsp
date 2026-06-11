<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<div class="form-wrapper">
    <div class="form-card">
        <h2>Registro de Usuario</h2>
        <p class="form-subtitle">Únete al club Adidas y obtén beneficios exclusivos</p>
        
        <form action="RegistroServlet" method="POST" onsubmit="return validarRegistro(event);" class="adidas-form">
            <div class="form-group">
                <label for="nombre">Nombre Completo *</label>
                <input type="text" id="nombre" name="nombre" required placeholder="Escribe tu nombre completo">
            </div>

            <div class="form-group">
                <label for="email">Correo Electrónico *</label>
                <input type="email" id="email" name="email" required placeholder="ejemplo@adidas.com">
            </div>

            <div class="form-group-row">
                <div class="form-group">
                    <label for="password">Contraseña *</label>
                    <input type="password" id="password" name="password" required placeholder="Crea una contraseña">
                </div>
                <div class="form-group">
                    <label for="confirm_password">Confirmar Contraseña *</label>
                    <input type="password" id="confirm_password" name="confirm_password" required placeholder="Repite tu contraseña">
                </div>
            </div>

            <div class="form-group-row">
                <div class="form-group">
                    <label for="telefono">Teléfono</label>
                    <input type="tel" id="telefono" name="telefono" placeholder="Ej: 3001234567">
                </div>
                <div class="form-group">
                    <label for="ciudad">Ciudad *</label>
                    <select id="ciudad" name="ciudad" required>
                        <option value="">Selecciona una ciudad</option>
                        <option value="Bogotá">Bogotá</option>
                        <option value="Medellín">Medellín</option>
                        <option value="Cali">Cali</option>
                        <option value="Barranquilla">Barranquilla</option>
                        <option value="Cartagena">Cartagena</option>
                    </select>
                </div>
            </div>

            <div class="form-group checkbox-group">
                <input type="checkbox" id="terminos" name="terminos" value="true" required>
                <label for="terminos">Acepto los términos y condiciones de Adidas Colombia</label>
            </div>

            <button type="submit" class="btn-primary">Registrarse</button>
        </form>
        
        <div class="form-footer">
            ¿Ya tienes cuenta? <a href="login.jsp">Inicia sesión aquí</a>
        </div>
    </div>
</div>

<script>
function validarRegistro(e) {
    var password = document.getElementById("password").value;
    var confirmPassword = document.getElementById("confirm_password").value;
    var terminos = document.getElementById("terminos");

    if (password !== confirmPassword) {
        alert("Las contraseñas no coinciden. Por favor, verifícalas.");
        e.preventDefault();
        return false;
    }

    if (!terminos.checked) {
        alert("Debes aceptar los términos y condiciones para continuar.");
        e.preventDefault();
        return false;
    }

    return true;
}
</script>

</main> <!-- Cierra el tag main abierto en header.jsp -->
</body>
</html>
