package Controladores;

import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ValidarAcceso extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Modelos.UsuaioDAO usuarioDAO = new Modelos.UsuaioDAO();
        boolean resultado = false;
        RequestDispatcher rd = null;

        String usuario = request.getParameter("txtUsuario");
        String password = request.getParameter("txtPassword");

        resultado = usuarioDAO.validarUsuario(usuario, password);

        if (resultado) {
            rd = request.getRequestDispatcher("index.jsp");
        } else {
            rd = request.getRequestDispatcher("login.jsp");
            request.setAttribute("mensaje", "Usuario o Contraseña incorrectos");
        }
        
        rd.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}