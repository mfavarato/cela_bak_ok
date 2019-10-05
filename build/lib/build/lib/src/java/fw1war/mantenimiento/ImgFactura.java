package fw1war.mantenimiento;

import datos.existencias.T_PEDFAC;
import datos.existencias.T_PEDFACFacadeLocal;
import datos.incidente.Room;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import javax.persistence.EntityManager;

public class ImgFactura extends HttpServlet {
    Conexion conexion = new Conexion();
    //Facades
    T_PEDFACFacadeLocal pedfacFacadeLocal = conexion.lookupT_PEDFACFacadeLocal();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {        
        int pedfacId = Integer.parseInt(request.getParameter("id"));
        try     {          
            response.reset();
            response.setContentType("application/PDF"); 
            T_PEDFAC pedfac = pedfacFacadeLocal.find(pedfacId);
            byte[] bytes = pedfac.getImagen();            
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