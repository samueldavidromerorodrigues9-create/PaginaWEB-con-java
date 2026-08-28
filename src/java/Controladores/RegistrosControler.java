/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controladores;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelos.*;
import jakarta.servlet.RequestDispatcher;
import Modelos.RegistrosDAO;
import Modelos.RegistrosVO;
/**
 *
 * @author kenny
 */
public class RegistrosControler extends HttpServlet {
  Modelos.RegistrosDAO registrosDAO;
  Modelos.RegistrosVO registrosVO;
    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");
    String mensaje = "";
    // Asignamos una vista por defecto para evitar pantallas en blanco
    RequestDispatcher rd = request.getRequestDispatcher("registro.jsp");

    String accion = request.getParameter("accion");

    // "registrar".equals(accion) evita NullPointerException si accion es null
    if ("registrar".equals(accion)) {
        String nombre = request.getParameter("txtNombre");
        String cedula = request.getParameter("txtCedula");
        String correo = request.getParameter("txtEmail");
        String telefono = request.getParameter("txtTelefono");
        String naciemiento = request.getParameter("txtFechaNacimiento");
        String sexo = request.getParameter("txtSexo");
        String password = request.getParameter("txtPassword");

        RegistrosDAO registrosDAO = new RegistrosDAO();
        RegistrosVO registrosVO = registrosDAO.findbyprimarykey(cedula);

        if (registrosVO == null) {
            registrosVO = new Modelos.RegistrosVO(cedula, nombre, correo, telefono, naciemiento, sexo, password, naciemiento);
            registrosDAO.RegistrarUsuario(registrosVO);
            mensaje = "¡Usuario registrado exitosamente!";
        } else {
            mensaje = "Usuario existente " + registrosVO.getCedula();
        }

        request.setAttribute("mensaje", mensaje);
    }

    // ESTA LÍNEA DEBE IR AL FINAL DEL MÉTODO (FUERA DE CUALQUIER IF)
    rd.forward(request, response);
}
    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
       return "Short description";
    }
}
// </editor-fold>


