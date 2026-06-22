<%-- 
    Document   : Tienda
    Created on : 10 jun 2026, 8:32:09 p. m.
    Author     : ddani
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
         <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tienda</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    </head>
    <body>

    <jsp:include page="navbar.jsp" />

    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-6 col-lg-5">

                <div class="card shadow">

                    <div class="card-header bg-dark text-white text-center">
                        <h4 class="mb-0">Agregar producto</h4>
                    </div>

                    <div class="card-body">

                        <form action="ProductoServlet" method="POST">

                            <div class="mb-3">
                                <label class="form-label fw-bold">Nombre:</label>
                                <input type="text" name="Nombre" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Precio:</label>
                                <input type="number" step="0.01" name="Precio" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Stock:</label>
                                <input type="number" name="Stock" class="form-control" required>
                            </div>
                            <label class="form-label fw-bold">Tipo de producto:</label>
                                <select name="TipoProductoID" class="form-control" required>
                                    <option value="1">Lácteos</option>
                                    <option value="2">Bebidas</option>
                                    <option value="3">Enlatados</option>
                                    <option value="4">Granos</option>
                                    <option value="5">Galletas y Snacks</option>
                                </select>
                            <button type="submit" class="btn btn-dark w-100 mt-3" >Guardar</button>
                        </form>
                   </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>