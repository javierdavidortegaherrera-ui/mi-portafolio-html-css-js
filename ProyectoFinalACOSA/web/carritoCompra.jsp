<%-- 
    Document   : carritoCompra
    Created on : 28 feb 2025, 12:18:38 p. m.
    Author     : pedro.guifarro
--%>

<%@page import="java.text.DecimalFormatSymbols"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>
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
        <title>Carrito de compras</title>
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

                if (totalPagar == 0) {
                    totalPagar = 0.00;
                }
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

        <main >

            <h1>Carrito de Compras</h1>
            <div class="cont-carrito">

                <div id="carrito" class="lista-produc">
                    <table class="tabla-carrito">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Imagen</th>
                                <th>Precio</th>
                                <th>ISV</th>
                                <th>Cantidad</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                boolean noCarrito = true;
                                try {
                                    Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
                                    db.conectar();

                                    String sql = "SELECT * FROM carritos WHERE IdUsuario = ?";
                                    PreparedStatement stmt = db.getConexion().prepareStatement(sql);
                                    stmt.setInt(1, IdUsuario); // Filtrar por usuario
                                    ResultSet rs = stmt.executeQuery();

                                    if (!rs.isBeforeFirst()) {
                                        noCarrito = true; // No hay órdenes
                                    } else {
                                    while (rs.next()) {
                                        int id = rs.getInt("Id");
                                        int idProd = rs.getInt("idProducto");
                                        String nombre = rs.getString("nombreProducto");
                                        String imagen = rs.getString("imagenProducto");
                                        double precio = rs.getDouble("precio");
                                        int cantidad = rs.getInt("cantidad");
                                        double isv = rs.getDouble("isv");


                            %>


                            <tr>
                                <td><%= idProd%></td>
                                <td><%= nombre%></td>
                                <td><img src="<%= imagen%>" width="50"></td>
                                <td><%= formatoMoneda.format(precio)%></td>
                                <td><%= isv%> %</td>
                                <td><%= cantidad%></td>
                                <td>

                                    <input type="hidden" id="Id" name="id" value="<%= id%>">
                                    <button type="submit" class="btn-eliminar" onclick="eliminarDelCarrito(<%= id%>)">Eliminar</button>

                                </td>
                            </tr>
                            <%
                                
                                }noCarrito = false;
                                    }
                                    db.desconectar();
                                } catch (Exception e) {
                                    e.printStackTrace();
                                    out.println("Hubo un error: " + e);
                                }
                            %>
                        </tbody>
                    </table>
                </div>



                <div id="total" class="cont-total">

                    <%
                        double subtotal = 0;
                        double ISVSUB = 0;
                        try {
                            Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
                            db.conectar();

                            String sql = "SELECT precio,cantidad, isv FROM carritos WHERE IdUsuario = ?";
                            PreparedStatement stmt = db.getConexion().prepareStatement(sql);
                            stmt.setInt(1, IdUsuario); // Filtrar por usuario
                            ResultSet rs = stmt.executeQuery();

                            while (rs.next()) {

                                double precio = rs.getDouble("precio");
                                int cantidad = rs.getInt("cantidad");
                                double isv = rs.getDouble("isv");

                                double subtotalProducto = precio * cantidad;

                                double isvProducto = subtotalProducto * (isv / 100);

                                subtotal += subtotalProducto;
                                ISVSUB += isvProducto;

                                db.desconectar();
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                            out.println("Hubo un error: " + e);
                        }


                    %>


                    <center>
                        <h6>Subtotal: <span id="montoTotal"><%= formatoMoneda.format(subtotal)%></span></h6>
                        <h6>ISV: <span id="montoTotal"><%= formatoMoneda.format(ISVSUB)%></span></h6>
                    </center>
                    <h4>Total a pagar: <span id="montoTotal"><%= formatoMoneda.format(totalPagar)%></span></h4>
                </div>

                <button id="botonComprar" class="boton-comprar">Realizar Compra</button>
            </div>

            <div class="cont-pagar">



                <div id="seccionPago" class="seccion-pago ocultar">
                    <form action="procesarPago.jsp" method="POST" id="formPago">
                        <label for="montoPago">Ingrese el monto a pagar:</label>
                        <input type="number" name="montoPago" id="montoPago" min="0" step="0.01">
                        <input type="hidden" name="idUsuario" value="<%= session.getAttribute("s_IdUsuario")%>">
                        <button type="submit" class="confirmarPago" id="confirmarPago">Confirmar Pago</button>
                        <br>
                        <button type="button" class="btn btn-secondary" id="cancelarPago">Cancelar</button>
                    </form>
                </div>

                <div id="mensajeCambio" class="ocultar"></div>
                <div id="resumenOrden" class="resumen-orden ocultar"></div>



            </div>


        </main>
                        
                        <%
            if (noCarrito) {
                
                out.println("<div style='display: flex; justify-content: center; align-items: center; margin-top:-300px; "
                        + "margin-bottom:100px; '>"
                        + "<div style= ' background-color:#ffc8b9; padding:10px; border-radius:5px;'>"
                        + "<p style='font-weight:700 ;font-size: 18px; color: #e33b0e;'>¡No hay productos en tu carrito de compras!</p>"
                        +"</div>"
                        + "</div>");
            }
        %>

        <!----------------------------------------------------------------------------------------->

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