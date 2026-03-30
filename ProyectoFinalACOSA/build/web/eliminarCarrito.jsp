<%-- 
    Document   : eliminarCarrito
    Created on : 07-mar-2025, 10:10:15
    Author     : pedro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    try {
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();

        String sql = "DELETE FROM carritos WHERE id = ?";
        PreparedStatement stmt = db.getConexion().prepareStatement(sql);
        stmt.setInt(1, id);
        stmt.executeUpdate();

        db.desconectar();
        response.sendRedirect("carritoCompra.jsp"); // Refrescar la página del carrito
    } catch (Exception e) {
        e.printStackTrace();
        out.println("Hubo un error: " + e.getMessage());
    }
%>
