package MisRutinas;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/procesarRegistro")
public class ProcesarRegistro extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Recuperar los datos del formulario
        String idCliente = request.getParameter("idCliente");
        String apellidos = request.getParameter("apellidos");
        String nombres = request.getParameter("nombres");
        String direccion = request.getParameter("direccion");
        String fechaNacimiento = request.getParameter("fechaNacimiento");
        String sexo = request.getParameter("sexo");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");

        // Crear un nuevo objeto de BD y almacenar la información
        BD ObjBD = new BD();
        Clientes nuevoCliente = new Clientes(idCliente, apellidos, nombres, direccion, fechaNacimiento, sexo.charAt(0), correo, password, '1');
        
        try {
            ObjBD.InsertarCliente(nuevoCliente);
            // Redirigir a una página de éxito o login
            response.sendRedirect("registroExitoso.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("registroError.jsp");
        }
    }
}
