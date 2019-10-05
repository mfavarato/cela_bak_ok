/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.seguridad.ModuloFacadeLocal;
import datos.seguridad.OpcionFacadeLocal;
import datos.seguridad.ParametroFacadeLocal;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;
import org.apache.commons.io.IOUtils;

/**
 *
 * @author Mario
 */
public class Opcion {
    public static final int SIZE = Integer.SIZE;

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    OpcionFacadeLocal opcionFacadeLocal = conexion.lookupOpcionFacadeLocal();   
    ModuloFacadeLocal moduloFacadeLocal = conexion.lookupModuloFacadeLocal();
    ParametroFacadeLocal parametroFacadeLocal = conexion.lookupParametroFacadeLocal();
    //Entity
    private datos.seguridad.Opcion opcion = null;
    private datos.seguridad.Opcion url    = null;
    private datos.seguridad.Modulo modulo = null;
    private datos.seguridad.Opcion descripcion = null;
    //otros
    String modo = null;
    private String filename;
    private FileItem fileItem;
    private InputStream isr;
    private byte[] bopcionImagen;
    
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");
    
    
    public Opcion() {
    }
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                opcion = new datos.seguridad.Opcion();
                modo = "Nuevo";
            } else {
                opcion = opcionFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR cargaEditar: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        //Parametro parametroRuta = parametroFacadeLocal.find(new Integer(1));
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
            for (FileItem item : items)
            {
                if (item.isFormField()) { // Form Fields 
                    parameters.put(item.getFieldName(), item.getString());
                } else { // File Fields 
                    sizeInBytes = item.getSize();
                    if (sizeInBytes > 0) {
                        parameters.put(item.getFieldName(), item.getName());
                        fileitems.put(item.getFieldName(), item);
                        String filename = FilenameUtils.getName(item.getName());
                        InputStream isr = item.getInputStream();                            
                        byte[] bopcionImagen = IOUtils.toByteArray(isr);
                        opcion.setImagen(bopcionImagen);                        
                        opcion.setIcono(filename);
                    }
                }
            }
            datos.seguridad.Modulo modulo = moduloFacadeLocal.find(Integer.parseInt(parameters.get("cmb_opcion_modulo")));            
            opcion.setDescripcion((String)parameters.get("txt_opcion_descripcion"));
            opcion.setModulo(modulo);
            opcion.setItemId((Integer.parseInt(0+parameters.get("cmb_opcion_opcion"))));
            
            opcion.setSecuencia((Integer.parseInt(parameters.get("txt_opcion_secuencia"))));
            opcion.setEstado((Integer.parseInt(parameters.get("cmb_opcion_estado"))));
            /*
            //opcion.setSecuencia(Integer.parseInt(request.getParameter("txt_opcion_secuencia")));
            //opcion.setEstado(Integer.parseInt(request.getParameter("cmb_opcion_estado")));            
            if (parameters.get("cmb_opcion_opcion") == null || parameters.get("cmb_opcion_opcion").equals("0")) {
                opcion.setItemId(0);
            } else {                
                opcion.setItemId((Integer.parseInt(parameters.get("cmb_opcion_opcion"))));
            }
            */
            if ((String)parameters.get("txt_opcion_url")== null) {
                opcion.setUrl(" ");
            } else {
                opcion.setUrl((String)parameters.get("txt_opcion_url"));
            }
            if (opcion.getOpcionId() == null || opcion.getOpcionId().equals("")) {
                opcionFacadeLocal.create(opcion);
                siguientePagina = "listaOpcion.jsp?resultadoEditar=1";
            } else {
                opcionFacadeLocal.edit(opcion);
                siguientePagina = "listaOpcion.jsp?resultadoEditar=2";
            }

            response.sendRedirect(siguientePagina);
            }
     
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR procesaEditar: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.seguridad.Opcion opcionBorrar = opcionFacadeLocal.find(Integer.parseInt(request.getParameter("cod")));
            if (opcionBorrar != null && opcionBorrar.getOpcionId() != null && !opcionBorrar.getOpcionId().equals("")) {
                opcionFacadeLocal.remove(opcionBorrar);
                request.setAttribute("mensaje", "La opciòn fue eliminada");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    //Getters and Setters
    public String getModo() {
        return modo;
    }

    public datos.seguridad.Opcion getOpcion() {
        return opcion;
    }

    public List getOpcions() {
        List<datos.seguridad.Opcion> opcions = opcionFacadeLocal.findAll();
        return opcions;
    }
    public List getOpcionByModulos(datos.seguridad.Modulo modulo) {
        List<datos.seguridad.Opcion> opcionByModulos = opcionFacadeLocal.findByModuloId(modulo);
        return opcionByModulos;
    }

    //public List getOpcionByModulos(String moduloId) {
    //    List<datos.seguridad.Opcion> opcionByModulos = opcionFacadeLocal.findByModuloId(moduloId);
    //    return opcionByModulos;
    //}

    
    public List getOpcionByItems(datos.seguridad.Opcion opcion) {
        List<datos.seguridad.Opcion> opcionByOpcions = opcionFacadeLocal.findByItemId(opcion);
        return opcionByOpcions;
    }

    public datos.seguridad.Modulo getModulo() {
        return modulo;
    }

    public void setModulo(datos.seguridad.Modulo modulo) {
        this.modulo = modulo;
    }
    public String getDescripcionItemId(Integer itemId) {     
        String descripcion = opcionFacadeLocal.findByOpcionId(itemId); 
        return descripcion ;
    }

}
