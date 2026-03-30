/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package descargarReportes;

import java.io.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.lowagie.text.Document;
import com.lowagie.text.Paragraph;
import com.lowagie.text.pdf.PdfWriter;
import com.lowagie.text.pdf.PdfPTable;
import java.sql.*;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import database.Dba;

@WebServlet("/DescargarReportes")
public class descargarReportes extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Configurar la respuesta para descargar un archivo ZIP
        response.setContentType("application/zip");
        response.setHeader("Content-Disposition", "attachment; filename=\"reportes.zip\"");

        // Crear un archivo ZIP en memoria
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        ZipOutputStream zipOut = new ZipOutputStream(byteArrayOutputStream);

        // Generar el PDF de usuarios
        ByteArrayOutputStream usuariosPDFStream = generarPDFUsuarios();
        agregarArchivoAlZip(zipOut, "usuarios.pdf", usuariosPDFStream);

        // Generar el PDF de productos
        ByteArrayOutputStream productosPDFStream = generarPDFProductos();
        agregarArchivoAlZip(zipOut, "productos.pdf", productosPDFStream);

        // Agregar la base de datos al ZIP
        String dbPath = getServletContext().getRealPath("/") + "Proyecto.accdb";
        File dbFile = new File(dbPath);
        if (dbFile.exists()) {
            FileInputStream fis = new FileInputStream(dbFile);
            ZipEntry dbEntry = new ZipEntry("Proyecto.accdb");
            zipOut.putNextEntry(dbEntry);
            byte[] buffer = new byte[1024];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                zipOut.write(buffer, 0, bytesRead);
            }
            fis.close();
            zipOut.closeEntry();
        } else {
            response.getWriter().println("Error: No se encontró la base de datos.");
        }

        // Finalizar el archivo ZIP y enviarlo al cliente
        zipOut.finish();
        zipOut.close();
        response.getOutputStream().write(byteArrayOutputStream.toByteArray());
        response.getOutputStream().flush();
        response.getOutputStream().close();
    }

    /**
     * Genera un PDF con la lista de usuarios.
     */
    private ByteArrayOutputStream generarPDFUsuarios() throws IOException {
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        try {
            Document documentoPDF = new Document();
            PdfWriter.getInstance(documentoPDF, outputStream);
            documentoPDF.open();

            documentoPDF.addAuthor("Sistema de Usuarios");
            documentoPDF.addCreationDate();
            documentoPDF.addSubject("Lista de Usuarios");

            documentoPDF.add(new Paragraph("Lista de Usuarios"));
            documentoPDF.add(new Paragraph(new java.util.Date().toString()));
            documentoPDF.add(new Paragraph("\n"));

            PdfPTable tabla = new PdfPTable(6); // 6 columnas
            tabla.addCell("Id");
            tabla.addCell("Nombre");
            tabla.addCell("Apellido");
            tabla.addCell("Correo");
            tabla.addCell("Contraseña");
            tabla.addCell("Rol");

            Dba db = new Dba(getServletContext().getRealPath("") + "/Proyecto.accdb");
            db.conectar();
            db.query.execute("SELECT IdUsuario, nombre, apellido, correo, password, rol FROM usuarios");
            ResultSet rs = db.query.getResultSet();

            while (rs.next()) {
                tabla.addCell(rs.getString("IdUsuario"));
                tabla.addCell(rs.getString("nombre"));
                tabla.addCell(rs.getString("apellido"));
                tabla.addCell(rs.getString("correo"));
                tabla.addCell(rs.getString("password"));
                tabla.addCell(rs.getString("rol"));
            }

            db.desconectar();
            documentoPDF.add(tabla);
            documentoPDF.close();
        } catch (Exception e) {
            e.printStackTrace();
            throw new IOException("Error al generar el PDF de usuarios.");
        }
        return outputStream;
    }

    /**
     * Genera un PDF con la lista de productos.
     */
    private ByteArrayOutputStream generarPDFProductos() throws IOException {
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        try {
            Document documentoPDF = new Document();
            PdfWriter.getInstance(documentoPDF, outputStream);
            documentoPDF.open();

            documentoPDF.addAuthor("Sistema de Productos");
            documentoPDF.addCreationDate();
            documentoPDF.addSubject("Lista de Productos");

            documentoPDF.add(new Paragraph("Lista de Productos"));
            documentoPDF.add(new Paragraph(new java.util.Date().toString()));
            documentoPDF.add(new Paragraph("\n"));

            PdfPTable tabla = new PdfPTable(5); // 4 columnas
            tabla.addCell("ID");
            tabla.addCell("Nombre");
             tabla.addCell("Imagen");
            tabla.addCell("Precio");
            tabla.addCell("ISV");

            Dba db = new Dba(getServletContext().getRealPath("") + "/Proyecto.accdb");
            db.conectar();
            db.query.execute("SELECT IdProducto, nombre,imagen, precio,isv FROM productos");
            ResultSet rs = db.query.getResultSet();

            while (rs.next()) {
                tabla.addCell(rs.getString("IdProducto"));
                tabla.addCell(rs.getString("nombre"));
                tabla.addCell(rs.getString("imagen"));
                tabla.addCell(rs.getString("precio"));
                tabla.addCell(rs.getString("isv"));
            }

            db.desconectar();
            documentoPDF.add(tabla);
            documentoPDF.close();
        } catch (Exception e) {
            e.printStackTrace();
            throw new IOException("Error al generar el PDF de productos.");
        }
        return outputStream;
    }

    /**
     * Agrega un archivo PDF al ZIP.
     */
    private void agregarArchivoAlZip(ZipOutputStream zipOut, String fileName, ByteArrayOutputStream fileStream) throws IOException {
        ZipEntry zipEntry = new ZipEntry(fileName);
        zipOut.putNextEntry(zipEntry);
        zipOut.write(fileStream.toByteArray());
        zipOut.closeEntry();
    }
}