/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.seguridad.OpcionFacadeLocal;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;

public class IconServlet extends HttpServlet {
    Conexion conexion = new Conexion();
    //Facades
    OpcionFacadeLocal opcionFacadeLocal = conexion.lookupOpcionFacadeLocal();
 
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int opcionId = Integer.parseInt(request.getParameter("id"));

        try     {  
            response.reset();
            response.setContentType("image/jpeg");
            //int id = Integer.parseInt(request.getParameter("usuarioId"));
            byte[] bytes = opcionFacadeLocal.getImageByOpcionId(opcionId);
            if (bytes != null) {
                // writes the file to the client
                ServletOutputStream o = response.getOutputStream();
                int size = bytes.length;
                o.write(bytes, 0, size);
                o.flush();
                o.close();                
            }
        }  catch (Exception e) {
              e.printStackTrace();
          throw e;
        }     
    } 
}