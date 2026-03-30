<%-- 
    Document   : misOrdenes
    Created on : 28 feb 2025, 12:19:57 p. m.
    Author     : pedro.guifarro
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@ page import="java.text.DecimalFormatSymbols"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page import="java.util.*"%>
<%@page import="java.text.DecimalFormat"%>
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
        <title>Mis Órdenes</title>
    </head>
    <body style="background-color: #f5f5f5;">

        <%
            Integer IdUsuario = (Integer) session.getAttribute("s_IdUsuario");
            HttpSession sesionI = request.getSession(false);
            if (sesionI == null || sesionI.getAttribute("usuarioCorreo") == null) {
                response.sendRedirect("iniciarSesion.jsp");
                return;
            }
        %>
        <header>

            <%
                double totalPagar = 0.00; // Este valor lo obtienes del backend (por ejemplo, de la base de datos)

                // Crear una instancia de DecimalFormatSymbols para personalizar los símbolos
                DecimalFormatSymbols simbolos = new DecimalFormatSymbols();
                simbolos.setGroupingSeparator(',');  // Separador de miles
                simbolos.setDecimalSeparator('.');  // Separador decimal

                // Crear el formato con la "L" como prefijo y el patrón para decimales
                DecimalFormat formatoMoneda = new DecimalFormat("'L' #,##0.00", simbolos);

                // Aplicar el formato al valor total
                String montoFormateado = formatoMoneda.format(totalPagar);

                try {
                    Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
                    db.conectar();

                    String sqlTotal = "SELECT precio, isv, cantidad FROM carritos WHERE IdUsuario = ?";
                    PreparedStatement stmt = db.getConexion().prepareStatement(sqlTotal);
                    stmt.setInt(1, IdUsuario); // Filtrar por usuario
                    ResultSet rsTotal = stmt.executeQuery();

                    // Sumar el total de cada producto
                    while (rsTotal.next()) {
                        double precio = rsTotal.getDouble("precio");
                        double isv = rsTotal.getDouble("isv");
                        int cantidad = rsTotal.getInt("cantidad");

                        double subtotal = precio * cantidad;

                        double ISV = subtotal * (isv / 100);
                        totalPagar += ISV + subtotal;
                    }

                    db.desconectar();
                } catch (Exception e) {
                    e.printStackTrace();
                    out.println("Hubo un error: " + e);
                }
            %>
            <nav class="navbar">
                <div class="logo-nav">
                    <a href="home.jsp"><img src="Recursos/logo.webp" alt="Logo"></a>
                </div>

              

                <div class="opciones">
                    <a href="home.jsp">Home</a>
                    <a href="misOrdenes.jsp">Mis órdenes</a>
                    <a href="carritoCompra.jsp" class="carrito">Carrito | <span id="montoTotal"><%= formatoMoneda.format(totalPagar)%></span> <i class="fa-solid fa-cart-shopping"></i></a>
                    <a href="cerrarSesion.jsp" class="salir">Salir <i class="fa-solid fa-right-from-bracket"></i></a>
                </div>
            </nav>
        </header>

        <main>


            <h1>Mis Órdenes</h1>

            <div class="contenedorCompras">

                <div id="ordenes-cont" class="lista-produc">
                    <table class="tabla-carrito">
                        <thead>
                            <tr>
                                <th>Código de Orden</th>
                                <th>Fecha de Orden</th>
                                <th>Productos Comprados</th>
                                <th>Total Pagado</th>
                                <th>Estado</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                // Crear el formato de fecha corto
                                SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy");
                                ResultSet rs = null;
                                boolean noOrdenes = true; // Variable para controlar si no hay órdenes
                                try {
                                    Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
                                    db.conectar();

                                    String sql = "SELECT * FROM Ordenes WHERE IdUsuario = ? ORDER BY fechaOrden DESC";
                                    PreparedStatement stmt = db.getConexion().prepareStatement(sql);
                                    stmt.setInt(1, IdUsuario);

                                    rs = stmt.executeQuery();
                                    if (!rs.isBeforeFirst()) {
                                        noOrdenes = true; // No hay órdenes
                                    } else {
                                        while (rs.next()) {
                                            int idOrden = rs.getInt("IdOrden");
                                            // Usar java.sql.Date para obtener la fecha desde la base de datos
                                            java.sql.Date fecha = rs.getDate("fechaOrden");

                                            // Formatear la fecha usando SimpleDateFormat
                                            String fechaFormateada = sdf.format(fecha); // Formatear la fecha

                                            String totalPagado = rs.getString("totalPagado");
                                            String estado = rs.getString("estado");

                                            out.println("<tr>");
                                            out.println("<td>" + idOrden + "</td>");
                                            out.println("<td>" + fechaFormateada + "</td>");  // Mostrar la fecha formateada
                                            out.println("<td><ul>");

                                            // Obtener los productos asociados a la orden
                                            String sqlDetalles = "SELECT * FROM ordenesUsuarios WHERE IdOrden = ?";
                                            PreparedStatement stmtDetalles = db.getConexion().prepareStatement(sqlDetalles);
                                            stmtDetalles.setInt(1, idOrden);
                                            ResultSet rsDetalles = stmtDetalles.executeQuery();
                                            while (rsDetalles.next()) {
                                                String nombreProducto = rsDetalles.getString("nombreProducto");
                                                out.println("<li>" + nombreProducto + "</li>");
                                            }
                                            out.println("</ul></td>");
                                            out.println("<td>" + totalPagado + " Lps</td>");
                                            out.println("<td><span class='estado " + (estado.equals("Completado") ? "completado" : estado.equals("En Proceso") ? "en-proceso" : "cancelada") + "'>" + estado + "</span></td>");
                                            out.println("</tr>");
                                        }
                                        noOrdenes = false; // Si hay al menos una orden, se cambia a false
                                    }
                                    db.desconectar();
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }
                            %>

                        </tbody>
                    </table>
                </div>
            </div>
            <div id="messageContainer"></div>


        </main>

        <%
            if (noOrdenes) {

                out.println("<div style='display: flex; justify-content: center; align-items: center; margin-top:-400px; "
                        + "margin-bottom:100px; '>"
                        + "<div style= ' background-color:#ffc8b9; padding:10px; border-radius:5px;'>"
                        + "<p style=' font-weight: 700; font-size: 18px; color: #e33b0e;'>¡No hay órdenes procesadas aún!</p>"
                        + "</div>"
                        + "</div>");
            }
        %>



        <footer>
            <h3 class="h3">Contactanos</h3>
            <div class="redesSociales">
                <a href="<%= port.getFB()%>"><i class="fa-brands fa-facebook"></i></a>
                <a href="<%= port.getTelegram()%>"><i class="fa-brands fa-telegram"></i></a>
                <a href="<%= port.getWhatsApp()%>"><i class="fa-brands fa-whatsapp"></i></a>
                <a href="<%= port.getInstagram()%>"><i class="fa-brands fa-instagram"></i></a>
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
