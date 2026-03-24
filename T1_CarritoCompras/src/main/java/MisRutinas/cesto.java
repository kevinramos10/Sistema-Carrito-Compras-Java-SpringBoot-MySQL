package MisRutinas;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import javax.servlet.http.HttpSession;

public class cesto extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            // Enlaces del carrito
            String enlace1 = "<a href='index.jsp' class='btn btn-primary'>Seguir Comprando</a>";
            String enlace2 = "<a href='pagar.jsp' class='btn btn-success'>Pagar Compra</a>";
            String enlace3 = "<a href='cancelar.jsp' class='btn btn-danger'>Cancelar Compra</a>";
            
            // Variable de la clase BD
            BD ObjBD = new BD();
            // Recuperando los valores del formulario
            String IdPro = (String)request.getParameter("txtid");
            int Cant =  Integer.parseInt(request.getParameter("txtcant"));
            // Agregar los valores del formulario a un objeto de tipo carrito
            carrito ObjC = new carrito(IdPro, Cant);
            // Variable para acceder a la sesion del proyecto web
            HttpSession MiSesion = request.getSession();
            // Declarar un ArrayList de tipo carrito
            ArrayList<carrito> Lista = null;
            // Recuperando los elementos almacenados en la sesion
            Lista = (ArrayList<carrito>)MiSesion.getAttribute("cesto");
            
            // Verificar si logro recuperar valores de la sesion
            if(Lista == null) {
                Lista = new ArrayList<carrito>();
                Lista.add(ObjC);
            } else {
                // Si ya existen elementos en la lista
                boolean encontrado = false;
                for(int i = 0; i < Lista.size(); i++) {
                    carrito Obj = Lista.get(i);
                    if(Obj.getIdProducto().equalsIgnoreCase(IdPro)) {
                        encontrado = true;
                        Obj.setCantidad(Obj.getCantidad() + Cant);
                        Lista.set(i, Obj);
                        break;
                    }
                }    
                // Si no encontró el producto, añadirlo al cesto
                if(!encontrado && Cant != 0) {
                    Lista.add(ObjC);
                }
            }
            
            // Actualizar el valor de la sesión
            if(Cant != 0) MiSesion.setAttribute("cesto", Lista);
            
            // Construir la factura
            out.print("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css' rel='stylesheet'>");
            out.print("<div class='container mt-5'>");
            out.print("<h2 class='text-center'>Carrito de Compras</h2>");
            out.print("<table class='table table-bordered table-striped'>");
            out.print("<thead class='thead-light'><tr>");
            out.print("<th>Item</th><th>IdProducto</th><th>Descripcion</th><th>Imagen</th><th>Precio</th><th>Cantidad</th><th>Sub-Total</th><th>Opciones</th>");
            out.print("</tr></thead><tbody>");

            double Total = 0; 
            for (int i = 0; i < Lista.size(); i++) {
                Productos Obj = ObjBD.InfoProducto(Lista.get(i).getIdProducto());
                String enlace = "suprimir.jsp?id=" + Obj.getIdProducto();
                double Precio = Obj.getPrecioUnidad();
                int Cantidad = Lista.get(i).getCantidad();
                double SubTotal = Precio * Cantidad;
                Total += SubTotal;

                out.print("<tr>");
                out.print("<td>" + (i + 1) + "</td>");
                out.print("<td>" + Obj.getIdProducto() + "</td>");
                out.print("<td>" + Obj.getDescripcion() + "</td>");
                out.print("<td><img src='imagenes/" + Obj.getImagen() + "' width='50' height='50'></td>");
                out.print("<td>S/. " + Precio + "</td>");
                out.print("<td>" + Cantidad + "</td>");
                out.print("<td>S/. " + SubTotal + "</td>");
                out.print("<td><a href='" + enlace + "' class='btn btn-danger btn-sm'>Suprimir</a></td>");
                out.print("</tr>");
            }
            out.print("</tbody><tfoot class='thead-light'><tr><th colspan='6'>TOTAL GENERAL</th><th>S/. " + Total + "</th><th></th></tr></tfoot>");
            out.print("</table>");
            out.print("<div class='text-center'>" + enlace1 + " " + enlace2 + " " + enlace3 + "</div>");
            out.print("</div>");

            // Guardar valores en sesión
            MiSesion.setAttribute("numarticulos", Lista.size());
            MiSesion.setAttribute("total", Total);
        } finally {            
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}