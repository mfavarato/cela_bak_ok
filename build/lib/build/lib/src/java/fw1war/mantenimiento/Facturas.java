/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;


import com.sun.org.apache.xerces.internal.impl.dv.util.Base64;
import datos.incidente.ImagenesFacadeLocal;
import datos.incidente.Ticket;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import javax.servlet.http.HttpServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;
import org.apache.commons.io.IOUtils;

public class Facturas extends HttpServlet {
    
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
                Integer numped = Integer.parseInt(request.getParameter("numped"));           
                FileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                 // Set overall request size constraint
                upload.setSizeMax(100000000);           
                
                List<FileItem> items = upload.parseRequest(request);                
                for (FileItem item : items) {
                    String name = item.getFieldName();
                    if (item.isFormField() &&  name.equals("descripcion") ) { 
                            descripcion = item.getString();
                            imagenes.setTipo(Integer.parseInt(tipo));                        
                            imagenes.setDescripcion(descripcion);                        
                            imagenesFacadeLocal.create(imagenes);
                    } else if(!name.equals("blob")) { // solo lss nuevas imagenes
                        long sizeInBytes = item.getSize();
                        if (sizeInBytes > 0) {
                            imagenes = new datos.incidente.Imagenes();
                            InputStream isr = item.getInputStream();                            
                            byte[] busuarioImagen = IOUtils.toByteArray(isr); 
                            imagenes.setNumped(numped);  
                            String base64Image = Base64.encode(busuarioImagen);
                            imagenes.setImagen(busuarioImagen); 
                            imagenes.setBase64(base64Image); 
                            imagenes.setFecha(new Date());
                        }
                    } 
                }  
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