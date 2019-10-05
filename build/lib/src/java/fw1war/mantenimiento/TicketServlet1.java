/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.incidente.TicketFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import javax.persistence.EntityManager;

public class TicketServlet1 extends HttpServlet {
    Conexion conexion = new Conexion();
    //Facades
    private TicketFacadeLocal ticketFacadeLocal  = conexion.lookupTicketFacadeLocal();    

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int ticketId = Integer.parseInt(request.getParameter("id"));
        try     {  
            response.reset();
            response.setContentType("image/jpeg");
            //int id = Integer.parseInt(request.getParameter("usuarioId"));
            byte[] bytes = ticketFacadeLocal.getImageDespues(ticketId);
            ServletOutputStream o = response.getOutputStream();
            int size = bytes.length;
            o.write(bytes, 0, size);
            o.flush();
            o.close();
        }  catch (Exception e) {
              e.printStackTrace();
          throw e;
        }     
    } 
}