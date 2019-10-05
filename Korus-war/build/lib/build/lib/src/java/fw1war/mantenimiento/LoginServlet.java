/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.general.T_TABDET;
import datos.general.T_TABDETFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import java.io.IOException;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Carla
 */
public class LoginServlet extends HttpServlet {
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    private datos.seguridad.Usuario usuario;
    private Integer usuarioID;
    private String user;
    private String hostname;
    private List<T_TABDET> host;

    public void  doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {        
        HttpSession session = request.getSession();
        host= tabdetFacadeLocal.findFilas("HOST");                
        usuario = usuarioFacadeLocal.findByUsuarioClave(request.getParameter("txt_usuario"), request.getParameter("txt_clave"));
        usuarioID =   usuario.getUsuarioId();
        user       =  usuario.getUsuario();
        hostname = host.get(0).getValor();
        if (usuario != null ) {
            session.setAttribute("user",user);
            session.setAttribute("usuarioID",usuarioID);
            session.setAttribute("hostname",hostname);
            response.sendRedirect("home.jsp");
        } else {
            request.setAttribute("mensaje", "Usuario y/o Clave inválidos.");
            response.sendRedirect("login.jsp");
        }
    }
 }
