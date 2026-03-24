<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

<div class="container mt-5">
    <h1 class="text-center">Iniciar Sesión</h1>
    <form action="verificar.jsp" method="post" class="p-4 border rounded shadow">
        <div class="mb-3">
            <label for="txtid" class="form-label">IdUsuario</label>
            <input type="text" name="txtid" class="form-control" id="txtid" required>
        </div>
        <div class="mb-3">
            <label for="txtpass" class="form-label">Password</label>
            <input type="password" name="txtpass" class="form-control" id="txtpass" required>
        </div>
        <div class="d-flex justify-content-between">
            <button type="submit" class="btn btn-primary">Iniciar Sesión</button>
            <button type="reset" class="btn btn-secondary">Resetear</button>
        </div>
        <div class="text-center mt-3">
            <a href="register.jsp" class="text-decoration-none">Usuario Nuevo (Registrarse)</a>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>