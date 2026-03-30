<%-- 
    Document   : agregarCarritoDetalles
    Created on : 03-11-2025, 08:49:23 AM
    Author     : pedro.guifarro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%
    // Obtener datos del formulario
    String idProducto = request.getParameter("idProducto");
    String nombreProducto = request.getParameter("nombreProducto");
    String imagenProducto = request.getParameter("imagenProducto");
    double precioProducto = Double.parseDouble(request.getParameter("precioProducto"));
    double isvProducto = Double.parseDouble(request.getParameter("isvProducto"));
    int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
    int cantidad = Integer.parseInt(request.getParameter("cantidadProducto"));
    
    try {
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();

        // Verificar si el producto ya está en el carrito
        String sql = "INSERT INTO carritos (idProducto, nombreProducto,imagenProducto, precio, isv, idUsuario, cantidad) VALUES (?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
        stmt.setInt(1, Integer.parseInt(idProducto));
        stmt.setString(2, nombreProducto);
        stmt.setString(3, imagenProducto);
        stmt.setDouble(4, precioProducto);
        stmt.setDouble(5, isvProducto);
        stmt.setInt(6, idUsuario);
        stmt.setInt(7, cantidad);
        

        int result = stmt.executeUpdate();

        db.desconectar();

        if (result > 0) {
            response.sendRedirect("producto.jsp?id=" + idProducto);
        } else {
            out.println("Hubo un problema al agregar el producto al carrito.");
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("Hubo un error: " + e);
    }
%>

