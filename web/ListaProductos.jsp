<%-- 
    Document   : ListaProductos
    Created on : 14 jun 2026, 9:05:30 p. m.
    Author     : ddani
--%>

<%@page import="Modelo.Producto"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    List<Producto> ProductosLista =(List<Producto>)request.getAttribute("listaproductos");
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Lista de Productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</head>

    <body>
        <jsp:include page="navbar.jsp" />
        <div class="container mt-5">
           <div class="row justify-content-center">
   
            <h3 class="text-center" >Lista de Productos</h3>

            <table class="table table-bordered mt-3" style="max-width: 500px;">
                <thead>
                    <tr class="table-secondary">
                        <th>ProductoID</th>
                        <th>Nombre</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Tipo</th>
                    </tr>
                </thead>

                <tbody>
                    <% for(Producto producto : ProductosLista){ %>

                    <tr>
                        <td><%= producto.getId()%></td>
                        <td><%= producto.getNombre()%></td>
                        <td>₡<%= producto.getPrecio()%></td>
                        <td><%= producto.getStock()%></td>
                        <td><%= producto.getTipoProducto()%></td>
                    </tr>

                    <% } %>
                </tbody>
            </table>
           </div>       
         </div>   
              
          <a href="main.jsp" class="btn btn-dark" style="margin-left: 710px; ">Inicio</a>

    </body>
</html>