<%@page session="true" %>
<%@page import="MisRutinas.*" %>
<%@page import="java.util.ArrayList" %>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        color: #333;
        margin: 0;
        padding: 20px;
    }
    h1, h2 {
        color: #4CAF50;
    }
    center {
        background: #fff;
        border-radius: 8px;
        padding: 20px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        margin: 20px auto;
        width: 80%;
        max-width: 600px;
    }
    a {
        color: #4CAF50;
        text-decoration: none;
        font-weight: bold;
    }
    a:hover {
        text-decoration: underline;
    }
    ul {
        list-style-type: none;
        padding: 0;
    }
    li {
        background: #ffdddd;
        padding: 10px;
        margin: 5px 0;
        border-radius: 5px;
    }
</style>

<%
    // Recuperar valores de la sesión actual
    HttpSession MiSesion = request.getSession();
    String IdCliente = (String) MiSesion.getAttribute("IdCliente");
    String FechaVenta = (String) MiSesion.getAttribute("Fecha");

    // Verificar si el atributo "Total" existe y no es nulo
    Double totalAttribute = (Double) MiSesion.getAttribute("Total");
    double MontoTotal = (totalAttribute != null) ? totalAttribute : 0.0;

    ArrayList<carrito> Lista = (ArrayList<carrito>) MiSesion.getAttribute("cesto");
    
    BD ObjBD = new BD();
    
    boolean stockDisponible = true; 
    ArrayList<String> productosSinStock = new ArrayList<>();
    String idProductoSinStock = "";  
    String cantidadProductoSinStock = ""; 

    // Verificar si hay productos con stock 0
    for (carrito item : Lista) {
        String IdPro = item.getIdProducto();
        Productos ObjP = ObjBD.InfoProducto(IdPro);

        if (ObjP.getStock() <= 0) {
            stockDisponible = false;
            productosSinStock.add(ObjP.getDescripcion());
            idProductoSinStock = IdPro; 
            cantidadProductoSinStock = String.valueOf(item.getCantidad());
        }
    }

    if (stockDisponible) {
        // Generar el código de la venta
        int filas = ObjBD.NumeroFilas("ventas");
        String IdVenta = (filas == 0) ? "VTA0000001" : "VTA" + String.format("%07d", filas + 1);

        // Grabar fila en la tabla ventas
        Ventas ObjV = new Ventas(IdVenta, IdCliente, FechaVenta, MontoTotal, '1');
        ObjBD.InsertarVenta(ObjV);

        // Grabar filas en la tabla detalle y reducir stock
        for (carrito item : Lista) {
            String IdPro = item.getIdProducto();
            Productos ObjP = ObjBD.InfoProducto(IdPro);
            Detalle ObjD = new Detalle(IdVenta, IdPro, item.getCantidad(), ObjP.getPrecioUnidad(), '1');
            ObjBD.InsertarDetalle(ObjD);
            ObjBD.reducirStock(IdPro, item.getCantidad());
        }

        // Limpiar el cesto de la sesión
        MiSesion.removeAttribute("cesto");

        %>
        <center>
            <h1>Se ha grabado su Compra Ok</h1>
            <a href="index.jsp">Hacer Click para retornar a la Página Principal</a>
        </center>
        <%
    } else {
        // Mostrar un mensaje indicando los productos que no tienen stock
%>
        <center>
            <h2>Algunos productos no tienen stock suficiente:</h2>
            <ul>
                <%
                    for (String producto : productosSinStock) {
                        out.println("<li>" + producto + " (Stock: 0)</li>");
                    }
                %>
            </ul>
            <p>Por favor, elimine estos productos del carrito para continuar con la compra.</p>
            <a href="http://localhost:8080/T1_CarritoCompras/cesto?txtid=<%= idProductoSinStock %>&txtcant=<%= 0 %>">
                Volver al Carrito de Compras
            </a>
        </center>
<%
    }
%>
