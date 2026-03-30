<%-- 
    Document   : actualizarProducto
    Created on : 06-mar-2025, 19:01:56
    Author     : pedro
--%>

<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Obtener los datos del formulario
    int id = Integer.parseInt(request.getParameter("id"));
    String nombre = request.getParameter("nombre");
    String descripcion = request.getParameter("descripcion");
    String imagen = request.getParameter("imagen");
    double precio = Double.parseDouble(request.getParameter("precio"));
    double isv = Double.parseDouble(request.getParameter("isv"));
    
    try {
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();
        
        // SQL para actualizar el usuario
        String sql = "UPDATE productos SET nombre = ?, descripcion = ?, imagen = ?, precio = ?, isv = ? WHERE idProducto = ?";
        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
        stmt.setString(1, nombre);
        stmt.setString(2, descripcion);
        stmt.setString(3, imagen);
        stmt.setDouble(4, precio);
        stmt.setDouble(5, isv);
        stmt.setInt(6, id);
        int rowsUpdated = stmt.executeUpdate();
        
        db.desconectar();
        
        if (rowsUpdated > 0) {
            response.sendRedirect("manejoProductos.jsp");
        } else {
            out.println("<h3>No se pudo actualizar el producto.</h3>");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

