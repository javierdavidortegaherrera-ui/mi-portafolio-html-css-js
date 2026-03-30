<%-- 
    Document   : actualizarUsuario
    Created on : 05-mar-2025, 12:23:32
    Author     : pedro
--%>

<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Obtener los datos del formulario
    int id = Integer.parseInt(request.getParameter("id"));
    String nombre = request.getParameter("nombre");
    String apellido = request.getParameter("apellido");
    String correo = request.getParameter("correo");
     String password = request.getParameter("password");
    String rol = request.getParameter("rol");
    
    try {
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();
        
        // SQL para actualizar el usuario
        String sql = "UPDATE usuarios SET nombre = ?, apellido = ?, correo = ?, password = ?, rol = ? WHERE idUsuario = ?";
        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
        stmt.setString(1, nombre);
        stmt.setString(2, apellido);
        stmt.setString(3, correo);
        stmt.setString(4, password);
        stmt.setString(5, rol);
        stmt.setInt(6, id);
        int rowsUpdated = stmt.executeUpdate();
        
        db.desconectar();
        
        if (rowsUpdated > 0) {
            response.sendRedirect("manejoUsuarios.jsp");
        } else {
            out.println("<h3>No se pudo actualizar el usuario.</h3>");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

