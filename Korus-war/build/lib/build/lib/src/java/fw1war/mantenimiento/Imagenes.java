/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;


import com.sun.org.apache.xerces.internal.impl.dv.util.Base64;
import datos.incidente.ImagenesFacadeLocal;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.util.Date;
import java.util.List;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.IOUtils;
import static ticket.action.TicketAction.resize;

public class Imagenes extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    Conexion conexion = new Conexion();
    //Facades
    private ImagenesFacadeLocal imagenesFacadeLocal  = conexion.lookupImagenesFacadeLocal();    
    private datos.incidente.Imagenes imagenes;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, java.io.IOException {
    processRequest(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, java.io.IOException {
    processRequest(request, response);
    }
    protected void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, java.io.IOException 
    {
            try {
                String descripcion = null;
                String tipo = request.getParameter("tipo");           
                String cod = request.getParameter("cod");
                FileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                 // Set overall request size constraint
                upload.setSizeMax(100000000);           
                List<FileItem> items = upload.parseRequest(request);                
                for (FileItem item : items) {
                    String name = item.getFieldName();
                        if (item.isFormField() &&  name.equals("newDescripcion") ) { 
                                descripcion = item.getString();
                                imagenes.setTipo(Integer.parseInt(tipo));                        
                                imagenes.setDescripcion(descripcion);                        
                                imagenesFacadeLocal.create(imagenes);
                        } else if (name.equals("newFiles[]") ) { 
                            long sizeInBytes = item.getSize();
                            if (sizeInBytes > 0) {
                                imagenes = new datos.incidente.Imagenes();
                                InputStream isr = item.getInputStream();                            
                                byte[] busuarioImagen = IOUtils.toByteArray(resize(isr,100,150)); 
                                imagenes.setTicketid(new datos.incidente.Ticket(Integer.parseInt(cod)));  
                                String base64Image = Base64.encode(busuarioImagen);
                                imagenes.setImagen(busuarioImagen); 
                                imagenes.setBase64(base64Image); 
                                imagenes.setFecha(new Date());
                            }
                        } else if (item.isFormField() &&  name.equals("borrar") ) { 
                                Integer imagenId = Integer.parseInt(item.getString());
                                imagenes = imagenesFacadeLocal.find(imagenId);
                                imagenesFacadeLocal.remove(imagenes);
                    } 
                }  // end for
            } catch (Exception ex) {
                request.setAttribute("mensaje", "procesaImagenes");
            }
    }    

    public datos.incidente.Imagenes getImagenes() {
        return imagenes;
    }

    public void setImagenes(datos.incidente.Imagenes imagenes) {
        this.imagenes = imagenes;
    }
}