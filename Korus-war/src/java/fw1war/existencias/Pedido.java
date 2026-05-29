/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.existencias;

import com.sun.org.apache.xerces.internal.impl.dv.util.Base64;
import datos.existencias.T_MAEPRO;
import datos.existencias.T_MAEPROFacadeLocal;
import datos.existencias.T_PEDCAB;
import datos.existencias.T_PEDCABFacadeLocal;
import datos.existencias.T_PEDDET;
import datos.existencias.T_PEDDETFacadeLocal;
import datos.existencias.T_PEDFAC;
import datos.existencias.T_PEDFACFacadeLocal;
import datos.incidente.Imagenes;
import datos.incidente.ImagenesFacadeLocal;
import datos.incidente.TicketActividad;
import datos.incidente.TicketActividadFacadeLocal;
import datos.incidente.TicketFacadeLocal;
import datos.incidente.TipservMaterial;
import datos.incidente.TipservMaterialFacadeLocal;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.io.InputStream;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;
import org.apache.commons.io.IOUtils;

/**
 *
 * @author user
 */
public class Pedido {
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_MAEPROFacadeLocal t_maeproFacadeLocal = conexion.lookupT_MAEPROFacadeLocal();
    T_PEDCABFacadeLocal t_pedcabFacadeLocal = conexion.lookupT_PEDCABFacadeLocal();
    T_PEDDETFacadeLocal t_peddetFacadeLocal = conexion.lookupT_PEDDETFacadeLocal();
    T_PEDFACFacadeLocal t_pedfacFacadeLocal = conexion.lookupT_PEDFACFacadeLocal();
    TicketActividadFacadeLocal ticketactividadFacadeLocal= conexion.lookupTicketActividadFacadeLocal();
    TicketFacadeLocal ticketFacadeLocal= conexion.lookupTicketFacadeLocal();
    TipservMaterialFacadeLocal tipservmaterialFacadeLocal = conexion.lookupTipservMaterialFacadeLocal();
    ImagenesFacadeLocal imagenesFacadeLocal  = conexion.lookupImagenesFacadeLocal();    
    //Entity
    private datos.existencias.T_PEDCAB t_pedcab ;   
    private datos.existencias.T_PEDDET t_peddet ;
    private datos.incidente.Ticket ticket ;
    //otros
    private String modo = null;
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    private List<TipservMaterial> materiales;
    private List<T_PEDCAB> t_pedcabs;
    private List<T_PEDDET> t_peddets;
    private List<T_PEDFAC> t_pedfacs;
    private T_MAEPRO t_maepro;
    private Integer numped, tipservId; 
    private int tipo;
    private Number total_ped; 
    private String cod;
    private List<Imagenes> fotos;
    private T_PEDFAC t_pedfac;
    public Pedido() {
    }  
    public void cargaCab(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            numped = Integer.parseInt(request.getParameter("numped"));
            t_pedcab = t_pedcabFacadeLocal.find(numped);
            cod = request.getParameter("cod");
            modo = "Editar";
        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible modificar el registro" );
        }
    }
    public void cargaDet(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String id = request.getParameter("idmat");
            numped = Integer.parseInt(request.getParameter("numped"));            
        if (id == null) {
            t_peddet = new T_PEDDET();
            modo = "Nuevo";
        } else {                
            t_peddet = t_peddetFacadeLocal.find(Integer.parseInt(id));
            modo = "Editar";
        }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible modificar el detalle" );
        }
    }
    public void cargaFac(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String id = request.getParameter("idfac");
            numped = Integer.parseInt(request.getParameter("numped"));            
        if (id == null) {
            t_pedfac = new T_PEDFAC();
            modo = "Nuevo";
        } else {                
            t_pedfac = t_pedfacFacadeLocal.find(Integer.parseInt(id));
            modo = "Editar";
        }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible modificar el detalle" );
        }
    }
    public void procesaCab(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            Float movilidad = (request.getParameter("txt_movilidad")==null?0f:Float.parseFloat(request.getParameter("txt_movilidad")));
            t_pedcab.setObsped(request.getParameter("txt_observaciones"));
            t_pedcab.setMovilidad(movilidad);
            t_pedcab.setEstado(Integer.parseInt(request.getParameter("cmb_estado")) );
            t_pedcabFacadeLocal.edit(t_pedcab);
            response.sendRedirect("editaPedido.jsp?numped="+numped);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    public void procesaDet(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            String codmat=request.getParameter("cmb_producto");
            String otros=request.getParameter("otros");
            Float detcost =  Float.parseFloat( request.getParameter("det_precio"));
;           t_maepro = t_maeproFacadeLocal.find(codmat);
            t_peddet.setNumped(new T_PEDCAB(numped));
            t_peddet.setCodmat(codmat);
            t_peddet.setCanate(Float.parseFloat( request.getParameter("det_canate")));
            t_peddet.setPrecio(detcost);                
            if (!codmat.equals("0")) {
                if (detcost > t_maepro.getPrecio()) {
                    t_maepro.setPrecio(detcost);
                    t_maeproFacadeLocal.edit(t_maepro);
                }
                t_peddet.setCodmat(codmat);
            }else {
                t_peddet.setOtros(otros);                
            }
            if (modo=="Nuevo") {
                t_peddetFacadeLocal.create(t_peddet);
            } else {
                t_peddetFacadeLocal.edit(t_peddet);
            }
            response.sendRedirect("editaPedido.jsp?numped="+numped);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR detalle " );
        }
    }
    public void procesaFac(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            final Map<String, String> parameters  = new HashMap<String, String>();
            final Map<String, FileItem> fileitems = new HashMap<String, FileItem>();
            long sizeInBytes = 0;
            boolean isMultipart = ServletFileUpload.isMultipartContent(request);
            if (isMultipart) {
            // Create a factory for disk-based file items
            FileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);
            // Set overall request size constraint
            upload.setSizeMax(10000000);
            List<FileItem> items = upload.parseRequest(request);
            for (FileItem item : items)  {
                String name = item.getFieldName();
                if (item.isFormField()) { // Form Fields 
                    parameters.put(item.getFieldName(), item.getString());
                } else { // File Fields 
                    sizeInBytes = item.getSize();
                    if (sizeInBytes > 0) {
                        parameters.put(item.getFieldName(), item.getName());
                        fileitems.put(item.getFieldName(), item);
                        String filename = FilenameUtils.getName(item.getName());
                        InputStream isr = item.getInputStream();                            
                        byte[] facImagen = IOUtils.toByteArray(isr);
                        String base64Image = Base64.encode(facImagen);
                        t_pedfac.setImagen(facImagen);     
                        t_pedfac.setBase64(base64Image);
                    }
                }
            }

            t_pedfac.setFecha(sdf.parse(parameters.get("fac_fecha")));
            t_pedfac.setImporte(Float.parseFloat(parameters.get("fac_importe")));
            t_pedfac.setNumfac(parameters.get("fac_numero"));
            t_pedfac.setNumped(new T_PEDCAB(numped));
            t_pedfac.setRazsoc(parameters.get("fac_proveedor"));
            t_pedfac.setRuc(parameters.get("fac_ruc"));
            if (t_pedfac.getId()== null || t_pedfac.getId().equals("")) {
                t_pedfacFacadeLocal.create(t_pedfac);
            } else {
                t_pedfacFacadeLocal.edit(t_pedfac);
            }
            response.sendRedirect("editaPedido.jsp?numped="+numped);

            response.sendRedirect(siguientePagina);
            }
     
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR1: " + Utiles.getExceptionMessage(ex));
        }
        
    }
    public void generaPedido(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            t_pedcab = new datos.existencias.T_PEDCAB();
            modo = "Nuevo";
            t_pedcab.setFecemi(new Date());
            t_pedcab.setEstado(100);
            t_pedcab.setMovilidad(0f);
            t_pedcabFacadeLocal.create(t_pedcab);
            ///
            List<TicketActividad> ticketactividads= ticketactividadFacadeLocal.paraComprar();
            Iterator itr = ticketactividads.iterator();
            Map<String, Float> map = new HashMap<>();
            while(itr.hasNext()){ 
                Object[] obj = (Object[]) itr.next();
                Integer centroId = Integer.parseInt(String.valueOf(obj[2])); 
                Integer roomId = Integer.parseInt(String.valueOf(obj[3])); 
                String clave = centroId+"-"+roomId;
                //same way for all obj[2], obj[3], obj[4]
                if(request.getParameter(clave) != null) {
                    List<TicketActividad> actividades=ticketactividadFacadeLocal.findByCentroRoom(centroId,roomId);
                    for (TicketActividad actividad : actividades) { // actividades x centro y room
                        materiales=tipservmaterialFacadeLocal.findByTipoId(actividad.getTipServId().getTipServId());
                        for (TipservMaterial material : materiales) { // materiales x actividad
                            tipservId = material.getTipservMaterialPK().getTipservId();
                            String codigo    = material.getTipservMaterialPK().getCodprod();
                            Float cantidad = actividad.getCanped();
                            map.compute(codigo, (key, value) -> value == null ? cantidad : value + cantidad);
                            actividad.setPedido(t_pedcab.getNumped()); // atendido
                            ticketactividadFacadeLocal.edit(actividad);                    
                        }
                    }
                }
            }
            numped = t_pedcab.getNumped();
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
            request.setAttribute("mensaje", "El ACTIVIDAD no tiene MATERIALES. "+ tipservId);
        }        
    }
    public void procesaBorraMat(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            Integer id = Integer.parseInt(request.getParameter("idmat"));
            t_peddet = t_peddetFacadeLocal.find(id);
            numped= t_peddet.getNumped().getNumped();
            t_peddetFacadeLocal.remove(t_peddet);
            response.sendRedirect("editaPedido.jsp?numped="+numped);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR:  Borrar");
        }
    }
    public void procesaBorraFac(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            Integer id = Integer.parseInt(request.getParameter("idfac"));
            t_pedfac = t_pedfacFacadeLocal.find(id);
            numped= t_pedfac.getNumped().getNumped();
            t_pedfacFacadeLocal.remove(t_pedfac);
            response.sendRedirect("editaPedido.jsp?numped="+numped);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR:  Borrar");
        }
    }
    
    public List<T_PEDCAB> getT_pedcabs() {
        t_pedcabs=t_pedcabFacadeLocal.findAll();
        return t_pedcabs;
    }
    public List<T_PEDDET> getT_peddets() {
        t_peddets=t_peddetFacadeLocal.findBynumped(numped);
        return t_peddets;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }

    public Integer getNumped() {
        return numped;
    }

    public void setNumped(Integer numped) {
        this.numped = numped;
    }

    public datos.existencias.T_PEDCAB getT_pedcab() {
        return t_pedcab;
    }

    public void setT_pedcab(datos.existencias.T_PEDCAB t_pedcab) {
        this.t_pedcab = t_pedcab;
    }

    public datos.existencias.T_PEDDET getT_peddet() {
        return t_peddet;
    }

    public void setT_peddet(datos.existencias.T_PEDDET t_peddet) {
        this.t_peddet = t_peddet;
    }

    public List<T_PEDFAC> getT_pedfacs() {
       t_pedfacs=t_pedfacFacadeLocal.findBynumped(numped);
        return t_pedfacs;
    }

    public void setT_pedfacs(List<T_PEDFAC> t_pedfacs) {
        this.t_pedfacs = t_pedfacs;
    }

    public T_PEDFAC getT_pedfac() {
        return t_pedfac;
    }

    public void setT_pedfac(T_PEDFAC t_pedfac) {
        this.t_pedfac = t_pedfac;
    }

    public Number getTotal_ped() {
        total_ped= t_peddetFacadeLocal.total_ped(numped);
        return total_ped;
    }
    
}
