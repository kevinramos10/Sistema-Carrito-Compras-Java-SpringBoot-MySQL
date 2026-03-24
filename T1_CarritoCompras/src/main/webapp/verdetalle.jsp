<%@page import="MisRutinas.Productos" %>
<%@page import="MisRutinas.BD"%>
<%@page import="java.util.ArrayList" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-GLhlTQ8iRABdZLl6O3oVMWSktQOp6b7In1Zl3/Jr59b6EGGoI1aFkw7cmDA6j6gD" crossorigin="anonymous">

<style>
    body {
        background-color: #f8f9fa;
        font-family: 'Arial', sans-serif;
    }

    .header {
        background-color: #343a40;
        color: white;
        padding: 20px;
        text-align: center;
    }

    .product-card {
        border: none;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        background-color: #fff;
        padding: 20px;
        margin: 20px;
        text-align: center;
    }

    .product-image {
        max-width: 100%;
        height: auto;
        border-radius: 10px;
    }

    .btn-custom {
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 20px;
        padding: 10px 20px;
        transition: background-color 0.3s;
    }

    .btn-custom:hover {
        background-color: #0056b3;
    }

    .btn-link {
        color: #007bff;
        text-decoration: none;
    }

    .btn-link:hover {
        text-decoration: underline;
    }
</style>

<%
    // Recuperar el codigo del producto
    String IdPro = request.getParameter("id");
    // Proceso de Consulta
    BD ObjBD = new BD();
    Productos ObjP = ObjBD.InfoProducto(IdPro);
%>

<div class="header">
    <h1>Detalle de Producto</h1>
</div>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="product-card">
                <h2><%=ObjP.getDescripcion()%></h2>
                <img src="imagenes/<%=ObjP.getImagen()%>" class="product-image" alt="Imagen de <%=ObjP.getDescripcion()%>">
                <form action="cesto" method="post" class="mt-3">
                    <table class="table">
                        <tr>
                            <td><strong>IdProducto:</strong></td>
                            <td><input name="txtid" value="<%=ObjP.getIdProducto()%>" readonly class="form-control" /></td>
                        </tr>
                        <tr>
                            <td><strong>Precio Unidad:</strong></td>
                            <td>S/. <%=ObjP.getPrecioUnidad()%></td>
                        </tr>
                        <tr>
                            <td><strong>Cantidad a Comprar:</strong></td>
                            <td><input name="txtcant" class="form-control" /></td>
                        </tr>
                        <tr>
                            <td colspan="2" class="text-center">
                                <input type="submit" value="Agregar al Cesto" class="btn btn-custom" />
                                <input type="reset" class="btn btn-secondary" />
                            </td>
                        </tr>
                    </table>
                </form>
                <a href="javascript:history.back()" class="btn btn-link">Seleccionar Otro Producto</a>
            </div>
        </div>
    </div>
</div>