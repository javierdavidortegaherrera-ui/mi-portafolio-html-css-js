<%-- 
    Document   : eliminarUsuario
    Created on : 05-mar-2025, 12:04:49
    Author     : pedro
--%>

<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    
    try {
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();
        
        // SQL para eliminar el producto por ID
        String sql = "DELETE FROM productos WHERE idProducto = ?";
        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
        stmt.setInt(1, id);
        stmt.executeUpdate();
        
        db.desconectar();
        
        // Redirigir de vuelta a la página de gestión de usuarios
        response.sendRedirect("manejoProductos.jsp");
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

