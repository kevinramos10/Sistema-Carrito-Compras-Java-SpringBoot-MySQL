<%@page session="true" %>
<%@page import="java.util.ArrayList" %>
<%@page import="java.util.Date" %>
<%@page import="java.text.SimpleDateFormat" %>
<%@page import="MisRutinas.*"%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

<%
    BD ObjBD = new BD();
    // Recuperar valores del formulario
    String IdCliente = request.getParameter("txtid");
    String Password = request.getParameter("txtpass");

    // Verificar si el cliente existe o no
    if(!ObjBD.VerificaUsuario(IdCliente, Password)){
        out.print("<div class='alert alert-danger'>=== ERROR EN USUARIO O CONTRASEÑA ===</div>");
        out.print("<a href='pagar.jsp' class='btn btn-warning'>Identificarse otra vez</a>");
        return;
    }

    // Recuperar la información del cesto
    HttpSession MiSesion = request.getSession();
    ArrayList<carrito> Lista = (ArrayList<carrito>) MiSesion.getAttribute("cesto");

    // Recuperar información de cliente
    Clientes ObjC = ObjBD.InfoCliente(IdCliente);

    // Recuperando la fecha actual del sistema
    Date fechaActual = new Date();
    SimpleDateFormat formato = new SimpleDateFormat("yyyy-MM-dd");
    String cadenaFecha = formato.format(fechaActual);

    // Guardar en la sesión actual los datos del cliente
    MiSesion.setAttribute("IdCliente", IdCliente);
    MiSesion.setAttribute("Fecha", cadenaFecha);
%>

<div class="container mt-5">
    <h1 class="text-center">Resumen de Compra</h1>
    <div class="alert alert-info">
        <strong>Datos del Cliente:</strong> <%=ObjC.getIdCliente()%>, 
        <strong>Fecha Actual:</strong> <%=cadenaFecha%><br>
        <%=ObjC.getApellidos()%>, <%=ObjC.getNombres()%>
    </div>

    <table class="table table-bordered table-striped mt-4">
        <thead class="table-primary">
            <tr>
                <th>Item</th>
                <th>Id Producto</th>
                <th>Descripción</th>
                <th>Cantidad</th>
                <th>Precio Unidad</th>
                <th>Sub Total</th>
            </tr>
        </thead>
        <tbody>
        <%  
            double Total = 0;
            for(int i = 0; i < Lista.size(); i++){ 
                Productos ObjP = ObjBD.InfoProducto(Lista.get(i).getIdProducto());
                int Cantidad = Lista.get(i).getCantidad();
                double Precio = ObjP.getPrecioUnidad();
                double SubTotal = Cantidad * Precio;
                Total += SubTotal;
        %>
            <tr>
                <td><%=(i+1)%></td>
                <td><%=ObjP.getIdProducto()%></td>
                <td><%=ObjP.getDescripcion()%></td>
                <td><%=Cantidad%></td>
                <td>S/. <%=Precio%></td>
                <td>S/. <%=SubTotal%></td>
            </tr>    
        <% } %>
        </tbody>
        <tfoot class="table-secondary">
            <tr>
                <td colspan="5" class="text-end">TOTAL A PAGAR</td>
                <td>S/. <%=Total%></td>
            </tr>
        </tfoot>
    </table>

    <a href="pagarCompra.jsp" class="btn btn-success btn-lg">Hacer Click para pagar la Compra</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>