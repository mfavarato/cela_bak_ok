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

public class TicketServlet extends HttpServlet {
    Conexion conexion = new Conexion();
    //Facades
    private TicketFacadeLocal ticketFacadeLocal  = conexion.lookupTicketFacadeLocal();    
 
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int ticketId = Integer.parseInt(request.getParameter("id"));
    int img = Integer.parseInt(request.getParameter("img"));
    byte[] bytes = null ;
        try     {  
            response.reset();
            response.setContentType("image/jpeg");
            if (img == 0) {
                bytes = ticketFacadeLocal.getImageAntes(ticketId);                
            } else if (img == 1) {
                bytes = ticketFacadeLocal.getImageAntes1(ticketId);                
            } else if (img == 2) {
                bytes = ticketFacadeLocal.getImageAntes2(ticketId);                
            } else if (img == 3) {
                bytes = ticketFacadeLocal.getImageAntes3(ticketId);                
            } else if (img == 4) {
                bytes = ticketFacadeLocal.getImageDespues(ticketId);                
            } else if (img == 5) {
                bytes = ticketFacadeLocal.getImageDespues1(ticketId);                
            } else if (img == 6) {
                bytes = ticketFacadeLocal.getImageDespues2(ticketId);                
            } else if (img == 7) {
                bytes = ticketFacadeLocal.getImageDespues3(ticketId);                
            }
            //byte[] bytes = ticketFacadeLocal.getImageByTicketId(ticketId);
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