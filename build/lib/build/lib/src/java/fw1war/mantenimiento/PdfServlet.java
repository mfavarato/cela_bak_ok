/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.mantenimiento;

import datos.incidente.Room;
import datos.incidente.RoomFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import javax.persistence.EntityManager;

public class PdfServlet extends HttpServlet {
    Conexion conexion = new Conexion();
    //Facades
    RoomFacadeLocal roomFacadeLocal = conexion.lookupRoomFacadeLocal();
 
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {        
        int roomId = Integer.parseInt(request.getParameter("id"));
        try     {          
            response.reset();
            response.setContentType("application/PDF"); 
            Room room = roomFacadeLocal.find(roomId);
            byte[] bytes = room.getAdjunto1();            
            // writes the file to the client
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