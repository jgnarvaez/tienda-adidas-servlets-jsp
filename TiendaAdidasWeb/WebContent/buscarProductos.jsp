<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<div class="form-wrapper">
    <div class="form-card search-card">
        <h2>Buscador de Productos (GET)</h2>
        <p class="form-subtitle">Encuentra tus artículos deportivos Adidas utilizando filtros específicos. Nota la presencia de los parámetros de búsqueda en la URL tras enviar el formulario.</p>

        <form action="BuscarServlet" method="GET" class="adidas-form">
            <div class="form-group">
                <label for="nombre">Nombre del Producto</label>
                <input type="text" id="nombre" name="nombre" placeholder="Ej: Ultraboost, Gorra, Camiseta...">
            </div>

            <div class="form-group">
                <label for="categoria">Categoría</label>
                <select id="categoria" name="categoria">
                    <option value="Todas">Todas las categorías</option>
                    <option value="Calzado">Calzado</option>
                    <option value="Ropa">Ropa</option>
                    <option value="Accesorios">Accesorios</option>
                </select>
            </div>

            <div class="form-group-row">
                <div class="form-group">
                    <label for="precioMin">Precio Mínimo (COP)</label>
                    <input type="number" id="precioMin" name="precioMin" min="0" placeholder="Ej: 50000">
                </div>
                <div class="form-group">
                    <label for="precioMax">Precio Máximo (COP)</label>
                    <input type="number" id="precioMax" name="precioMax" min="0" placeholder="Ej: 350000">
                </div>
            </div>

            <button type="submit" class="btn-primary">Buscar Productos</button>
        </form>
    </div>
</div>

</main>
</body>
</html>
