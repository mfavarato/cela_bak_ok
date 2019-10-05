/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.seguridad.UsuarioFacadeLocal;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;

public class ImageServlet extends HttpServlet {
    Conexion conexion = new Conexion();
    //Facades
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
 
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int usuarioId = Integer.parseInt(request.getParameter("id"));
            System.out.println("Usuario ID "+ usuarioId);

        try     {  
            response.reset();
            response.setContentType("image/jpeg");
            //int id = Integer.parseInt(request.getParameter("usuarioId"));
            byte[] bytes = usuarioFacadeLocal.getImageByUsuarioId(usuarioId);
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