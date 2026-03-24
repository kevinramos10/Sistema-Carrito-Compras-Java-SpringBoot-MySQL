package MisRutinas;
import java.sql.*;
import java.util.ArrayList;

public class BD {
    // Campos o atributos
    private String Driver = "com.mysql.cj.jdbc.Driver";
    private String URL = "jdbc:mysql://localhost:3306/tienda20231";
    private String Usuario = "root";
    private String Password = "";
    Connection Cn;  // Establecer la Conexion con MySQL
    Statement Cmd;  // Ejecutar un comando SQL en MySQL
    CallableStatement Stm; // Ejecutar Store Procedure
    ResultSet Rs;   // Almacenar el resultado de una consulta
    ArrayList<Categorias> Lista;
    ArrayList<Productos> ListaP;

    // Constructor de la Clase    
    public BD() {
        try {
            Class.forName(this.Driver);
            this.Cn = DriverManager.getConnection(this.URL,
                    this.Usuario, this.Password);
        } catch (Exception e) {
            System.out.println("*** ERROR:"+e.getMessage());
        }
    }
    
    // Métodos
    public ArrayList<Categorias> ListarCategorias()
    { 	String SQL = "SELECT * FROM Categorias";
    	this.Lista = new ArrayList<Categorias>();
        try {
            this.Cmd = this.Cn.createStatement();
            this.Rs = this.Cmd.executeQuery(SQL);
            while(this.Rs.next()){
                Categorias ObjC = new Categorias(
                        this.Rs.getString("IdCategoria"),
                        this.Rs.getString("Descripcion"),
                        this.Rs.getString("Imagen"),
                        this.Rs.getString("Estado").charAt(0)
                        );
                Lista.add(ObjC);
            }
            Rs.close();
        } catch (Exception e) {
            System.out.println("***ERROR:"+e.getMessage());
        }        
      return this.Lista;  
    }
    
    public ArrayList<Productos> ListarProductos(String IdCat)
    {   ListaP = new ArrayList<Productos>();
        String SQL = "SELECT * FROM Productos WHERE IdCategoria=?";
        try {
            Stm = Cn.prepareCall(SQL);
            Stm.setString(1, IdCat);
            Rs = Stm.executeQuery();
            while(Rs.next()){
                Productos ObjP = new Productos(
	                        Rs.getString("IdProducto"),
	                        Rs.getString("IdCategoria"),
	                        Rs.getString("Descripcion"),
	                        Rs.getDouble("PrecioUnidad"),
	                        Rs.getInt("Stock"),
	                        Rs.getString("Imagen"),
	                        Rs.getString("Estado").charAt(0)
                        );
                ListaP.add(ObjP);
            }
        } catch (Exception e) {
            System.out.println("***ERROR:"+e.getMessage());
        }
      return ListaP;  
    }
    
    // Método para devolver la informacion de un producto
    public Productos InfoProducto(String IdPro)
    { Productos ObjP = null;
      String SQL = "SELECT * FROM productos WHERE IdProducto=?";
        try {
           Stm = Cn.prepareCall(SQL);
           Stm.setString(1, IdPro);
           Rs = Stm.executeQuery();
            if(Rs.next()){
                ObjP = new Productos(
	                        Rs.getString("IdProducto"),
	                        Rs.getString("IdCategoria"),
	                        Rs.getString("Descripcion"),
	                        Rs.getDouble("PrecioUnidad"),
	                        Rs.getInt("Stock"),
	                        Rs.getString("Imagen"),
	                        Rs.getString("Estado").charAt(0)
                        );
            }
        } catch (Exception e) {
            System.out.println("***ERROR:"+e.getMessage());
        }
      return ObjP;  
    }
    
    // Validar IdUsuario y Password
    public boolean VerificaUsuario(String IdCliente,String Password)
    { boolean estado = false;
        String SQL = "SELECT * FROM Clientes WHERE IdCliente=? AND Password=?";
        try {
	            Stm = Cn.prepareCall(SQL);
	            Stm.setString(1, IdCliente);
	            Stm.setString(2, Password);
	            Rs = Stm.executeQuery();
	            if(Rs.next()){
	                estado = true;
	            }
        } catch (Exception e) {
            	System.out.println("***ERROR:"+e.getMessage());
        }
      return estado;
    }
    
    // Devolver Informacion de Cliente
    public Clientes InfoCliente(String IdCliente)
    { Clientes ObjP = null;      
        try {
            // Establece el nombre del SP a invocar
            this.Stm = this.Cn.prepareCall("CALL InfoCliente(?)");
            // Asigna el valor del unico parametro del SP
            this.Stm.setString(1, IdCliente);
            // Ejecuta el SP y almacena los resultados
            this.Rs = this.Stm.executeQuery();
            // Si recupero filas guardalo en un objeto de tipo Clientes
            if(this.Rs.next()){
                ObjP = new Clientes(
                            this.Rs.getString("IdCliente"),
                            this.Rs.getString("Apellidos"),
                            this.Rs.getString("Nombres"),
                            this.Rs.getString("Direccion"),
                            this.Rs.getString("FechaNacimiento"),
                            this.Rs.getString("Sexo").charAt(0),
                            this.Rs.getString("Correo"),
                            this.Rs.getString("Password"),
                            this.Rs.getString("Estado").charAt(0)
                        );
            }
        } catch (Exception e) {
            System.out.println("***ERROR:"+e.getMessage());
        }
      return ObjP;  
    }
    
    // Método para insertar filas en la tabla ventas
    public void InsertarVenta(Ventas ObjV)
    {
        try {
            this.Stm = this.Cn.prepareCall("CALL InsertaVenta(?,?,?,?,?)");
            this.Stm.setString(1, ObjV.getIdVenta());
            this.Stm.setString(2, ObjV.getIdCliente());
            this.Stm.setString(3, ObjV.getFechaVenta());
            this.Stm.setDouble(4, ObjV.getMontoTotal());
            this.Stm.setString(5, ObjV.getEstado()+"");
            this.Stm.executeUpdate(); // INSERT, DELETE o UPDATE
        } catch (Exception e) {
            System.out.println("***ERROR:"+e.getMessage());        
        }
    }
    
    // Método para insertar filas en la tabla detalle
    public void InsertarDetalle(Detalle ObjD)
    {
        try {
            this.Stm = this.Cn.prepareCall("CALL InsertaDetalle(?,?,?,?,?)");
            this.Stm.setString(1, ObjD.getIdVenta());
            this.Stm.setString(2, ObjD.getIdProducto());
            this.Stm.setInt(3, ObjD.getCantidad());
            this.Stm.setDouble(4, ObjD.getPrecioUnidad());
            this.Stm.setString(5, ObjD.getEstado()+"");
            this.Stm.executeUpdate();
        } catch (Exception e) {
            System.out.println("***ERROR:"+e.getMessage());  
        }
    }
    
    // Método para devolver el numero de filas de un tabla
    public int NumeroFilas(String NombreTabla)
    { int filas = 0;
      String SQL = "SELECT Count(*) FROM "+NombreTabla;
        try {
	            Cmd = Cn.createStatement();
	            Rs = Cmd.executeQuery(SQL);
	            if(Rs.next()){
	                filas = Rs.getInt(1);
	            }
        } catch (Exception e) {
           System.out.println("***ERROR:"+e.getMessage());   
        }
      return filas;  
    }
    

    
 // Método para reducir el stock del producto
    public void reducirStock(String idProducto, int cantidad) {
        try {
            // Prepara la llamada al procedimiento almacenado
            this.Stm = this.Cn.prepareCall("CALL reducirStock(?, ?)");
            this.Stm.setString(1, idProducto); // Establece el ID del producto
            this.Stm.setInt(2, cantidad);     // Establece la cantidad a reducir

            // Ejecuta la actualización
            this.Stm.executeUpdate();
            System.out.println("Stock actualizado correctamente para el producto: " + idProducto);
        } catch (Exception e) {
            System.out.println("***ERROR al reducir el stock: " + e.getMessage());
        } finally {
            // Cierra el Statement si es necesario
            try {
                if (this.Stm != null) {
                    this.Stm.close();
                }
            } catch (SQLException e) {
                System.out.println("***ERROR al cerrar el Statement: " + e.getMessage());
            }
        }
    }
    
    // Metodo insertar un cliente en BD
    public void InsertarCliente(Clientes nuevoCliente) {
        try {
            this.Stm = this.Cn.prepareCall("CALL InsertarCliente(?, ?, ?, ?, ?, ?, ?, ?)");
            this.Stm.setString(1, nuevoCliente.getIdCliente());
            this.Stm.setString(2, nuevoCliente.getApellidos());
            this.Stm.setString(3, nuevoCliente.getNombres());
            this.Stm.setString(4, nuevoCliente.getDireccion());
            this.Stm.setString(5, nuevoCliente.getFechaNacimiento());
            this.Stm.setString(6, nuevoCliente.getSexo() + "");
            this.Stm.setString(7, nuevoCliente.getCorreo());
            this.Stm.setString(8, nuevoCliente.getPassword());
            this.Stm.executeUpdate();
        } catch (Exception e) {
            System.out.println("***ERROR: " + e.getMessage());
        }
    }




    
    
}
