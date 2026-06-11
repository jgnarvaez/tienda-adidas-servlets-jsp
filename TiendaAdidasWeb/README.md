# Tienda Adidas Colombia - Módulo Web Java

Este es el módulo web completo para la tienda virtual de **Adidas Colombia**, implementado utilizando tecnologías estándar de Java Enterprise Edition (Java EE) como Servlets, JSP y JDBC con conexión a base de datos MySQL.

## Características del Proyecto
- **Registro de Usuario (POST)**: Formulario interactivo con validación de contraseñas en cliente y servidor.
- **Inicio de Sesión (POST)**: Gestión de sesiones seguras (`HttpSession`) y cookies de persistencia ("Recordarme").
- **Catálogo de Productos (GET)**: Consulta y visualización dinámica de artículos deportivos con su stock y precio formateados localmente.
- **CRUD de Productos (GET & POST)**: Operaciones administrativas completas para insertar, editar y eliminar productos protegidas bajo sesión.
- **Buscador Dinámico (GET)**: Búsqueda avanzada filtrando por nombre, categoría y rangos de precio con parámetros visibles en la URL.
- **Diseño Premium**: Interfaz visual moderna utilizando los colores corporativos de Adidas (blanco, negro, grises), responsive y optimizado.

---

## Requisitos de Instalación

1. **Java Development Kit (JDK)**: Versión 8 o superior.
2. **Servidor de Aplicaciones**: Apache Tomcat (Versión 8.0, 9.0 o superior).
3. **Gestor de Base de Datos**: MySQL Server (Versión 5.7 o 8.0).
4. **IDE**: Eclipse IDE for Enterprise Java Developers o Apache NetBeans.

---

## Guía de Configuración y Despliegue

### 1. Preparar la Base de Datos
- Abra su cliente de MySQL (MySQL Workbench, phpMyAdmin o terminal).
- Importe y ejecute el archivo de script SQL adjunto en la raíz del proyecto:
  ```sql
  source script_bd_tienda_adidas.sql;
  ```
- Esto creará la base de datos `tienda_adidas`, definirá las tablas `usuario` y `producto`, e insertará datos iniciales de prueba.

### 2. Configurar Credenciales de Conexión
- Edite las credenciales en la clase de configuración de base de datos localizada en:
  `TiendaAdidasWeb/src/com/adidas/tienda/db/ConexionBD.java`
- Modifique las variables estáticas `USER` y `PASSWORD` según corresponda con su entorno de desarrollo local.

### 3. Descargar e Incluir el Conector MySQL JDBC
- Descargue el driver oficial **MySQL Connector/J** (archivo `.jar`) de la página de descargas de MySQL o Maven Central (versión compatible con su servidor MySQL, ej. `8.0.x`).
- Guarde el archivo `.jar` en el directorio de librerías del proyecto:
  `TiendaAdidasWeb/WebContent/WEB-INF/lib/` (o directamente dentro de la carpeta `lib/` según su IDE).
- En Eclipse, haga clic derecho sobre el proyecto -> **Properties** -> **Java Build Path** -> **Libraries** -> **Add JARs...** y seleccione el conector.

### 4. Despliegue en Apache Tomcat
- Importe el proyecto en su IDE preferido:
  - **Eclipse**: *File -> Import -> Existing Projects into Workspace* (seleccione la carpeta del proyecto).
  - **NetBeans**: *File -> Open Project*.
- Asocie el servidor Apache Tomcat al proyecto.
- Haga clic derecho sobre el proyecto y seleccione **Run As -> Run on Server** (o despliegue el archivo WAR generado).
- El navegador se abrirá automáticamente en la página de bienvenida: `http://localhost:8080/TiendaAdidasWeb/` (que redirige a `login.jsp`).

### 5. Ejecución Alternativa Rápida con Maven (Jetty)
Si cuentas con Maven instalado en tu sistema, puedes compilar y ejecutar todo el proyecto en un servidor embebido con una sola línea de comandos sin necesidad de instalar Tomcat o importar a un IDE:
- Abre una terminal en la raíz del proyecto (donde se encuentra `pom.xml`).
- Ejecuta el comando:
  ```bash
  mvn clean jetty:run
  ```
- Abre tu navegador e ingresa a: **http://localhost:8080/TiendaAdidasWeb/**
- Para detener el servidor, presiona `Ctrl + C` en la consola.

---

## Enlace del Repositorio
El enlace del código fuente en la plataforma GitHub se encuentra especificado en el archivo `ENLACE_REPOSITORIO.txt`.
