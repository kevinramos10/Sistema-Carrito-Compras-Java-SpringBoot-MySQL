<%@page import="MisRutinas.Productos" %>
<%@page import="MisRutinas.BD" %>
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

    .category-card {
        border: none;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        transition: transform 0.2s;
        margin: 15px;
        background-color: #fff;
        text-align: center;
    }

    .category-card img {
        border-radius: 10px 10px 0 0;

        object-fit: cover;
    }

    .category-title {
        font-size: 1.2em;
        margin: 10px 0;
    }

    .btn-custom {
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 20px;
        padding: 10px 20px;
        transition: background-color 0.3s;
        text-decoration: none;
    }

    .btn-custom:hover {
        background-color: #0056b3;
    }
</style>

<%
    // Recuperar el IdCategoria
    String IdCat = request.getParameter("id");
    BD ObjBD = new BD();
    ArrayList<Productos> Lista = new ArrayList<Productos>();
    Lista = ObjBD.ListarProductos(IdCat);
%>

<div class="header">
    <h1>Tienda Virtual de Compras</h1>
</div>

<div class="container">
    <div class="row justify-content-center">
        <%
            int columnas = 0;
            for (Productos ObjP : Lista) {
                String imagen = "<img src='imagenes/" + ObjP.getImagen() + "' class='img-fluid'>";
                String enlace = "<a href='verdetalle.jsp?id=" + ObjP.getIdProducto() + "' class='btn btn-custom'>Ver Detalle</a>";
                if (columnas % 2 == 0 && columnas > 0) { out.print("</div><div class='row justify-content-center'>"); } // Cambiado a 2 columnas
        %>
            <div class="col-md-4">
                <div class="category-card p-3">
                    <div class="category-title"><%=ObjP.getDescripcion()%></div>
                    <%=imagen%>
                    <br>
                    <%=enlace%>
                </div>
            </div>
        <% columnas++; } %>
    </div>
</div>

<div class="text-center mt-4">
    <a href="index.jsp" class="btn btn-custom">Seleccionar otra categoría</a>
</div>