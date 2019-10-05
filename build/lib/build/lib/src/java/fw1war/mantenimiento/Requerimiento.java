/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import com.sun.org.apache.xerces.internal.impl.dv.util.Base64;
import datos.existencias.T_MAEPRO;
import datos.existencias.T_MAEPROFacadeLocal;
import datos.existencias.T_PEDCAB;
import datos.existencias.T_PEDCABFacadeLocal;
import datos.existencias.T_PEDDET;
import datos.existencias.T_PEDDETFacadeLocal;
import datos.incidente.TicketActividad;
import datos.incidente.TicketActividadFacadeLocal;
import datos.incidente.TicketFacadeLocal;
import datos.incidente.TipservMaterial;
import datos.incidente.TipservMaterialFacadeLocal;
import fw1war.utiles.Conexion;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.IOUtils;
import static ticket.action.TicketAction.resize;

/**
 *
 * @author user
 */
public class Requerimiento extends HttpServlet {
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_MAEPROFacadeLocal t_maeproFacadeLocal = conexion.lookupT_MAEPROFacadeLocal();
    T_PEDCABFacadeLocal t_pedcabFacadeLocal = conexion.lookupT_PEDCABFacadeLocal();
    T_PEDDETFacadeLocal t_peddetFacadeLocal = conexion.lookupT_PEDDETFacadeLocal();
    TicketActividadFacadeLocal ticketactividadFacadeLocal= conexion.lookupTicketActividadFacadeLocal();
    TicketFacadeLocal ticketFacadeLocal= conexion.lookupTicketFacadeLocal();
    TipservMaterialFacadeLocal tipservmaterialFacadeLocal = conexion.lookupTipservMaterialFacadeLocal();
    //Entity
    private datos.existencias.T_PEDCAB t_pedcab ;   
    private datos.existencias.T_PEDDET t_peddet ;
    private datos.incidente.Ticket ticket ;
    private String modo = null;
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");
    private List<TipservMaterial> materiales;
    private List<T_PEDCAB> t_pedcabs;
    private List<T_PEDDET> t_peddets;
    private T_MAEPRO t_maepro;
    private Integer numped; 
    /////
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, java.io.IOException {
    processRequest(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, java.io.IOException {
    processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            FileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);
            List<FileItem> items = upload.parseRequest(request);                
            Map<String, Float> map = new HashMap<>();
            for (FileItem item : items) {
                String clave  = item.getString();
                Integer pos   = clave.indexOf("-");
                String centro = clave.substring(0,pos);
                String room   = clave.substring(pos+1);
                List<TicketActividad> actividades=ticketactividadFacadeLocal.findByCentroRoom(Integer.parseInt(centro),Integer.parseInt(room));
                for (TicketActividad actividad : actividades) { // actividades x centro y room
                    materiales=tipservmaterialFacadeLocal.findByTipoId(actividad.getTipServId().getTipServId());
                    if (materiales.size()>0) {
                        t_pedcab = new datos.existencias.T_PEDCAB();
                        modo = "Nuevo";
                        t_pedcab.setFecemi(new Date());
                        t_pedcabFacadeLocal.create(t_pedcab);
                        numped = t_pedcab.getNumped();
                        for (TipservMaterial material : materiales) { // materiales x actividad
                            String codigo = material.getTipservMaterialPK().getCodprod();
                            Float cantidad = actividad.getCanped();
                            map.compute(codigo, (key, value) -> value == null ? 1 : value + cantidad);
                            actividad.setPedido(t_pedcab.getNumped()); // atendido
                            ticketactividadFacadeLocal.edit(actividad);                    
                        } // end for
                    } // END IF 
                } // end for
            } // end for
                    Iterator entries = map.entrySet().iterator();
                    while (entries.hasNext()) {
                        t_peddet = new datos.existencias.T_PEDDET();
                        Map.Entry entry = (Map.Entry) entries.next();
                        String codigo = (String)entry.getKey();
                        Float cantidad = (Float)entry.getValue();
                        t_maepro = t_maeproFacadeLocal.find(codigo);
                        Float precio = t_maepro.getCosuni();
                        t_peddet.setCanate(cantidad);
                        t_peddet.setCanped(cantidad);
                        t_peddet.setCodmat(codigo);
                        t_peddet.setNumped(new T_PEDCAB(numped));
                        t_peddet.setPrecio(precio);
                        t_peddetFacadeLocal.create(t_peddet);
                    }                
                    response.sendRedirect("editaPedido.jsp?numped="+numped);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el registro" );
        }        
    }
}
