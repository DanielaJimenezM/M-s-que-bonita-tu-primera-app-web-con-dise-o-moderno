package Servlet;

import DAO.ProductoDAO;
import Modelo.Producto;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet(name = "ProductoServlet", urlPatterns = {"/ProductoServlet"})
public class ProductoServlet extends HttpServlet {

    
    @Override    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException{
        
       
            ProductoDAO dao = new ProductoDAO();
            List<Producto> ProductosLista = dao.getProducto();
            request.setAttribute("listaproductos", ProductosLista);
            request.getRequestDispatcher("ListaProductos.jsp").forward(request, response);
                
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {
      
        Producto producto = new Producto();        
        producto.setNombre(request.getParameter("Nombre"));
        producto.setPrecio(Double.parseDouble(request.getParameter("Precio")));
        producto.setStock(Integer.parseInt(request.getParameter("Stock")));
        producto.setTipoProductoID(Integer.parseInt(request.getParameter("TipoProductoID")));
        
        ProductoDAO dao = new ProductoDAO();
        
        
        boolean resultado = dao.GuardarProducto(producto);

        if(resultado)
        {
            response.sendRedirect("Confirmacion.jsp");
        }
                
    }

}
