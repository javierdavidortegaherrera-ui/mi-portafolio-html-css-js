<%-- 
    Document   : manejoProductos
    Created on : 28 feb 2025, 12:19:21 p. m.
    Author     : pedro.guifarro
--%>

<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="paqueteAcosa.Server_Service"%>
<%@page import="paqueteAcosa.Server"%>
 
<%
    paqueteAcosa.Server_Service servicio = new paqueteAcosa.Server_Service();
    paqueteAcosa.Server port = servicio.getServerPort();
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="icon" href="https://acosa.com.hn/wp-content/uploads/2025/01/cropped-405502621_742262057944092_7093327109216817924_n-1-32x32.jpg" sizes="32x32">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link rel="stylesheet" href="estilos.css">
        <title>Gestión de Productos</title>
    </head>
    <body>

        <%
            HttpSession sesionI = request.getSession(false);
            if (sesionI == null || sesionI.getAttribute("usuarioCorreo") == null) {
                response.sendRedirect("iniciarSesion.jsp");
                return;
            }
        %>

        <header>
            <nav class="navbar">
                <div class="logo-nav">
                    <a href="homeAdmin.jsp.jsp"><img src="Recursos/logo.webp" alt="Logo"></a>
                </div>

                <div class="opciones">
                    <a href="homeAdmin.jsp">Home</a>
                    <a href="manejoUsuarios.jsp">Manejo de usuarios</a>
                    <a href="manejoProductos.jsp">Manejo de productos</a>
                    <a href="cerrarSesion.jsp" class="salir">Salir <i class="fa-solid fa-right-from-bracket"></i></a>
                </div>
            </nav>
        </header>

        <main>
            <h1>Gestión de Productos</h1>

            <div class="contenedor-productos">
                <button type="button" class="btn-agregar" onclick="window.location.href = 'crearProducto.jsp'">Agregar Producto</button>
                <table class="tabla-productos">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Descripción</th>
                            <th>Imagen</th>
                            <th>Precio</th>
                            <th>ISV</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                // Conectar a la base de datos
                                Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
                                db.conectar();

                                // Consulta SQL para obtener todos los productos
                                String sql = "SELECT * FROM productos";
                                PreparedStatement stmt = db.getConexion().prepareStatement(sql);
                                ResultSet rs = stmt.executeQuery();

                                // Recorrer los resultados y mostrarlos en la tabla
                                while (rs.next()) {
                                    int id = rs.getInt("idProducto");
                                    String nombre = rs.getString("nombre");
                                    String descripcion = rs.getString("descripcion");
                                    String imagen = rs.getString("imagen");
                                    double precio = rs.getDouble("precio");
                                    double isv = rs.getDouble("isv");
                        %>
                        <tr>
                            <td><%= id%></td>
                            <td><%= nombre%></td>
                            <td><%= (descripcion.length() > 20) ? descripcion.substring(0, 20) + "..." : descripcion%></td>
                            <td><%= (imagen.length() > 20) ? imagen.substring(0, 20) + "..." : imagen%></td>
                            <td>L <%= precio%></td>
                            <td><%= isv%>%</td>
                            <td>
                                <button type="button" class="btn-editar" onclick="editarProducto(<%= id%>, '<%= nombre%>', '<%= descripcion%>', '<%= imagen%>', <%= precio%>, <%= isv%>)">Editar</button>
                                <button type="button" class="btn-eliminar" onclick="eliminarProductoP(<%= id%>)">Eliminar</button>
                            </td>
                        </tr>
                        <%
                                }
                                db.desconectar();
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        %>
                    </tbody>
                </table>
            </div>

            <!-- Formulario de edición (oculto por defecto) -->
            <div id="formulario-edicion-producto" class="formulario-edicion-producto" style="display:none;">
                <h3>Editar Producto</h3>
                <form action="actualizarProducto.jsp" method="post">
                    <input type="hidden" name="id" id="idProducto">
                    <div class="form-group">
                        <label for="nombre">Nombre</label>
                        <input type="text" class="form-control" name="nombre" id="nombreProducto" required>
                    </div>
             
                    <div class="form-group">
                        <label for="descripcion">Descripción</label>
                        <textarea rows="6" class="form-control" name="descripcion" id="descripcion" required></textarea>
                    </div>
                    <div class="form-group">
                        <label for="imagen">Imagen</label>
                        <input type="text" class="form-control" name="imagen" id="imagen" >
                    </div>
                    <div class="form-group">
                        <label for="precio">Precio</label>
                        <input type="number" class="form-control" name="precio" id="precioProducto" required>
                    </div>
                    <div class="form-group">
                        <label for="isv">ISV</label>
                        <input type="number" class="form-control" name="isv" id="isvProducto" required>
                    </div>
                    <button type="submit" class="btn btn-primary">Actualizar</button>
                    <button type="button" class="btn btn-secondary" onclick="ocultarFormularioP()">Cancelar</button>
                </form>
            </div>

        </main>

        <footer>
        <h3 class="h3">Contactanos</h3>
        <div class="redesSociales">
            <a href="<%= port.getFB() %>"><i class="fa-brands fa-facebook"></i></a>
            <a href="<%= port.getTelegram() %>"><i class="fa-brands fa-telegram"></i></a>
            <a href="<%= port.getWhatsApp() %>"><i class="fa-brands fa-whatsapp"></i></a>
            <a href="<%= port.getInstagram() %>"><i class="fa-brands fa-instagram"></i></a>
        </div>

        <div class="copy">
            <p>Copyright 2025 © <b>ACOSA</b></p>
        </div>
        <div class="politicas">
            <a href="https://acosa.com.hn/privacy-policy/">
                <p>Política de Privacidad</p>
            </a>

        </div>
    </footer>

    </body>

    <script src="funcion.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</html>
