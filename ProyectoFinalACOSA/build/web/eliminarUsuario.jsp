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
        
        // SQL para eliminar el usuario por ID
        String sql = "DELETE FROM usuarios WHERE idUsuario = ?";
        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
        stmt.setInt(1, id);
        stmt.executeUpdate();
        
        db.desconectar();
        
        // Redirigir de vuelta a la página de gestión de usuarios
        response.sendRedirect("manejoUsuarios.jsp");
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

