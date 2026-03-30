<%-- 
    Document   : reportes
    Created on : 13-mar-2025, 20:21:58
    Author     : pedro
--%>

<%@page import="com.lowagie.text.pdf.codec.Base64.OutputStream"%>
<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.File"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="com.lowagie.text.pdf.PdfPTable"%>
<%@page import="com.lowagie.text.Paragraph"%>
<%@page import="com.lowagie.text.pdf.PdfWriter"%>
<%@page import="com.lowagie.text.Document"%>
<%@page import="java.io.IOException"%>
<%@page import="com.lowagie.text.DocumentException"%>

<%
            HttpSession sesionI = request.getSession(false);
            if (sesionI == null || sesionI.getAttribute("usuarioCorreo") == null) {
                response.sendRedirect("iniciarSesion.jsp");
                return;
            }
        %>

<%
    // Verificar si se está pidiendo la descarga de la base de datos
    if (request.getParameter("downloadDB") != null) {
        // Ruta de la base de datos en el servidor
        String dbPath = application.getRealPath("/") + "Tarea4.accdb";
        File file = new File(dbPath);

        if (file.exists()) {
            response.setContentType("application/octet-stream");
            response.setHeader("Content-Disposition", "attachment; filename=\"Tarea4.accdb\"");
            FileInputStream fis = new FileInputStream(file);
            OutputStream os = response.getOutputStream();
            
            byte[] buffer = new byte[1024];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }

            fis.close();
            os.flush();
            os.close();
        } else {
            response.getWriter().println("Error: No se encontró la base de datos.");
        }
        return; // Evita que se ejecute el código del PDF si se está descargando la base de datos
    }

    // Generar el PDF
    response.setContentType("application/pdf");
    response.setHeader("Content-Disposition", "attachment; filename=\"reporte_usuarios_productos.pdf\"");

    try {
        Document documentoPDF = new Document();
        PdfWriter.getInstance(documentoPDF, response.getOutputStream());
        documentoPDF.open();

        documentoPDF.addAuthor("Sistema de Reportes");
        documentoPDF.addCreationDate();
        documentoPDF.addSubject("Reporte de Usuarios y Productos");

        documentoPDF.add(new Paragraph("Reporte de Usuarios Activos y Productos Creados"));
        documentoPDF.add(new Paragraph("Fecha: " + new java.util.Date().toString()));
        documentoPDF.add(new Paragraph("\n"));

        // Tabla de Usuarios Activos
        documentoPDF.add(new Paragraph("Usuarios Activos"));
        PdfPTable tablaUsuarios = new PdfPTable(6); // 6 columnas
        tablaUsuarios.addCell("ID");
        tablaUsuarios.addCell("Nombre");
        tablaUsuarios.addCell("Dirección");
        tablaUsuarios.addCell("DNI");
        tablaUsuarios.addCell("Email");
        tablaUsuarios.addCell("Password");

        Dba db = new Dba(application.getRealPath("") + "/Tarea4.accdb");
        db.conectar();
        db.query.execute("SELECT Id, nombre, direccion, dni, email, password FROM usuarios WHERE estado='activo'");
        ResultSet rsUsuarios = db.query.getResultSet();

        while (rsUsuarios.next()) {
            tablaUsuarios.addCell(rsUsuarios.getString("Id"));
            tablaUsuarios.addCell(rsUsuarios.getString("nombre"));
            tablaUsuarios.addCell(rsUsuarios.getString("direccion"));
            tablaUsuarios.addCell(rsUsuarios.getString("dni"));
            tablaUsuarios.addCell(rsUsuarios.getString("email"));
            tablaUsuarios.addCell(rsUsuarios.getString("password"));
        }

        documentoPDF.add(tablaUsuarios);

        // Tabla de Productos Creados
        documentoPDF.add(new Paragraph("\nProductos Creados"));
        PdfPTable tablaProductos = new PdfPTable(5); // 5 columnas
        tablaProductos.addCell("ID");
        tablaProductos.addCell("Nombre");
        tablaProductos.addCell("Precio");
        tablaProductos.addCell("Stock");
        tablaProductos.addCell("Categoria");

        db.query.execute("SELECT id_producto, nombre, precio, stock, categoria FROM productos");
        ResultSet rsProductos = db.query.getResultSet();

        while (rsProductos.next()) {
            tablaProductos.addCell(rsProductos.getString("id_producto"));
            tablaProductos.addCell(rsProductos.getString("nombre"));
            tablaProductos.addCell(rsProductos.getString("precio"));
            tablaProductos.addCell(rsProductos.getString("stock"));
            tablaProductos.addCell(rsProductos.getString("categoria"));
        }

        documentoPDF.add(tablaProductos);

        db.desconectar();
        documentoPDF.close();

    } catch (DocumentException de) {
        throw new IOException(de.getMessage());
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reportes</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <h1>Generar Reportes</h1>
    <form action="reportes.jsp" method="get">
        <button type="submit" name="downloadDB">Descargar Base de Datos</button>
    </form>
    
    <form action="reportes.jsp" method="get">
        <button type="submit">Descargar Reporte PDF</button>
    </form>

</body>
</html>

