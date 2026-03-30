<%-- 
    Document   : procesarPago
    Created on : 13-mar-2025, 18:54:31
    Author     : pedro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@ page import="java.text.SimpleDateFormat, java.util.Date" %>

<%
    Integer IdUsuario = (Integer) session.getAttribute("s_IdUsuario");
    // Obtener datos del formulario
    String montoPago = request.getParameter("montoPago");

    // Obtener la fecha actual
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    String fechaOrden = sdf.format(new Date());

    double totalPago = 0;
    try {

        totalPago = Double.parseDouble(request.getParameter("montoPago"));
    } catch (Exception e) {
        e.printStackTrace();
        response.getWriter().write("Error: Monto inválido.");

        return;
    }

    try {
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();

        // Verificar si el producto ya está en el carrito
        String sql = "INSERT INTO Ordenes (idUsuario, fechaOrden, totalPagado, estado) VALUES (?, ?, ?, 'Pagado')";
        PreparedStatement stmtOrden = db.getConexion().prepareStatement(sql);
        stmtOrden.setInt(1, IdUsuario);
        stmtOrden.setString(2, fechaOrden);
        stmtOrden.setDouble(3, totalPago);
        stmtOrden.executeUpdate();

        ResultSet rs = stmtOrden.getGeneratedKeys();
        int idOrden = 0;
        if (rs.next()) {
            idOrden = rs.getInt(1);
        }
// Guardar los productos comprados en OrdenDetalles
        String sqlCarrito = "SELECT * FROM carritos WHERE idUsuario = ?";
        PreparedStatement stmtCarrito = db.getConexion().prepareStatement(sqlCarrito);
        stmtCarrito.setInt(1, IdUsuario);
        ResultSet rsCarrito = stmtCarrito.executeQuery();

        while (rsCarrito.next()) {
            int idProducto = rsCarrito.getInt("idProducto");
            String nombreProducto = rsCarrito.getString("nombreProducto");
            double precio = rsCarrito.getDouble("precio");
            int cantidad = rsCarrito.getInt("cantidad");
            double isv = rsCarrito.getDouble("isv");

            // Insertar cada producto comprado en la tabla OrdenDetalles
            String sqlDetalles = "INSERT INTO ordenesUsuarios (IdOrden, IdProducto, nombreProducto, precio, cantidad, isv) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement stmtDetalles = db.getConexion().prepareStatement(sqlDetalles);
            stmtDetalles.setInt(1, idOrden);
            stmtDetalles.setInt(2, idProducto);
            stmtDetalles.setString(3, nombreProducto);
            stmtDetalles.setDouble(4, precio);
            stmtDetalles.setInt(5, cantidad);
            stmtDetalles.setDouble(6, isv);
            stmtDetalles.executeUpdate();
        }

        // Vaciar el carrito después de la compra
        String sqlVaciar = "DELETE FROM carritos WHERE idUsuario = ?";
        PreparedStatement stmtVaciar = db.getConexion().prepareStatement(sqlVaciar);
        stmtVaciar.setInt(1, IdUsuario);
        stmtVaciar.executeUpdate();
        
        Thread.sleep(3000);

        db.desconectar();
        response.sendRedirect("misOrdenes.jsp");
    } catch (Exception e) {
        e.printStackTrace();
        response.getWriter().write("Error al procesar el pago.");
    } 

%>

