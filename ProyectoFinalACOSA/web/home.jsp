<%-- 
    Document   : home
    Created on : 28 feb 2025, 12:08:27 p. m.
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
        <title>Home ACOSA</title>
    </head>
    <body>



        <%
            Integer IdUsuario = (Integer) session.getAttribute("s_IdUsuario");
            HttpSession sesionI = request.getSession(false);
            if (sesionI == null || sesionI.getAttribute("usuarioCorreo") == null) {
                response.sendRedirect("iniciarSesion.jsp");
                return;
            }
        %>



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

        <header>

            <nav class="navbar">
                <div class="logo-nav">
                    <a href="home.jsp"><img src="Recursos/logo.webp" alt="Logo"></a>
                </div>

                <div class="bar_buscar">
                    <input type="text" id="buscarInput" placeholder="Buscar...">
                    <button id="buscarBtn"><i class="fas fa-search"></i></button>
                </div>

                <div class="opciones">
                    <a href="home.jsp">Home</a>
                    <a href="misOrdenes.jsp">Mis órdenes</a>
                    <a href="carritoCompra.jsp" class="carrito">Carrito | <span id="montoTotal"><%= formatoMoneda.format(totalPagar)%></span> <i class="fa-solid fa-cart-shopping"></i></a>
                    <a href="cerrarSesion.jsp" class="salir">Salir <i class="fa-solid fa-right-from-bracket"></i></a>
                </div>

            </nav>

        </header>

        <!----------------------------------------------------------------------------------------->

        <main>

            <%
                HttpSession sesion = request.getSession();
                String nombreUs = (String) sesion.getAttribute("s_nombre");
                String apellidoUs = (String) sesion.getAttribute("s_apellido");


            %>



            <h1>Bienvenido: <%= nombreUs + " " + apellidoUs%></h1>

            <!--------------------------------------------------Productos---------------------------------------------->

            <hr class="separador">

            <center><span id="mjsNoHayProd" style="display: none; color: #505050; size: 45px"><h2>No hay productos que coicidan</h2></span></center>


            <div class="productos">
                <%
                    try {
                        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
                        db.conectar();
                        String sql = "SELECT idProducto, nombre, descripcion, imagen, precio, isv FROM productos";
                        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
                        ResultSet rs = stmt.executeQuery();

                        int count = 0;
                        while (rs.next()) {
                            if (count % 4 == 0) {
                %>
                <div class="fila-productos">
                    <%
                        }

                        int id = rs.getInt("idProducto");
                        String nombre = rs.getString("nombre");
                        String descripcion = rs.getString("descripcion");
                        String imagen = rs.getString("imagen");
                        double precio = rs.getDouble("precio");
                        double isv = rs.getDouble("isv");
                    %>

                    <div class="card-prod">
                        <a href="producto.jsp?id=<%= id%>">
                            <img src="<%= imagen%>" class="card-img-top" alt="<%= nombre%>">
                        </a>
                        <div class="card-body-prod">
                            <h4 class="nom-prod"><%= nombre%></h4><br>
                            <h6 class="precio"><%= formatoMoneda.format(precio)%></h6>
                            <p class="cardText-prod"><%= (descripcion.length() > 90) ? descripcion.substring(0, 90) + "..." : descripcion%></p>
                        </div>

                        <div class="cont-btns">
                            <form action="agregarCarrito.jsp" method="POST">
                                <input type="hidden" name="idProducto" value="<%= id%>">
                                <input type="hidden" name="nombreProducto" value="<%= nombre%>">
                                <input type="hidden" name="imagenProducto" value="<%= imagen%>">
                                <input type="hidden" name="precioProducto" value="<%= precio%>">
                                <input type="hidden" name="isvProducto" value="<%= isv%>">
                                <input type="hidden" name="idUsuario" value="<%= IdUsuario%>">
                                <input type="hidden" name="cantidad" value="1">
                                <button type="submit" class="agr-car">Agregar al carrito</button>
                            </form>
                            <button class="ver-det" onclick="window.location.href = 'producto.jsp?id=<%= id%>';">Ver detalles</button>
                        </div>

                    </div>



                    <%
                        count++;
                        if (count % 4 == 0) {
                    %>
                </div> 

                <%
                        }
                    }
                    // Si el número de productos no es múltiplo de 4, cerrar la fila final
                    if (count % 4 != 0) {
                %>
            </div> 


            <%
                }

                db.desconectar();
            } catch (Exception e) {
                e.printStackTrace();
                out.println("Hubo un error: " + e);
            %>
            <p>Error al cargar los productos.</p>
            <%
                }
            %>
        </div>

        <hr class="separador">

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