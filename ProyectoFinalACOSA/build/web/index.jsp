<%-- 
    Document   : index
    Created on : 28 feb 2025, 11:51:08 a. m.
    Author     : pedro.guifarro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="paqueteAcosa.Server"%>
<%@page import="paqueteAcosa.Server_Service"%>

<%
    Server_Service servicio = new Server_Service();
    Server port = servicio.getServerPort();
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="icon" href="https://acosa.com.hn/wp-content/uploads/2025/01/cropped-405502621_742262057944092_7093327109216817924_n-1-32x32.jpg" sizes="32x32">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link rel="stylesheet" href="estilos.css">
        <title>ACOSA</title>
    </head>
    <body>

        <header>
            <div class="logo">
                <a href="index.jsp"><img src="Recursos/logo.webp" alt="Logo"></a>
            </div>
        </header>



        <main>

            <div class="btn-acce">

                <div class="registrar">
                    <button id="registrar" onclick="formRegistro()">Registrar</button>
                </div>

                <div class="iniciarSesion">
                    <button id="iniciar" onclick="formIniciar()">Iniciar Sesión</button>
                </div>
            </div>


            <!--------------------------------------------------articulos---------------------------------------------->

            <div class="publicidad">
                <img src="Recursos/Banner2.png" alt="">
            </div>

            <div class="articulos">
                <div class="card">
                    <a href="<%= port.getImagenArticulo1()%>">
                        <img src="https://acosa.com.hn/wp-content/uploads/2025/01/shutterstock_2407934465-300x198.jpg" class="card-img-top" alt="...">
                    </a>
                    <div class="card-body">
                        <h4>Guía de Regalos para el 14 de Febrero 💝</h4><br>
                        <p class="card-text"><%= port.getInforArticulo1()%></p>
                    </div>
                </div>

                <div class="card">
                    <a href="<%= port.getImagenArticulo2()%>">
                    <img  src="https://acosa.com.hn/wp-content/uploads/2025/01/shutterstock_2357258555-copia-300x200.webp" class="card-img-top" alt="...">
                    </a>
                    <div class="card-body">
                        <h4>¿Qué impresora necesito? <br>¿Cuál debo comprar?</h4><br>
                        <p class="card-text"><%= port.getInforArticulo2()%></p>
                    </div>
                </div>

                <div class="card">
                    <a href="<%= port.getImagenArticulo3()%>">
                    <img src="https://acosa.com.hn/wp-content/uploads/2025/01/shutterstock_2242139133-300x200.jpg" class="card-img-top" alt="...">
                    </a>
                    <div class="card-body">
                        <h4>¿Qué laptop comprar? <br>Encuentra la mejor opción según tus necesidades</h4>
                        <p class="card-text"><%= port.getInforArticulo3()%></p>
                    </div>
                </div>

                <div class="card">
                    <a href="<%= port.getImagenArticulo4()%>">
                     <img src="https://acosa.com.hn/wp-content/uploads/2025/01/WhatsApp-Image-2025-01-30-at-9.10.08-AM-300x225.jpeg" class="card-img-top" alt="...">
                    </a>
                    <div class="card-body">
                        <h4>Tipos de Cuadernos <br>¿Cuál elegir?</h4><br>
                        <p class="card-text"><%= port.getInforArticulo4()%></p>
                    </div>
                </div>
            </div>

            <div class="promos">
                <img src="Recursos/Banner4.png" alt="">
            </div>

        </main>

        <!-------------------------------------------------------------------------------------------------------------------------------->
        <footer>
            <h3 class="h3">Contactanos</h3>
            <div class="redesSociales">
                <a href="<%= port.getFB()%>"><i class="fa-brands fa-facebook"></i></a>
                <a href="<%= port.getTelegram()%>"><i class="fa-brands fa-telegram"></i></a>
                <a href="<%= port.getWhatsApp()%>"><i class="fa-brands fa-whatsapp"></i></a>
                <a href="<%= port.getInstagram()%>"><i class="fa-brands fa-instagram"></i></a>
            </div>

            <div class="copy">
                <p>Copyright 2025 © <b>ACOSA</b></p>
            </div>
            <div class="politicas">
                <a href="https://acosa.com.hn/privacy-policy/">
                    <p>Política de Privacidad</p>
                </a>

            </div>
        </footer>
    </body>

    <script src="funcion.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</html>
