/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;


import datos.general.UbigeoFacadeLocal;
import datos.incidente.RoomFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.io.IOException;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.persistence.EntityManager;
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
public class Room {
    public static final int SIZE = Integer.SIZE;

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    RoomFacadeLocal roomFacadeLocal = conexion.lookupRoomFacadeLocal();   
    UbigeoFacadeLocal ubigeoFacadeLocal = conexion.lookupUbigeoFacadeLocal();   
    //Entity
    private datos.incidente.Room room = null;
    private List<datos.incidente.Room> rooms;    
    private List<datos.general.Ubigeo> distritos;    
    //otros
    String modo = null;
    private String filename;
    private FileItem fileItem;
    private InputStream isr;
    private byte[] broomImagen;
    
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");
    public static String ciaName = Login.ciaName;
    
    public Room() {
    }
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                room = new datos.incidente.Room();
                modo = "Nuevo";
            } else {
                room = roomFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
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
                        byte[] broomImagen = IOUtils.toByteArray(isr);
                        if (name.equals("adjunto1")) {                        
                            room.setAdjunto1(broomImagen);                        
                        } else if (name.equals("adjunto2")) {
                            room.setAdjunto2(broomImagen);                        
                        } else if (name.equals("adjunto3")) {
                            room.setAdjunto3(broomImagen);                        
                        }
                    }
                }
            }
            //  Graba/Borra imagen
            room.setDescripcion((String)parameters.get("txt_room_descripcion"));
            room.setCodigo((String)parameters.get("txt_room_codigo"));
            if (room.getRoomId() == null || room.getRoomId().equals("")) {
                roomFacadeLocal.create(room);
                siguientePagina = "listaRoom.jsp?resultadoEditar=1";
            } else {
                roomFacadeLocal.edit(room);
                siguientePagina = "listaRoom.jsp?resultadoEditar=2";
            }

            response.sendRedirect(siguientePagina);
            }
     
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR1: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.incidente.Room roomBorrar = roomFacadeLocal.find(Integer.parseInt(request.getParameter("cod")));
            if (roomBorrar != null && roomBorrar.getRoomId() != null && !roomBorrar.getRoomId().equals("")) {
                roomFacadeLocal.remove(roomBorrar);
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

    public datos.incidente.Room getRoom() {
        return room;
    }

    public List getRooms() {
         rooms = roomFacadeLocal.findAll();
        return rooms;
    }

    public List<datos.general.Ubigeo> getDistritos() {
        distritos=ubigeoFacadeLocal.findDistritos();
        return distritos;
    }

    public void setDistritos(List<datos.general.Ubigeo> distritos) {
        this.distritos = distritos;
    }

}
