<%-- 
    Document   : iniciarSesion
    Created on : 28 feb 2025, 12:00:30 p. m.
    Author     : pedro.guifarro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="icon" href="https://acosa.com.hn/wp-content/uploads/2025/01/cropped-405502621_742262057944092_7093327109216817924_n-1-32x32.jpg" sizes="32x32">
        <link rel="stylesheet" href="forms.css">
        <title>Iniciar sesión</title>
    </head>
    <body>



        <div class="formulario-inicio">
            <h1>Inicio de sesión</h1>
            <form name="loginform" method="post" accept-charset="UTF-8" action="autenticacion.jsp">

                <label for="usuarioCorreo">Usuario <b>*</b></label>
                <br>
                <input type="text" placeholder="Usuario" id="usuarioCorreo" name="usuarioCorreo" class="inputs" required>
                <p id="alertUsuarioCorreo" style="color: red;"></p>

                <br>
                <label for="password">Contraseña <b>*</b></label>
                <br>
                <input type="password" placeholder="Contraseña" name="password" class="inputs"  required>
                <p id="alertPassword" style="color: red;"></p>
                
                <p id="mensajeError" style=" margin: 5px; color: red; text-align: center;">
                    <% if (request.getParameter("error") != null) { %>
                    Usuario o contraseña incorrectos.
                    <% }%>
                </p>

                <div class="btns-ini">
                    <input type="submit" id="botonAccederSesion" name ="btn-acceder" class="bt-acceder" value="Acceder">
                    <a href="recuperar.jsp" id="restablecerPassword">Restablecer contraseña</a>
                </div>

            </form>




            <div class="btns-ini">
                <a href="index.jsp" id="restablecerPassword" style="color: white; margin-top: 30px;">Regresar</a>
            </div>



        </div>

    </body>

    <script src="funcion.js"></script>
    <script src="validacion.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</html>