<%-- 
    Document   : recuperar
    Created on : 09-mar-2025, 17:14:36
    Author     : pedro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="javax.mail.Transport"%>
<%@page import="javax.mail.internet.MimeMultipart"%>
<%@page import="javax.activation.FileDataSource"%>
<%@page import="javax.activation.DataHandler"%>
<%@page import="javax.mail.internet.MimeBodyPart"%>
<%@page import="javax.mail.BodyPart"%>
<%@page import="javax.mail.internet.InternetAddress"%>
<%@page import="javax.mail.Message"%>
<%@page import="javax.mail.internet.MimeMessage"%>
<%@page import="java.util.Properties"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.security.SecureRandom"%>
<%@page import="javax.mail.Session"%>
<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%@page import="newPass.*"%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="icon" href="https://acosa.com.hn/wp-content/uploads/2025/01/cropped-405502621_742262057944092_7093327109216817924_n-1-32x32.jpg" sizes="32x32">
    <link rel="stylesheet" href="forms.css">
    <title>Recuperar Contraseña</title>
</head>
<body>

<div class="formulario-inicio">
        <h1>Recuperar Contraseña</h1>
        <form action="recuperar.jsp" method="POST">
            <label for="correo">Correo <b>*</b></label>
            <br>
            <input type="email" placeholder="Correo registrado" id="correo" name="correo" class="inputs" required>
            <p id="alertCorreo" style="color: red;"></p>

            <div class="btns-ini">
                <input type="submit" name="btok" class="bt-acceder" value="Recuperar contraseña">
            </div>
        </form>

        <div class="btns-ini">
            <a href="iniciarSesion.jsp" id="restablecerPassword" style="color: white; margin-top: 30px;">Regresar</a>
        </div>
    </div>

<%
if (request.getParameter("btok") != null) {
    String correoDestino = request.getParameter("correo");

    Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
    db.conectar();
    db.query.execute("SELECT correo, nombre, apellido FROM usuarios WHERE correo='" + correoDestino + "'");
    ResultSet rs = db.query.getResultSet();

    if (rs.next()) {
        
        String nuevaPass = newPass.generar();

        // Guardar nueva contraseña en la base de datos
        db.query.execute("UPDATE usuarios SET password='" + nuevaPass + "' WHERE correo='" + correoDestino + "'");
        db.desconectar();

        // Configuración de correo
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getDefaultInstance(props);
        MimeMessage mensaje = new MimeMessage(mailSession);

        try {
            mensaje.addRecipient(Message.RecipientType.TO, new InternetAddress(correoDestino));
            mensaje.setSubject("Recuperación de contraseña");
            mensaje.setText("Hola " + rs.getString("nombre") + " " + rs.getString("apellido") + ",\n\nTu nueva contraseña es: " + nuevaPass);
            mensaje.setFrom(new InternetAddress("webcart837@gmail.com"));

            Transport transport = mailSession.getTransport("smtp");
            transport.connect("smtp.gmail.com", "webcart837@gmail.com", "qlnq anxp pxya lfbf");
            transport.sendMessage(mensaje, mensaje.getAllRecipients());
            transport.close();

            out.print("<script>alert('Se ha enviado una nueva contraseña a tu correo.');</script>");
        } catch (Exception e) {
            out.print("Error: " + e.toString());
        }
    } else {
        out.print("<script>alert('El correo ingresado no está registrado.');</script>");
    }
}
%>

</body>
</html>