<%@page session="true" %>
<%@page import="MisRutinas.Categorias" %>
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

    .info-table {
        background-color: Blue;
        margin-bottom: 20px;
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
        width: 150px; /* Tamaño de imagen */
        height: 150px; /* Tamaño de imagen */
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
    BD ObjBD = new BD();
    ArrayList<Categorias> Lista = new ArrayList<Categorias>();
    Lista = ObjBD.ListarCategorias();
    HttpSession MiSesion = request.getSession();
    int numero = MiSesion.getAttribute("numarticulos") == null ? 0 :
                (Integer) (MiSesion.getAttribute("numarticulos"));
    double total = MiSesion.getAttribute("total") == null ? 0 :
                (Double) MiSesion.getAttribute("total");
%>

<div class="header">
    <h1>Tienda Virtual de Zapatillas</h1>
    <div class="info-table p-3">
        <b>Usted ha comprado hasta el momento <%=numero%> artículos<br>
        Su total a pagar es S/. <%=total%> SOLES</b>
    </div>
</div>

<div class="container">
    <div class="row justify-content-center">
    <%
        int columnas = 0;
        for (Categorias ObjC : Lista) {
            String imagen = "<img src='imagenes/" + ObjC.getImagen() + "' class='img-fluid'>";
            String enlace = "<a href='verproductos.jsp?id=" + ObjC.getIdCategoria() + "' class='btn btn-custom'>Ver Productos</a>";
            if (columnas % 2 == 0 && columnas > 0) { out.print("</div><div class='row justify-content-center'>"); } // Cambiado a 2 columnas
    %>
        <div class="col-md-4">
            <div class="category-card p-3">
                <div class="category-title"><%=ObjC.getDescripcion()%></div>
                <%=imagen%>
                <br>
                <%=enlace%>
            </div>
        </div>
    <% columnas++; } %>
    </div>
</div>