<%-- 
    Document   : procesarRegistroProducto
    Created on : 05-mar-2025, 14:41:03
    Author     : pedro
--%>

<%@ page import="java.sql.*"%>
<%@ page import="database.*"%>
<%
    String mensaje = "";
    String redirectURL = "crearProducto.jsp"; // Redirección predeterminada

    try {
        // Conectar a la base de datos
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();

        // Obtener los datos del formulario
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        String imagen = request.getParameter("imagen");
        String precioStr = request.getParameter("precio");
        String isvStr = request.getParameter("isv");

        // Validar los campos
        if (nombre == null || descripcion == null || precioStr == null || isvStr == null ||
            nombre.isEmpty() || descripcion.isEmpty() || precioStr.isEmpty() || isvStr.isEmpty()) {
            mensaje = "Todos los campos son obligatorios.";
            response.sendRedirect(redirectURL + "?msg=" + java.net.URLEncoder.encode(mensaje, "UTF-8"));
            return;
        }

        // Validación de precio (debe ser un número positivo)
        double precio = 0;
        double isv = 0;
        try {
            precio = Double.parseDouble(precioStr);
            isv = Double.parseDouble(isvStr);
            if (precio <= 0 || isv < 0) {
                mensaje = "El precio debe ser un valor positivo y el ISV no puede ser negativo.";
                response.sendRedirect(redirectURL + "?msg=" + java.net.URLEncoder.encode(mensaje, "UTF-8"));
                return;
            }
        } catch (NumberFormatException e) {
            mensaje = "El precio y el ISV deben ser números válidos.";
            response.sendRedirect(redirectURL + "?msg=" + java.net.URLEncoder.encode(mensaje, "UTF-8"));
            return;
        }

        // Insertar el producto en la base de datos
        String sql = "INSERT INTO productos (nombre, descripcion, imagen, precio, isv) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
        stmt.setString(1, nombre);
        stmt.setString(2, descripcion);
        stmt.setString(3, imagen);
        stmt.setDouble(4, precio);
        stmt.setDouble(5, isv);

        int filasAfectadas = stmt.executeUpdate();

        if (filasAfectadas > 0) {
            mensaje = "Producto registrado correctamente.";
            redirectURL = "manejoProductos.jsp"; // Redirigir al manejo de productos
        } else {
            mensaje = "Error al registrar el producto.";
        }

        db.desconectar();
    } catch (Exception e) {
        mensaje = "Error en el registro: " + e.getMessage();
    }

    // Redirigir con el mensaje como parámetro en la URL
    response.sendRedirect(redirectURL + "?msg=" + java.net.URLEncoder.encode(mensaje, "UTF-8"));
%>
