<%-- 
    Document   : crearProducto
    Created on : 28 feb 2025, 12:18:56 p. m.
    Author     : pedro.guifarro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="icon" href="https://acosa.com.hn/wp-content/uploads/2025/01/cropped-405502621_742262057944092_7093327109216817924_n-1-32x32.jpg" sizes="32x32">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link rel="stylesheet" href="estilos.css">
        <title>Crear Producto</title>
    </head>
    <body>

        <%
            HttpSession sesionI = request.getSession(false);
            if (sesionI == null || sesionI.getAttribute("usuarioCorreo") == null) {
                response.sendRedirect("iniciarSesion.jsp");
                return;
            }
        %>


        <header>

            <nav class="navbar">
                <div class="logo-nav">
                    <a href="index.jsp"><img src="Recursos/logo.webp" alt="Logo"></a>
                </div>

                <div class="opciones">
                    <a href="homeAdmin.jsp">Home</a>
                    <a href="manejoUsuarios.jsp">Manejo de usuarios</a>
                    <a href="manejoProductos.jsp">Manejo de productos</a>
                    <a href="cerrarSesion.jsp" class="salir">Salir <i class="fa-solid fa-right-from-bracket"></i></a>

                </div>

            </nav>

        </header>
        <!------------------------------------------------------------------------------------------------>
        <main>
            <div class="crear-prod">
                <h1>Crear Producto</h1>
                <form action="procesarRegistroProducto.jsp" method="post">
                    <div class="co-nom">

                        <div>
                            <label for="nombre">Nombre de prducto<b>*</b></label>
                            <input type="text" id="nombreProduc" name="nombre"  placeholder="Ingrese el nombre" required>
                            <p id="alertNombreProductos" style="color: red;"></p>
                        </div>
                    </div>

                    <div class="descrip-prod">
                        <label for="descripcion">Descripción <b>*</b></label>
                        <textarea id="descripcionProduc" name="descripcion" placeholder="Ingrese la descripción" required></textarea>
                        <p id="alertDescripcion" style="color: red;"></p>
                    </div>

                    <div class="cargarImagen">
                        <label for="imagen">Imagen</label>
                        <input type="text" id="imagen" name="imagen">
                    </div>

                    <div class="prec-imp">
                        <div>
                            <label for="precio">Precio <b>*</b></label>
                            <input type="number" id="precioProduc" name="precio" placeholder="Ingrese el precio" required>
                            <p id="alertPrecio" style="color: red;"></p>
                        </div>

                        <div>
                            <label for="isv">ISV (%) <b>*</b></label>
                            <input type="text" id="isvProduc" name="isv" class="input-producto" placeholder="Ingrese el ISV" required>
                            <p id="alertISV" style="color: red;"></p>
                        </div>
                    </div>

                    <button type="submit" class="btn-prod"  id="btnCrearProduc" >Guardar Producto</button>
                </form>
            </div>
        </main>

        <!------------------------------------------------------------------------------------------------>

        <footer>
            <h3 class="h3">Contactanos</h3>
            <div class="redesSociales">
                <a href=""><i class="fa-brands fa-facebook"></i></a>
                <a href=""><i class="fa-brands fa-telegram"></i></a>
                <a href=""><i class="fa-brands fa-whatsapp"></i></a>
                <a href=""><i class="fa-brands fa-instagram"></i></a>
            </div>

            <div class="copy">
                <p>Copyright 2025 © <b>ACOSA</b></p>
            </div>
            <div class="politicas">
                <a href="">
                    <p>Política de Privacidad</p>
                </a>
                <a href="">
                    <p>Terminos y condiciones</p>
                </a>
            </div>
        </footer>
    </body>
    
    
<script src="funcion.js"></script>
<script src="validacion.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</html>