// Inicio de sesión
const usuarioCorreo = document.getElementById("usuarioCorreo");
const password = document.querySelector("input[name='password']");

const alertUsuarioCorreo = document.getElementById("alertUsuarioCorreo");
const alertPassword = document.getElementById("alertPassword");
const botonAcceder = document.getElementById("botonAccederSesion");

// Registro
const nombre = document.getElementById("nombre");
const apellido = document.getElementById("apellido");
const correoRegistro = document.getElementById("correo"); 
const passwordRegistro = document.getElementById("password");

const alertNombre = document.getElementById("alertNombreRegistro");
const alertApellido = document.getElementById("alertApellidoRegistro");
const alertCorreoReg = document.getElementById("alertCorreoRegistro");
const alertPasswordReg = document.getElementById("alertPasswordRegistro");
const botonRegistrar = document.getElementById("botonRegistrar");

// Crear Producto
const nombreProducto = document.getElementById("nombreProduc");
const descripcionProducto = document.getElementById("descripcionProduc");
const precioProducto = document.getElementById("precioProduc");
const isvProducto = document.getElementById("isvProduc");

const alertNombreProductos = document.getElementById("alertNombreProductos");
const alertDescripcion = document.getElementById("alertDescripcion");
const alertPrecio = document.getElementById("alertPrecio");
const alertISV = document.getElementById("alertISV");
const botonCrearProducto = document.getElementById("btnCrearProduc");

const regEmail = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const regNumerico = /^[0-9]+$/;
const regDecimal = /^[0-9]+(\.[0-9]+)?$/;
const regTexto = /^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/;


function validarSesion() {
    const valido = true;

    if (!usuarioCorreo.value.match(regEmail)) {
        alertUsuarioCorreo.textContent = "Ingrese un email válido.";
        valido = false;
    } else {
        alertUsuarioCorreo.textContent = "";
    }

    if (password.value.length < 8) {
        alertPassword.textContent = "La contraseña debe tener al menos 8 caracteres.";
        valido = false;
    } else {
        alertPassword.textContent = "";
    }

    if (valido) {
        window.location.href = "home.jsp";
    }
}

function validarRegistro() {
    const valido = true;

    if (!nombre.value.trim()) {
        alertNombre.textContent = "El nombre es obligatorio.";
        valido = false;
    } else if (!nombre.value.match(regTexto)) {
        alertNombre.textContent = "El nombre solo debe contener letras.";
        valido = false;
    } else {
        alertNombre.textContent = "";
    }

    if (!apellido.value.trim()) {
        alertApellido.textContent = "El apellido es obligatorio.";
        valido = false;
    } else if (!apellido.value.match(regTexto)) {
        alertApellido.textContent = "El apellido solo debe contener letras.";
        valido = false;
    } else {
        alertApellido.textContent = "";
    }

    if (!correoRegistro.value.trim()) {
        alertCorreoReg.textContent = "El correo es obligatorio.";
        valido = false;
    } else if (!correoRegistro.value.match(regEmail)) {
        alertCorreoReg.textContent = "Ingrese un email válido.";
        valido = false;
    } else {
        alertCorreoReg.textContent = "";
    }

    if (!passwordRegistro.value.trim()) {
        alertPasswordReg.textContent = "La contraseña es obligatoria.";
        valido = false;
    } else if (passwordRegistro.value.length < 8) {
        alertPasswordReg.textContent = "La contraseña debe tener al menos 8 caracteres.";
        valido = false;
    } else {
        alertPasswordReg.textContent = "";
    }

    if (valido) {
        alert("Registro exitoso");
        window.location.href = "home.jsp";
    }
}

function validarProducto() {
    const valido = true;

    if (!nombreProducto.value.match(regTexto)) {
        alertNombreProductos.textContent = "El nombre solo debe contener letras y espacios.";
        valido = false;
    } else {
        alertNombreProductos.textContent = "";
    }

    if (descripcionProducto.value.trim() === "") {
        alertDescripcion.textContent = "La descripción es obligatoria.";
        valido = false;
    } else {
        alertDescripcion.textContent = "";
    }

    if (!precioProducto.value.match(regDecimal)) {
        alertPrecio.textContent = "Ingrese un precio válido en formato numérico.";
        valido = false;
    } else {
        alertPrecio.textContent = "";
    }

    if (!isvProducto.value.match(regDecimal)) {
        alertISV.textContent = "Ingrese el ISV en formato numérico.";
        valido = false;
    } else {
        alertISV.textContent = "";
    }

}

if (botonAcceder) {
    botonAcceder.addEventListener("click", validarSesion);
}

if (botonRegistrar) {
    botonRegistrar.addEventListener("click", validarRegistro);
}

if (botonCrearProducto) {
    botonCrearProducto.addEventListener("click", validarProducto);
}

