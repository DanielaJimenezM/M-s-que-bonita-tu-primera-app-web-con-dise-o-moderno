package Modelo;


public class Producto {
    private String Nombre;
    private double Precio;
    private int Stock;
    private int id;
    private String tipoProducto;
    private int tipoProductoID;
    
    public Producto() {
    }
    
    public int getId() {
        return id;
    }
    public double getPrecio() {
        return Precio;
    }
  public String getNombre() {
        return Nombre;
    }
   
    public int getStock() {
        return Stock;
    }
    public String getTipoProducto() {
            return tipoProducto;
        }
    public int getTipoProductoID() {
        return tipoProductoID;
    }
    public void setStock(int Stock) {
        this.Stock = Stock;
    }    
    public void setNombre(String Nombre) {
        this.Nombre = Nombre;
    }
    public void setPrecio(double Precio) {
        this.Precio = Precio;
    }  
    public void setId(int id) {
        this.id = id;
    } 
    public void setTipoProducto(String tipoProducto) {
        this.tipoProducto = tipoProducto;
    }
    public void setTipoProductoID(int tipoProductoID) {
        this.tipoProductoID = tipoProductoID;
    }
    
    
}
