<%-- 
    Document   : cerrarSesion
    Created on : 06-mar-2025, 20:41:47
    Author     : pedro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>


<%
    HttpSession sesion = request.getSession(false); // Obtiene la sesión sin crear una nueva
    if (sesion != null) {
        sesion.invalidate(); // Destruye la sesión
    }
    response.sendRedirect("index.jsp"); 
%>
