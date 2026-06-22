
package DAO;

import Modelo.Producto;
import Database.Conexion;
import Servlet.ProductoServlet;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;


public class ProductoDAO {


    public List<Producto> getProducto() {
        try {
            
        List<Producto> ProductosLista = new ArrayList<Producto>();
        Conexion db = new Conexion();
        
            PreparedStatement pstmt = db.getConnection().prepareStatement("SELECT p.ProductoID, p.Nombre, p.Precio, p.Stock, t.NombreTipo " + "FROM Productos p " + "LEFT JOIN TiposProducto t ON p.TipoProductoID = t.TipoProductoID");
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()){
                
                Producto producto = new Producto();
                producto.setId(rs.getInt("ProductoID"));
                producto.setNombre(rs.getString("Nombre"));
                producto.setPrecio(rs.getDouble("Precio"));
                producto.setStock(rs.getInt("Stock"));
                ProductosLista.add(producto);
                producto.setTipoProducto(rs.getString("NombreTipo"));
            }
           return ProductosLista;
           
        } catch (SQLException ex) {

            System.getLogger(ProductoServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
        
    }
    
    public boolean GuardarProducto(Producto producto){
        try {
            Conexion db = new Conexion();

            PreparedStatement pstmt
            = db.getConnection().prepareStatement("INSERT INTO Productos (Nombre, Precio, Stock, TipoProductoID) VALUES (?, ?, ?, ?)");
            pstmt.setString(1, producto.getNombre());
            pstmt.setDouble(2, producto.getPrecio());
            pstmt.setInt(3, producto.getStock());
            pstmt.setInt(4, producto.getTipoProductoID());
            
            pstmt.execute();
            return true; 
            
        } catch (SQLException ex) {
            System.getLogger(ProductoServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        return false;

    }
}
