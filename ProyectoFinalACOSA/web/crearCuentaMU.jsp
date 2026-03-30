<%-- 
    Document   : crearCuenta
    Created on : 28 feb 2025, 12:11:35 p. m.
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
        <title>Registrarse</title>
    </head>
    <body>
        <main>

            <%
                HttpSession sesionI = request.getSession(false);
                if (sesionI == null || sesionI.getAttribute("usuarioCorreo") == null) {
                    response.sendRedirect("iniciarSesion.jsp");
                    return;
                }
            %>


            <div class="formulario-regis">
                <h1>Registrarse</h1>
                <form action="procesarRegistroMU.jsp" method="post" >
                    <div class="nombre">
                        <div>
                            <label for="nombre">Nombre <b>*</b></label>
                            <input type="text" placeholder="Nombre" id="nombre" name="nombre" required>
                            <p id="alertNombreRegistro" style="color: red;"></p>
                        </div>
                        <div>
                            <label for="apellido">Apellido <b>*</b></label>
                            <input type="text" placeholder="Apellido" id="apellido" name="apellido" required>
                            <p id="alertApellidoRegistro" style="color: red;"></p>
                        </div>
                    </div>
                    <div class="correo-regis">
                        <label for="correo">Correo electrónico <b>*</b></label>
                        <input type="email" placeholder="usuario@example.com" id="correo" name="correo" required>
                        <p id="alertCorreoRegistro" style="color: red;"></p>
                    </div>
                    <div class="password">
                        <label for="password">Contraseña <b>*</b></label>
                        <input type="password" placeholder="Contraseña" name="password" id="password" required>
                        <p id="alertPasswordRegistro" style="color: red;"></p>
                    </div>
                    <div class="btns-regis">
                        <button type="submit" id="botonRegistrar">Registrarse</button>
                        
                    </div>
                </form>
                
                 <div class="btns-ini">
                    <a href="manejoUsuarios.jsp" style="color: white; margin-top: 30px;"> Regresar</a>
                </div>
            </div>

        </main>


        <%
            String msg = request.getParameter("msg");
            if (msg != null) {
        %>
        <script>alert("<%= msg%>");</script>
        <%
            }%>


    </body>
<script src="funcion.js"></script>
<script src="validacion.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</html>