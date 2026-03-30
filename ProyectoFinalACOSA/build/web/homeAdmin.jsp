<%-- 
    Document   : homeAdmin
    Created on : 28 feb 2025, 12:49:45 p. m.
    Author     : pedro.guifarro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%> 
<%@page import="database.*"%>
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
        <title>Manejo de productos</title>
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
                    <a href="homeAdmin.jsp"><img src="Recursos/logo.webp" alt="Logo"></a>
                </div>

                <div class="opciones">
                    <a href="homeAdmin.jsp">Home</a>
                    <a href="cerrarSesion.jsp" class="salir">Salir <i class="fa-solid fa-right-from-bracket"></i></a>

                </div>

            </nav>

        </header>

        <%
                HttpSession sesion = request.getSession();
                String nombreUs = (String) sesion.getAttribute("s_nombre");
                String apellidoUs = (String) sesion.getAttribute("s_apellido");

                if (apellidoUs == null) {
                        apellidoUs = "";
                        
                    }

            %>


            <h1>Bienvenido: <%= nombreUs + " " + apellidoUs%></h1>


        <%
            Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
            db.conectar();

            int totalUsuarios = db.contarRegistros("Usuarios");
            int totalProductos = db.contarRegistros("Productos");

            db.desconectar();
        %>

        <main class="contenedor">


            <section class="acciones">
                <h3 class="titulo">Acciones Rápidas</h3>
                <div class="botones">
                    <a href="manejoUsuarios.jsp" class="btn btn-primary">Gestionar Usuarios</a>
                    <a href="manejoProductos.jsp" class="btn btn-secondary">Gestionar Productos</a>
                    <a href="DescargarReportes" class="btn btn-success">Ver Reportes</a>
                </div>
            </section>

            <section class="resumen">
                <h3>Resumen de Actividad</h3>
                <ul>
                    <li><strong>Usuarios Activos:</strong> <%= totalUsuarios%></li>
                    <li><strong>Productos Registrados:</strong> <%= totalProductos%></li>
                </ul>
            </section>
        </main>




        <!----------------------------------------------------------------------------------------->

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
