<%@ page pageEncoding="UTF-8" %>
<%@ page import="com.adidas.tienda.model.Usuario" %>
<%
    Usuario usuarioSesion = (Usuario) session.getAttribute("usuario");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=initial-scale=1.0">
    <title>Adidas Colombia - Tienda Virtual</title>
    <!-- Google Fonts Outfit & Inter -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Outfit:wght@400;600;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/estilo.css">
</head>
<body>
    <header class="main-header">
        <div class="header-container">
            <a href="login.jsp" class="logo-container">
                <!-- SVG Logo Adidas Simplificado -->
                <svg class="adidas-logo" viewBox="0 0 24 24" width="48" height="48" fill="currentColor">
                    <polygon points="0,20 4,20 10,8 6,8" />
                    <polygon points="6,20 10,20 16,4 12,4" />
                    <polygon points="12,20 16,20 22,0 18,0" />
                </svg>
                <span class="logo-text">adidas</span>
            </a>
            
            <nav class="main-nav">
                <ul class="nav-links">
                    <li><a href="ProductoServlet">Productos</a></li>
                    <li><a href="buscarProductos.jsp">Buscar</a></li>
                    <% if (usuarioSesion != null) { %>
                        <li><a href="bienvenido.jsp">Inicio</a></li>
                        <li><a href="CrudProductoServlet?action=list">Admin CRUD</a></li>
                        <li><a href="agregarProducto.jsp">Agregar Producto</a></li>
                        <li><a href="LogoutServlet" class="btn-logout">Cerrar Sesión</a></li>
                    <% } else { %>
                        <li><a href="login.jsp">Iniciar Sesión</a></li>
                        <li><a href="registro.jsp">Registrarse</a></li>
                    <% } %>
                </ul>
            </nav>
        </div>
    </header>
    <% if (usuarioSesion != null) { %>
        <div class="user-bar">
            <span>Sesión activa: <strong><%= usuarioSesion.getNombreCompleto() %></strong> (<%= usuarioSesion.getCiudad() %>)</span>
        </div>
    <% } %>
    <main class="main-content">
