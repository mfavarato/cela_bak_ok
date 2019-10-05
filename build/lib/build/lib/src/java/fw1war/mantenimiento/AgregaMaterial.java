/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.existencias.T_MAEPRO;
import datos.incidente.Ticket;
import datos.incidente.TicketMaterial;
import datos.incidente.TicketMaterialFacadeLocal;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;

public class AgregaMaterial extends HttpServlet {
    Conexion conexion = new Conexion();
    //Facades
    private TicketMaterialFacadeLocal ticketMaterialFacadeLocal  = conexion.lookupTicketMaterialFacadeLocal();    
    private TicketMaterial ticketMaterial;
 
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String codpro  = request.getParameter("cmb_producto");
        try     {  
            ticketMaterial = new datos.incidente.TicketMaterial();
            ticketMaterial.setCodpro(new T_MAEPRO(codpro));
            ticketMaterial.setTicketid(new Ticket(16));
            ticketMaterialFacadeLocal.create(new datos.incidente.TicketMaterial());
        }  catch (Exception e) {
              e.printStackTrace();
          throw e;
        }     
    } 
}