/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.utiles;

import datos.existencias.T_MAEPRO;
import datos.existencias.T_PEDDET;
import datos.existencias.T_PEDDETFacadeLocal;
import datos.incidente.Categoria;
import datos.incidente.CategoriaDistinct;
import datos.incidente.Centro;
import datos.incidente.CentroFacadeLocal;
import datos.incidente.Clase;
import datos.incidente.ClaseFacadeLocal;
import datos.incidente.Estado;
import datos.incidente.EstadoFacadeLocal;
import datos.incidente.Floor;
import datos.incidente.FloorFacadeLocal;
import datos.incidente.Imagenes;
import datos.incidente.ImagenesFacadeLocal;
import datos.incidente.Incidencia;
import datos.incidente.IncidenciaFacadeLocal;
import datos.incidente.Ptovta;
import datos.incidente.PtovtaFacadeLocal;
import datos.incidente.Room;
import datos.incidente.RoomFacadeLocal;
import datos.incidente.Ticket;
import datos.incidente.TicketActividad;
import datos.incidente.TicketActividadFacadeLocal;
import datos.incidente.TicketFacadeLocal;
import datos.incidente.TicketMaterial;
import datos.incidente.TicketMaterialFacadeLocal;
import datos.incidente.Tipserv;
import datos.incidente.TipservFacadeLocal;
import datos.seguridad.Usuario;
import datos.seguridad.UsuarioFacadeLocal;
import datos.seguridad.Usuariorol;
import datos.seguridad.UsuariorolFacadeLocal;
import datos.seguridad.Opcion;
import datos.seguridad.OpcionFacadeLocal;
import fw1war.seguridad.Login;
import java.io.IOException;
import java.io.InputStream;
import java.util.Date;
import java.util.List;
import java.util.Vector;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.IOUtils;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;



/**
 *
 * @author Mario
 */
public class Tablas {

    Conexion conexion = new Conexion();
    Utiles utiles = new Utiles();
    UsuarioFacadeLocal usuarioFacadeLocal=conexion.lookupUsuarioFacadeLocal();
    UsuariorolFacadeLocal usuariorolFacadeLocal=conexion.lookupUsuariorolFacadeLocal();
    OpcionFacadeLocal opcionFacadeLocal = conexion.lookupOpcionFacadeLocal();
    ClaseFacadeLocal claseFacadeLocal = conexion.lookupClaseFacadeLocal();
    TipservFacadeLocal tipservFacadeLocal = conexion.lookupTipservFacadeLocal();
    TicketFacadeLocal ticketFacadeLocal = conexion.lookupTicketFacadeLocal();
    TicketMaterialFacadeLocal ticketMaterialFacadeLocal = conexion.lookupTicketMaterialFacadeLocal();
    TicketActividadFacadeLocal ticketActividadFacadeLocal = conexion.lookupTicketActividadFacadeLocal();
    PtovtaFacadeLocal ptovtaFacadeLocal = conexion.lookupPtovtaFacadeLocal();
    EstadoFacadeLocal estadoFacadeLocal = conexion.lookupEstadoFacadeLocal();
    CentroFacadeLocal centroFacadeLocal = conexion.lookupCentroFacadeLocal();
    IncidenciaFacadeLocal incidenciaFacadeLocal = conexion.lookupIncidenciaFacadeLocal();
    RoomFacadeLocal roomFacadeLocal = conexion.lookupRoomFacadeLocal();
    FloorFacadeLocal floorFacadeLocal = conexion.lookupFloorFacadeLocal();
    ImagenesFacadeLocal imagenesFacadeLocal= conexion.lookupImagenesFacadeLocal();
    T_PEDDETFacadeLocal t_peddetFacadeLocal = conexion.lookupT_PEDDETFacadeLocal();
    private datos.incidente.Ticket ticket = null;
    private TicketMaterial ticketMaterial;
    private TicketActividad ticketActividad;
    private Imagenes imagenes;
    private T_PEDDET t_peddet;

public Tablas() {
}
    public String getJsonUsuarios(String ez,String rol )throws JSONException{
        List<Usuario> usuarios = usuarioFacadeLocal.findUsuarios(ez);
        JSONArray json = new JSONArray();
        for (Usuario usuario : usuarios) {            
            Usuariorol rolUsuario= usuariorolFacadeLocal.findByUsuarioIdRolId(usuario.getUsuarioId(),Integer.valueOf(rol));
            if(rolUsuario!=null){
                usuario.getUsuarioId();
                json.put(usuario.toJSONObject());
            }
        }
        return new JSONObject().put("usuarios", json).toString();
    }
    public String getJsonOpcions(String ModuloId) throws JSONException {
        List<Opcion> opcions = opcionFacadeLocal.findByStrModuloId(ModuloId);
        JSONArray jsonOpcions = new JSONArray();
        for (Opcion opcion: opcions) {
            jsonOpcions.put(opcion.toJSONObject());
        }
        return new JSONObject().put("opcions", jsonOpcions).toString();
    }    
    public String getJsonClases(int categoriaId) throws JSONException {
        List<Clase> clases = claseFacadeLocal.findByCategoriaId(categoriaId);
        JSONArray jsonClases = new JSONArray();
        for (Clase clase: clases) {
            jsonClases.put(clase.toJSONObject());
        }
        return new JSONObject().put("clases", jsonClases).toString();
    }    
    public String getJsonTipservs(int claseId) throws JSONException {
        List<Tipserv> tipservs = tipservFacadeLocal.findByClaseId(claseId);
        JSONArray jsonTipservs = new JSONArray();
        for (Tipserv tipserv: tipservs) {
            jsonTipservs.put(tipserv.toJSONObject());
        }
        return new JSONObject().put("tipservs", jsonTipservs).toString();
    }    
    public String getJsonTickets(int responsable, Date fecha) throws JSONException {
        List<Ticket> tickets = ticketFacadeLocal.findByFechaProgramada(responsable,fecha);
        JSONArray jsonTickets = new JSONArray();
        for (Ticket ticket: tickets) {
            jsonTickets.put(ticket.toJSONObject());
        }
        return new JSONObject().put("tickets", jsonTickets).toString();
    }    
    public String getJsonContactos(Integer centroId, Integer roomId, Integer floorId) throws JSONException {
        List<Usuario> contactos = ptovtaFacadeLocal.findContactos(centroId,roomId,floorId);
        JSONArray jsonContactos = new JSONArray();
        for (Usuario contacto: contactos) {
            jsonContactos.put(contacto.toJSONObject());
        }
        return new JSONObject().put("contactos", jsonContactos).toString();
    }    
    public String getJsonOrdenes(String fecprog, String turno) throws JSONException {
        List<Ticket> tickets = ticketFacadeLocal.findByOrden(fecprog,turno);
        JSONArray jsonResponsabes = new JSONArray();       
        for (Ticket ticket: tickets) {
            Usuario responsable= usuarioFacadeLocal.findByUsuario(ticket.getResponsable());
            jsonResponsabes.put(responsable.toJSONObject());
        }
        return new JSONObject().put("responsables", jsonResponsabes).toString();
    }    
    public void agregaMaterial(String codpro, Integer ticketId, Float cantidad) {
        ticketMaterial = new TicketMaterial();
        ticketMaterial.setTicketid(new Ticket(ticketId));
        ticketMaterial.setCodpro(new T_MAEPRO(codpro));
        ticketMaterial.setCanped(cantidad);
        ticketMaterial.setEstado("0"); // pendiente de compra
        ticketMaterialFacadeLocal.create(ticketMaterial);
    }    
    public void agregaActividad(Integer tipServId, Integer ticketId, Float cantidad) {
        ticketActividad = new TicketActividad();
        ticketActividad.setTicketid(new Ticket(ticketId));
        ticketActividad.setTipServId(new Tipserv(tipServId));
        ticketActividad.setCanped(cantidad);
        ticketActividad.setFecdiag(new Date());
        ticketActividad.setFecrecep(new Date());
        ticketActividad.setPrecio(0.0);        
        ticketActividad.setEstado("0"); // pendiente de compra
        ticketActividadFacadeLocal.creaActividad(ticketActividad);
    }    
    public void eliminaActividad(HttpServletResponse response, String titulo, Integer ticketactividadlId , String ticketId) throws IOException {
        ticketActividad = ticketActividadFacadeLocal.find(ticketactividadlId);
        ticketActividadFacadeLocal.remove(ticketActividad);  
        response.sendRedirect("editaIncidente.jsp?cod="+ticketId+"&titulo="+titulo);
    }    
    public void eliminaActividadAndroid(HttpServletResponse response, String titulo, Integer ticketactividadlId , String ticketId) throws IOException {
        ticketActividad = ticketActividadFacadeLocal.find(ticketactividadlId);
        ticketActividadFacadeLocal.remove(ticketActividad);  
        response.sendRedirect("diagnostico.jsp?cod="+ticketId+"&titulo="+titulo);
    }    
    public void cancelaActividad(HttpServletResponse response, String titulo, Integer ticketactividadlId , String ticketId) throws IOException {
        ticketActividad = ticketActividadFacadeLocal.find(ticketactividadlId);
        // registrado=0,  atendido=1, anulado=2
        //ticketActividad.setEstado(ticketActividad.getEstado().equals("0")?"2":ticketActividad.getEstado().equals("2")?"0":ticketActividad.getEstado()); 
        //ticketActividad.setEstado("2"); 
        ticketActividadFacadeLocal.remove(ticketActividad);
        response.sendRedirect("editaAtender.jsp?cod="+ticketId+"&titulo="+titulo);
    }    
    public void cancelaActividadAndroid(HttpServletResponse response, String titulo, Integer ticketactividadlId , String ticketId) throws IOException {
        ticketActividad = ticketActividadFacadeLocal.find(ticketactividadlId);
        ticketActividadFacadeLocal.remove(ticketActividad);  
        response.sendRedirect("atender.jsp?cod="+ticketId+"&titulo="+titulo);
    }    
    public void eliminaMaterial(HttpServletResponse response,Integer ticketmaterialId , String ticketId) throws IOException {
        ticketMaterial = ticketMaterialFacadeLocal.find(ticketmaterialId);
        ticketMaterialFacadeLocal.remove(ticketMaterial);  
        response.sendRedirect("editaPrograma.jsp?cod="+ticketId);
    }    
    public void eliminaMaterialAndroid(HttpServletResponse response,Integer ticketmaterialId , String ticketId) throws IOException {
        ticketMaterial = ticketMaterialFacadeLocal.find(ticketmaterialId);
        ticketMaterialFacadeLocal.remove(ticketMaterial);  
        response.sendRedirect("nuevoTicket.jsp?cod="+ticketId);
    }
    public void creaTicketAndroid(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String cod = request.getParameter("cod");
        if (cod == null ) {
            ticket   = new datos.incidente.Ticket();
            ticket.setEstadoestadoId(new Estado(100)); // programado
            ticketFacadeLocal.create(ticket);
        }
    }
    public String getJsonEstados(String desde, String hasta) throws JSONException {
        List<Estado> estados  = ticketFacadeLocal.distinctEstados(desde, hasta);
        JSONArray jsonEstados = new JSONArray();
        for (Estado estado: estados) {
            jsonEstados.put(estado.toJSONObject());
        }
        return new JSONObject().put("estados", jsonEstados).toString();
    }
    public String getJsonCentros(String desde, String hasta) throws JSONException {
        List<Centro> centros  = ticketFacadeLocal.distinctCentros(desde, hasta);
        JSONArray jsonCentros = new JSONArray();
        for (Centro centro: centros) {
            jsonCentros.put(centro.toJSONObject());
        }
        return new JSONObject().put("centros", jsonCentros).toString();
    }
    public String getJsonRooms(String desde, String hasta) throws JSONException {
        List<Room> rooms  = ticketFacadeLocal.distinctRooms(desde, hasta);
        JSONArray jsonRooms = new JSONArray();
        for (Room room: rooms) {
            jsonRooms.put(room.toJSONObject());
        }
        return new JSONObject().put("rooms", jsonRooms).toString();
    }
    public String getJsonFloors(String desde, String hasta) throws JSONException {
        List<Floor> floors  = ticketFacadeLocal.distinctFloors(desde, hasta);
        JSONArray jsonFloors = new JSONArray();
        for (Floor floor: floors) {
            jsonFloors.put(floor.toJSONObject());
        }
        return new JSONObject().put("floors", jsonFloors).toString();
    }
    
    public String getJsonCategorias(String desde, String hasta) throws JSONException {
        List<Categoria> categorias  = ticketFacadeLocal.distinctCategorias(desde, hasta);
        JSONArray jsonCategorias = new JSONArray();
        for (Categoria categoria: categorias) {
            jsonCategorias.put(categoria.toJSONObject());
        }
        return new JSONObject().put("categorias", jsonCategorias).toString();
    }
    
    public String getJsonClases(String desde, String hasta) throws JSONException {
        List<Clase> clases  = ticketFacadeLocal.distinctClases(desde, hasta);
        JSONArray jsonClases = new JSONArray();
        for (Clase clase: clases) {
            jsonClases.put(clase.toJSONObject());
        }
        return new JSONObject().put("clases", jsonClases).toString();
    }
    public String getJsonTipservs(String desde, String hasta) throws JSONException {
        List<Tipserv> tipservs = ticketFacadeLocal.distinctTipos(desde, hasta);
        JSONArray jsonTipservs = new JSONArray();
        for (Tipserv tipserv: tipservs) {
            jsonTipservs.put(tipserv.toJSONObject());
        }
        return new JSONObject().put("tipos", jsonTipservs).toString();
    }    
    public String getJsonIncidencias(int categoriaId) throws JSONException {
        List<Incidencia> incidencias = incidenciaFacadeLocal.findByCategoriaId(categoriaId);
        JSONArray jsonIncidencias = new JSONArray();
        for (Incidencia incidencia: incidencias) {
            jsonIncidencias.put(incidencia.toJSONObject());
        }
        return new JSONObject().put("incidencias", jsonIncidencias).toString();
    }    
    public String getJsonRooms(int centroId) throws JSONException {
        List<Ptovta> ptovtas  = ptovtaFacadeLocal.findcentroRooms(centroId);
        JSONArray jsonRooms = new JSONArray();
        for (Ptovta ptovta: ptovtas) {
            if (ptovta.getRoomroomId().getRoomId()!= null) {
            Room room = roomFacadeLocal.find(ptovta.getRoomroomId().getRoomId());
            jsonRooms.put(room.toJSONObject());
            }
        }
        return new JSONObject().put("rooms", jsonRooms).toString();
    }
    public String getJsonFloors(int centroId, int roomId) throws JSONException {
        List<Ptovta> ptovtas  = ptovtaFacadeLocal.findcentroRoomFloors(centroId, roomId);
        JSONArray jsonFloors = new JSONArray();
        for (Ptovta ptovta: ptovtas) {
            if (ptovta.getFloorfloorId().getFloorId()!= null) {
            Floor floor = floorFacadeLocal.find(ptovta.getFloorfloorId().getFloorId());
            jsonFloors.put(floor.toJSONObject());
            }
        }
        return new JSONObject().put("floors", jsonFloors).toString();
    }
    public String getJsonPtovta(String sw, int centroId, int roomId, int floorId) throws JSONException {
        List<Ptovta>  ptovtas  = ptovtaFacadeLocal.findByFiltro(sw, centroId, roomId, floorId);
        JSONArray jsonPtovtas = new JSONArray();
        for (Ptovta ptovta: ptovtas) {
            jsonPtovtas.put(ptovta.toJSONObject());
        }
        return new JSONObject().put("ptovta", jsonPtovtas).toString(); // "ptovta" va en el tag 
    }
    public void agregaImagen(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            //Integer ticketId = Integer.parseInt(request.getParameter("ticketId"));
            FileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);
             // Set overall request size constraint
            upload.setSizeMax(10000000);           
            List<FileItem> items = upload.parseRequest(request);                
                for (FileItem item : items) {
                    if (!item.isFormField()) { // imagen
                        long sizeInBytes = item.getSize();
                            if (sizeInBytes > 0) {
                                imagenes = new datos.incidente.Imagenes();
                                InputStream isr = item.getInputStream();                            
                                byte[] busuarioImagen = IOUtils.toByteArray(isr);
                                imagenes.setImagen(busuarioImagen);                        
                                imagenesFacadeLocal.create(imagenes);
                            }
                    }    
                }    
            } catch (Exception ex) {
                request.setAttribute("mensaje", "procesaImagenes");
            }
    }
    public void editaCantidad(Integer id, Float canate) {
        t_peddet = t_peddetFacadeLocal.find(id);
        t_peddet.setCanate(canate);
        t_peddetFacadeLocal.edit(t_peddet);
    }    
    public void editaPrecio(Integer id, Float precio) {
        t_peddet = t_peddetFacadeLocal.find(id);
        t_peddet.setPrecio(precio);
        t_peddetFacadeLocal.edit(t_peddet);
    }    
}
