<%-- 
    Document   : producto
    Created on : 06-mar-2025, 21:07:16
    Author     : pedro
--%>

<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.DecimalFormatSymbols"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="paqueteAcosa.Server_Service"%>
<%@page import="paqueteAcosa.Server"%>
 
<%
    paqueteAcosa.Server_Service servicio = new paqueteAcosa.Server_Service();
    paqueteAcosa.Server port = servicio.getServerPort();
%>

<%
    int id = 0;
    String nombre = "", descripcion = "", imagen = "";
    double precioP = 0.00;
    double isvP = 0.00;
    
    double totalPagar = 0.00; // Este valor lo obtienes del backend (por ejemplo, de la base de datos)

                // Crear una instancia de DecimalFormatSymbols para personalizar los símbolos
                DecimalFormatSymbols simbolos = new DecimalFormatSymbols();
                simbolos.setGroupingSeparator(',');  // Separador de miles
                simbolos.setDecimalSeparator('.');  // Separador decimal

                // Crear el formato con la "L" como prefijo y el patrón para decimales
                DecimalFormat formatoMoneda = new DecimalFormat("'L' #,##0.00", simbolos);

                // Aplicar el formato al valor total
                String montoFormateado = formatoMoneda.format(totalPagar);
    

    

    // Verifica si hay un ID en la URL
    if (request.getParameter("id") != null) {
        id = Integer.parseInt(request.getParameter("id"));

        try {
            Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
            db.conectar();
            String sql = "SELECT nombre, descripcion, imagen, precio,isv FROM productos WHERE idProducto = ?";
            PreparedStatement stmt = db.getConexion().prepareStatement(sql);
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                nombre = rs.getString("nombre");
                descripcion = rs.getString("descripcion");
                imagen = rs.getString("imagen");
                precioP = rs.getDouble("precio");
                isvP = rs.getDouble("isv");
            }
            db.desconectar();
        } catch (Exception e) {
            e.printStackTrace();
        }
    } else {
        response.sendRedirect("home.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title><%= nombre%> - Detalles</title>
        <link rel="icon" href="https://acosa.com.hn/wp-content/uploads/2025/01/cropped-405502621_742262057944092_7093327109216817924_n-1-32x32.jpg" sizes="32x32">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link rel="stylesheet" href="estilos.css">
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

        <header>

             <%
                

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

                <div class="bar_buscar">
                    <input type="text" placeholder="Buscar...">
                    <button><i class="fas fa-search"></i></button>
                </div>



                <div class="opciones">
                    <a href="home.jsp">Home</a>
                    <a href="misOrdenes.jsp">Mis ordenes</a>
                    <a href="carritoCompra.jsp" class="carrito">Carrito | <span id="montoTotal"><%= formatoMoneda.format(totalPagar)%></span> <i class="fa-solid fa-cart-shopping"></i></a>
                    <a href="cerrarSesion.jsp" class="salir">Salir <i class="fa-solid fa-right-from-bracket"></i></a>
                </div>

            </nav>

            <div class = "contenedor-detalle">


                <div class="producto-detalle">
                    <img src="<%= imagen%>" alt="<%= nombre%>" class="producto-img">
                    <div class="producto-info">
                        <h2><%= nombre%></h2>
                        <p class="descripcion"><%= descripcion%></p>
                        <h4 class="precio"><%= formatoMoneda.format(precioP)%></h4>

                        <!-- Controles para aumentar o disminuir la cantidad -->

                        <div class="cantidad-controles">
                            <button type="button" class="cantidad-btn" id="decrementar">-</button>
                            <span id="cantidad" class="cantidad">1</span>
                            <button type="button" class="cantidad-btn" id="incrementar">+</button>
                        </div>

                        <form action="agregarCarritoDetalles.jsp" method="POST">
                            <input type="hidden" name="idProducto" value="<%= id%>">
                            <input type="hidden" name="nombreProducto" value="<%= nombre%>">
                            <input type="hidden" name="imagenProducto" value="<%= imagen%>">
                            <input type="hidden" name="precioProducto" value="<%= precioP%>">
                            <input type="hidden" name="isvProducto" value="<%= isvP%>">
                            <input type="hidden" name="idUsuario" value="<%= IdUsuario%>">
                            <input type="hidden" name="cantidadProducto" id="cantidadInput" value="1">
                            <button type="submit" class="agr-car">Agregar al carrito</button>
                        </form>
                    </div>
                </div>

            </div>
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