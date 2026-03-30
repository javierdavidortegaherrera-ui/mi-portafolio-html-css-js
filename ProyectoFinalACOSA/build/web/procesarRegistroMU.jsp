<%@page import="java.sql.*"%>
<%@page import="database.*"%>
<%
    String mensaje = "";
    String redirectURL = "crearCuentaMU.jsp"; // Redirección predeterminada

    try {
        // Conectar a la base de datos
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();

        // Obtener datos del formulario
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String rol = "normal"; // Todos los nuevos usuarios serán "normal"

        // Verificar si el correo ya existe en la base de datos
        String checkUser = "SELECT COUNT(*) FROM usuarios WHERE correo = ?";
        PreparedStatement checkStmt = db.getConexion().prepareStatement(checkUser);
        checkStmt.setString(1, correo);
        ResultSet rs = checkStmt.executeQuery();
        rs.next();

        if (rs.getInt(1) > 0) {
            mensaje = "El correo ya esta registrado. Intenta con otro.";
        } else {
            // Insertar usuario en la base de datos
            String sql = "INSERT INTO usuarios (nombre, apellido, correo, password, rol) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmt = db.getConexion().prepareStatement(sql);
            stmt.setString(1, nombre);
            stmt.setString(2, apellido);
            stmt.setString(3, correo);
            stmt.setString(4, password);
            stmt.setString(5, rol);
            int filasAfectadas = stmt.executeUpdate();

            if (filasAfectadas > 0) {
                mensaje = "Usuario registrado correctamente.";
               redirectURL = "manejoUsuarios.jsp";
            } else {
                mensaje = "Error al registrar el usuario.";
            }
        }

        db.desconectar();
    } catch (Exception e) {
        mensaje = "Error en el registro: " + e.getMessage();
    }

    // Redirigir con el mensaje como parámetro en la URL
    response.sendRedirect(redirectURL + "?msg=" + java.net.URLEncoder.encode(mensaje, "UTF-8"));
%>
