package Modelos;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;

public class RegistrosDAO {
    private static Connection com;
    
    public RegistrosDAO(){
        try {
            Recurso.Conexion conexion = new Recurso.Conexion("localhost", "safe_check", "root", "zSTxdESiPi09@-@LyJ");
            com = conexion.getConexion();
        } catch (SQLException ex) {
            System.out.println("Error al conectar: " + ex.getMessage());
        }
    }

    public String RegistrarUsuario(RegistrosVO registrosVO){
        PreparedStatement pstRegistro = null;
        PreparedStatement pstLogin = null;
        ResultSet rsKeys = null;
        String mensaje = "";        
        
        try {
            com.setAutoCommit(false); // Desactivar autocommit para iniciar transacción

            // 1. Insertar en la tabla registros
            String sqlRegistro = "INSERT INTO registros(nombre_completo, cedula, correo, telefono, fecha_nacimiento, sexo, password) VALUES(?,?,?,?,?,?,?);";
            pstRegistro = com.prepareStatement(sqlRegistro, Statement.RETURN_GENERATED_KEYS);
            
            pstRegistro.setString(1, registrosVO.getNombre_completo());
            pstRegistro.setString(2, registrosVO.getCedula());
            pstRegistro.setString(3, registrosVO.getCorreo());
            pstRegistro.setString(4, registrosVO.getTelefono());
            pstRegistro.setString(5, registrosVO.getFecha_nacimiento());
            pstRegistro.setString(6, registrosVO.getSexo());
            pstRegistro.setString(7, registrosVO.getPassword());
            pstRegistro.executeUpdate();

            // Obtener id_usuario generado automáticamente
            rsKeys = pstRegistro.getGeneratedKeys();
            int idUsuarioGenerado = 0;
            if (rsKeys.next()) {
                idUsuarioGenerado = rsKeys.getInt(1);
            }

            // 2. Insertar en la tabla login
            String sqlLogin = "INSERT INTO login(id_usuario, email, password_hash) VALUES(?,?,?);";
            pstLogin = com.prepareStatement(sqlLogin);
            
            pstLogin.setInt(1, idUsuarioGenerado);
            pstLogin.setString(2, registrosVO.getCorreo());
            pstLogin.setString(3, registrosVO.getPassword());
            pstLogin.executeUpdate();

            // Guardar cambios en la base de datos
            com.commit();
            
            mensaje = "Usuario con CÉDULA " + registrosVO.getCedula() + " registrado satisfactoriamente";
            System.out.println("Usuario registrado en registros y login");

        } catch (SQLException ex) {
            if (com != null) {
                try { com.rollback(); } catch (SQLException e) { System.out.println("Error en rollback: " + e.getMessage()); }
            }
            System.getLogger(RegistrosDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            mensaje = "NO se pudo registrar el usuario";
        } finally {
            try {
                if (com != null) com.setAutoCommit(true);
                if (rsKeys != null) rsKeys.close();
                if (pstRegistro != null) pstRegistro.close();
                if (pstLogin != null) pstLogin.close();
            } catch (SQLException ex) {
                System.out.println("Error cerrando conexiones: " + ex.getMessage());
            }
        }
        return mensaje;
    }

    public RegistrosVO findbyprimarykey(String id){
        RegistrosVO registrosVO = null;
        String sql = "SELECT * FROM registros WHERE cedula = ?";
        try {
            PreparedStatement pst = com.prepareStatement(sql);
            pst.setString(1, id);
            ResultSet rs = pst.executeQuery();
            if(rs.next()){
                registrosVO = new RegistrosVO();
                registrosVO.setCedula(rs.getString("cedula"));
                registrosVO.setCorreo(rs.getString("correo"));
                registrosVO.setTelefono(rs.getString("telefono"));
            }
        } catch (SQLException ex) {
            System.getLogger(RegistrosDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        return registrosVO;
    }
}