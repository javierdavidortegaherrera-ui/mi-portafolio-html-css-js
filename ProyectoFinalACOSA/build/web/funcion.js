/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */



/* global fetch */

function formRegistro() {
    document.getElementById("registrar").addEventListener("click", function () {

        window.location.href = "crearCuenta.jsp";

    });

}

function formIniciar() {
    document.getElementById("iniciar").addEventListener("click", function () {

        window.location.href = "iniciarSesion.jsp";

    });

}

function regisProdct() {
    document.getElementById("registrarProducto").addEventListener("click", function () {

        window.location.href = "crearProducto.jsp";

    });

}

function acceder() {
    document.getElementById("acceder").addEventListener("click", function () {

        window.location.href = "home.jsp";

    });

}

/*----------------------------manejo de usuario-----------------------------------*/
function editarUsuario(id, nombre, apellido, correo, password, rol) {
    // Mostrar formulario de edición
    document.getElementById("formulario-edicion").style.display = "block";

    // Asignar los valores actuales al formulario
    document.getElementById("idUsuario").value = id;
    document.getElementById("nombreUsuario").value = nombre;
    document.getElementById("apellidoUsuario").value = apellido;
    document.getElementById("correoUsuario").value = correo;
    document.getElementById("pasword").value = password;
    document.getElementById("rolUsuario").value = rol;


}

function ocultarFormularioE() {
    // Ocultar el formulario de edición
    document.getElementById("formulario-edicion").style.display = "none";
}

function eliminarUsuario(id) {
    if (confirm('¿Estás seguro de que quieres eliminar este usuario?')) {
        // Enviar solicitud para eliminar el usuario (usando GET)
        window.location.href = "eliminarUsuario.jsp?id=" + id;
    }
}

/*--------------------------------------manejo de producto-------------------------------------------------*/
function editarProducto(id, nombre, descripcion, imagen, precio, isv) {
    // Mostrar el formulario de edición
    document.getElementById("formulario-edicion-producto").style.display = "block";

    // Asignar valores a los campos del formulario
    document.getElementById("idProducto").value = id;
    document.getElementById("nombreProducto").value = nombre;
    document.getElementById("descripcion").value = descripcion;
    document.getElementById("imagen").value = imagen;
    document.getElementById("precioProducto").value = precio;
    document.getElementById("isvProducto").value = isv;
}

function ocultarFormularioP() {
    // Ocultar el formulario de edición
    document.getElementById("formulario-edicion-producto").style.display = "none";
}

function eliminarProductoP(id) {
    if (confirm('¿Estás seguro de que quieres eliminar este producto?')) {
        // Enviar solicitud para eliminar el usuario (usando GET)
        window.location.href = "eliminarProducto.jsp?id=" + id;
    }
}


/*------------------------------seccion pago------------------------------------------------*/

document.addEventListener("DOMContentLoaded", function () {
    const botonComprar = document.getElementById("botonComprar");
    const seccionPago = document.getElementById("seccionPago");
    const montoPagoInput = document.getElementById("montoPago");
    const formPago = document.getElementById("formPago");
    const mensajeCambio = document.getElementById("mensajeCambio");
    const resumenOrden = document.getElementById("resumenOrden");
    const montoTotalSpan = document.getElementById("montoTotal");

    if (!montoTotalSpan) {
        console.error("Elemento montoTotalSpan no encontrado.");
        return;
    }

    const totalPagar = parseFloat(montoTotalSpan.innerText.replace(/[^\d.]/g, ""));

    // Si el total es 0, simplemente deshabilitamos el botón y no mostramos mensaje alguno
    if (window.location.pathname.includes("carritoCompra.jsp") && totalPagar === 0) {
        botonComprar.disabled = true;
        return;
    }

    botonComprar.addEventListener("click", function () {
        seccionPago.classList.remove("ocultar");
        mensajeCambio.classList.add("ocultar");
        resumenOrden.classList.add("ocultar");
        montoPagoInput.value = "";
    });

    // Validar antes de enviar el formulario
    formPago.addEventListener("submit", function (event) {
        const montoIngresado = parseFloat(montoPagoInput.value);

        if (isNaN(montoIngresado) || montoIngresado <= 0) {
            alert("Por favor, ingrese un monto válido.");
            event.preventDefault();
            return;
        }

        if (montoIngresado < totalPagar) {
            alert("El monto ingresado es menor al total. Ingrese un monto válido.");
            event.preventDefault();
            return;
        }

        if (montoIngresado > totalPagar) {
            const cambio = montoIngresado - totalPagar;
            mensajeCambio.innerHTML = `<p>Su cambio es: L ${cambio.toFixed(2)}</p>`;
            mensajeCambio.classList.remove("ocultar");
        }

        mensajeCambio.classList.remove("ocultar");
        resumenOrden.innerHTML = `<p>¡Compra realizada con éxito!</p>`;
        resumenOrden.classList.remove("ocultar");
    });

    const cancelarPago = document.getElementById("cancelarPago");
    cancelarPago.addEventListener("click", function () {
        seccionPago.classList.add("ocultar");
        montoPagoInput.value = "";
    });
});

/*-------------------------Eliminar producto de carrio----------------------------*/

function eliminarDelCarrito(id) {

    document.getElementById("Id").value = id;

    if (confirm('¿Estás seguro de que quieres eliminar este producto de tu carrito?')) {
        // Enviar solicitud para eliminar el usuario (usando GET)
        window.location.href = "eliminarCarrito.jsp?id=" + id;
    }

}






/*----------------------------------barra busqueda-----------------------------------------*/

document.addEventListener("DOMContentLoaded", function () {
    const buscarInput = document.getElementById("buscarInput");
    const buscarBtn = document.getElementById("buscarBtn");
    const mensajeBusca = document.getElementById("mjsNoHayProd");
    const productos = document.querySelectorAll(".card-prod");  // Selecciona todos los productos

    // Asegurar que el mensaje está oculto al inicio
    mensajeBusca.style.display = "none";

    // Función para filtrar productos
    function filtrarProductos() {
        const filtro = buscarInput.value.toLowerCase().trim();  // Convertir a minúsculas y eliminar espacios extra
        let productosVisibles = 0;

        productos.forEach(function (producto) {
            const nombreProducto = producto.querySelector(".nom-prod").textContent.toLowerCase();

            if (nombreProducto.includes(filtro)) {
                producto.style.display = "";  // Mostrar producto si coincide
                productosVisibles++;
            } else {
                producto.style.display = "none";  // Ocultar si no coincide
            }
        });

        // Mostrar u ocultar el mensaje de "No hay productos"
        if (productosVisibles === 0) {
            mensajeBusca.innerHTML = `
                    <div style="display: flex; justify-content: center; align-items: center;">
                        <div style="background-color:#ffc8b9; padding:10px; border-radius:5px;">
                            <p style=" font-weight: 700; font-size: 18px; color: #e33b0e;">¡No hay productos que coincidan con tu búsqueda!</p>
                        </div>
                    </div>`;
            mensajeBusca.style.display = "block";  // Mostrar mensaje
        } else {
            mensajeBusca.style.display = "none";  // Ocultar mensaje si hay productos
        }
    }

    // Evento para botón de búsqueda
    buscarBtn.addEventListener("click", function (event) {
        event.preventDefault();  // Evitar que se envíe el formulario
        filtrarProductos();
    });

    // Evento para búsqueda al presionar "Enter"
    buscarInput.addEventListener("keyup", function (event) {
        if (event.key === "Enter") {
            filtrarProductos();
        }
    });
});


/*------------------------------incrementar producto--------------------------------------------------*/
document.addEventListener("DOMContentLoaded", function () {
    var cantidadSpan = document.getElementById("cantidad");
    var cantidadInput = document.getElementById("cantidadInput");
    var incrementarBtn = document.getElementById("incrementar");
    var decrementarBtn = document.getElementById("decrementar");

    incrementarBtn.addEventListener("click", function () {
        var cantidad = parseInt(cantidadSpan.textContent);
        cantidad++;
        cantidadSpan.textContent = cantidad;
        cantidadInput.value = cantidad; // Actualizar el input oculto
    });

    decrementarBtn.addEventListener("click", function () {
        var cantidad = parseInt(cantidadSpan.textContent);
        if (cantidad > 1) { // Evitar números negativos o 0
            cantidad--;
            cantidadSpan.textContent = cantidad;
            cantidadInput.value = cantidad; // Actualizar el input oculto
        }
    });
});


