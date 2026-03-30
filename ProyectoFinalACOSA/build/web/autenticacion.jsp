<%@page import="java.sql.*"%> 
<%@page import="database.*"%>
<%@page import="paqueteAcosa.Server_Service"%>
<%@page import="paqueteAcosa.Server"%>
 
<%
    paqueteAcosa.Server_Service servicio = new paqueteAcosa.Server_Service();
    paqueteAcosa.Server port = servicio.getServerPort();
%>

<%
    String usuario = request.getParameter("usuarioCorreo"); // Supongamos que recibes esto desde un formulario
    HttpSession sesion = request.getSession();
    sesion.setAttribute("usuarioCorreo", usuario);
%>

<%
    try {
        Dba db = new Dba(application.getRealPath("") + "/Proyecto.accdb");
        db.conectar();
        db.query.execute("select IdUsuario, correo, password, rol, nombre, apellido from usuarios");
        ResultSet rs = db.query.getResultSet();
        String centinela = "n";
        String rol = "";
        String nombreU = "";
        String apellidoU = "";
        int IdUsuarioU = 0;

        while (rs.next()) {
            if (request.getParameter("usuarioCorreo").equals(rs.getString(2))
                    && request.getParameter("password").equals(rs.getString(3))) {
                centinela = "s";
                rol = rs.getString(4); // Obtiene el rol del usuario
                nombreU = rs.getString(5);
                apellidoU = rs.getString(6);
                IdUsuarioU = rs.getInt(1);
                
                out.println("ID Usuario encontrado: " + IdUsuarioU);
                break;
            }
        }

        if (centinela.equals("s")) {
            // Guardar variables de sesión
            session.setAttribute("s_user", request.getParameter("usuarioCorreo"));
            session.setAttribute("s_pass", request.getParameter("password"));
            session.setAttribute("s_rol", rol);
            session.setAttribute("s_nombre", nombreU);
            session.setAttribute("s_apellido", apellidoU);
             session.setAttribute("s_IdUsuario", IdUsuarioU);

            // Redirigir según el rol
            if ("administrador".equalsIgnoreCase(rol)) {
                request.getRequestDispatcher("homeAdmin.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("home.jsp").forward(request, response);
            }
        } else {
                response.sendRedirect("iniciarSesion.jsp?error=1");
        }
        
        db.desconectar();
    } catch (Exception e) {
        e.printStackTrace();
        out.println("Hubo un error: " + e.getMessage());
    }
%>

