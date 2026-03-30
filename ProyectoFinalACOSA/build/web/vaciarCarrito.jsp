<%-- 
    Document   : vaciarCarrito
    Created on : 03-11-2025, 10:46:22 AM
    Author     : pedro.guifarro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>



<% 
    
    HttpSession sesionI = request.getSession(false);
    String usuarioCorreo = (sesionI != null) ? (String) sesionI.getAttribute("usuarioCorreo") : null;

    if (usuarioCorreo == null) {
        response.getWriter().write("Error: Usuario no autenticado.");
        return;
    }
    try {
        // Conexión a la base de datos
        Class.forName("net.ucanaccess.jdbc.UcanaccessDriver");
        String url = "jdbc:ucanaccess://" + application.getRealPath("") + "/Proyecto.accdb";
        Connection con = DriverManager.getConnection(url);

        // Actualizar el estado de la orden
        String sqlUpdate = "UPDATE ordenes SET estado = 'pagada' WHERE IdUsuario = ?";
        PreparedStatement stmtUpdate = con.prepareStatement(sqlUpdate);
        stmtUpdate.setString(1, usuarioCorreo); // Asumiendo que el correo es el identificador
        int rowsUpdated = stmtUpdate.executeUpdate();

        if (rowsUpdated > 0) {
            // Si se actualizó correctamente, vaciar el carrito
            String sqlVaciarCarrito = "DELETE FROM carrito WHERE IdUsuario = ?";
            PreparedStatement stmtVaciar = con.prepareStatement(sqlVaciarCarrito);
            stmtVaciar.setString(1, usuarioCorreo);
            stmtVaciar.executeUpdate();
            out.println("Carrito vaciado y orden pagada.");
        }

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
        
    }
%>



