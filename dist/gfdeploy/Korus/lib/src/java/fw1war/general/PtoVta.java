/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;
/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import datos.general.T_TABDET;
import datos.general.T_TABDETFacadeLocal;
import datos.seguridad.Usuario;
import datos.incidente.Centro;
import datos.incidente.CentroFacadeLocal;
import datos.incidente.Floor;
import datos.incidente.FloorFacadeLocal;
import datos.incidente.PtovtaFacadeLocal;
import datos.incidente.Room;
import datos.incidente.RoomFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.Formatter;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


/**
 *
 * @author Mario
 */
public class PtoVta {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    PtovtaFacadeLocal ptovtaFacadeLocal = conexion.lookupPtovtaFacadeLocal();      
    CentroFacadeLocal centroFacadeLocal = conexion.lookupCentroFacadeLocal();  
    FloorFacadeLocal  floorFacadeLocal  = conexion.lookupFloorFacadeLocal();    
    RoomFacadeLocal   roomFacadeLocal   = conexion.lookupRoomFacadeLocal();    
    //Entity
    private datos.incidente.Ptovta  ptovta;
    private List<datos.incidente.Ptovta> ptovtas;
    //otros
    List<datos.general.T_TABDET> host = tabdetFacadeLocal.findFilas("HOST");
    //private String qr = "https://zxing.org/w/chart?cht=qr&chs=350x350&chld=L&choe=ISO-8859-1&chl=http%3A%2F%2F"+host.get(0).getFuncion()+"%3A8080%2FKorus-war%2Fjsp%2Fandroid%2FlistaTicket.jsp%3FptoVtaId%3D";
    private String qr = "https://zxing.org/w/chart?cht=qr&chs=350x350&chld=L&choe=ISO-8859-1&chl=http%3A%2F%2F"+host.get(0).getFuncion()+"%3A8080%2FKorus-war%2Fjsp%2Fandroid%2FmenuAndroid.jsp%3FptoVtaId%3D";
    Formatter fmt = new Formatter();  
    
    String modo = null;
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");
    Centro centro;
    Room room ;
    Floor floor;
    T_TABDET tipoId;
    private Integer cia;
    public static String ciaName = Login.ciaName;
    
    public PtoVta() {
    }
    
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                ptovta = new datos.incidente.Ptovta();
                modo = "Nuevo";
            } else {
                ptovta = ptovtaFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el ptovta" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            centro = centroFacadeLocal.find(request.getParameter("cmb_centro").equals("")?0:Integer.parseInt(request.getParameter("cmb_centro")));
            floor  = floorFacadeLocal.find(request.getParameter("cmb_floor").equals("")?0:Integer.parseInt(request.getParameter("cmb_floor")));
            room   = roomFacadeLocal.find(request.getParameter("cmb_room").equals("")?0:Integer.parseInt(request.getParameter("cmb_room")));
            
            tipoId = new T_TABDET(request.getParameter("tipo_pos").equals("")?0:Integer.parseInt(request.getParameter("tipo_pos")));
            ptovta.setDescripcion(request.getParameter("txt_ptovta_descripcion"));
            ptovta.setCorta(centro.getCodigo()+"-"+room.getCodigo()+"-"+floor.getCodigo());
            if (request.getParameter("chk") != null ) {            
                ptovta.setContactoId1(request.getParameter("cmb_contacto1").equals("")?0:Integer.parseInt(request.getParameter("cmb_contacto1")));
                ptovta.setContactoId2(request.getParameter("cmb_contacto2").equals("")?0:Integer.parseInt(request.getParameter("cmb_contacto2")));            
                ptovta.setContactoId3(request.getParameter("cmb_contacto3").equals("")?0:Integer.parseInt(request.getParameter("cmb_contacto3")));
            }
            ptovta.setContacto(request.getParameter("txt_contacto"));
            ptovta.setPrioridad(request.getParameter("categoria_pos"));
            ptovta.setCentrocentroId(centro);
            ptovta.setFloorfloorId(floor);
            ptovta.setRoomroomId(room);
            ptovta.setTipoId(tipoId);
            ptovta.setClaseId(request.getParameter("clase_pos"));
            ptovta.setContrato(request.getParameter("txt_contrato"));
            ptovta.setGarantia(request.getParameter("txt_garantia"));
            //ptovta.setCodigoQR(qr);
            ptovta.setLatitud(Float.parseFloat(request.getParameter("txt_latitud")));
            ptovta.setLongitud(Float.parseFloat(request.getParameter("txt_longitud")));
            String[] items = request.getParameterValues("cmb_varios");
            ///
            String cmb_varios="";
            if(items != null) {
            for(int i = 0; i < items.length; i++){  
                cmb_varios += String.format("%03d",Integer.parseInt(items[i]));
                //cmb_varios +=   fmt.format("%03d",Integer.parseInt(items[i]));
            }            
            }
            ptovta.setVarios(cmb_varios);          
            if (ptovta.getPtoVtaId() == null || ptovta.getPtoVtaId().equals("")) {
                ptovtaFacadeLocal.create(ptovta);
                siguientePagina = "listaPtoVta.jsp?resultadoEditar=1";
            } else {
                ptovtaFacadeLocal.edit(ptovta);
                siguientePagina = "listaPtoVta.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            System.out.println(ex);
            request.setAttribute("mensaje", ex );
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            datos.incidente.Ptovta ptovtaBorrar = ptovtaFacadeLocal.find(Integer.parseInt(request.getParameter("cod")));
            if (ptovtaBorrar != null && ptovtaBorrar.getPtoVtaId() != null && !ptovtaBorrar.getPtoVtaId().equals("")) {
                ptovtaFacadeLocal.remove(ptovtaBorrar);
                request.setAttribute("mensaje", "El registro fue borrado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    //Getters and Setters
    public String getModo() {
        return modo;
    }

    public datos.incidente.Ptovta getPtoVta() {
        return ptovta;
    }
    
    public List getCentros() {
        List<datos.incidente.Centro> centros = centroFacadeLocal.findAll();
        return centros;
    }
    public List getFloors() {
        List<datos.incidente.Floor> floors = floorFacadeLocal.findTodos();
        return floors;
    }
    public List getRooms() {
        List<datos.incidente.Room> rooms = roomFacadeLocal.findTodos();
        return rooms;
    }
    public List getCentroRooms(Integer centroId) {
        List<datos.incidente.Ptovta> centroRooms = ptovtaFacadeLocal.findcentroRooms(centroId);
        return centroRooms;
    }
    public List getCentroRoomFloors(Integer centroId , Integer roomId ) {
        List<datos.incidente.Ptovta> centroRoomFloors = ptovtaFacadeLocal.findcentroRoomFloors(centroId,roomId);
        return centroRoomFloors;
    }
    public List getContactosxPunto(Integer centro, Integer room, Integer floor) {
        List<datos.seguridad.Usuario> contactos = ptovtaFacadeLocal.findContactos(centro,room,floor);
        return contactos;
    }
    
    public String getDescripcion(Integer ptovtaId) {
        if (ptovtaId==null) {
            return "";
        } else  {
            ptovta=ptovtaFacadeLocal.find(ptovtaId);
            return ptovta.getDescripcion();
        }
    }  
    public String getCentro(Integer ptovtaId) {
        if (ptovtaId==null) {
            return "";
        } else  {
            ptovta=ptovtaFacadeLocal.find(ptovtaId);
            if (ptovta==null) {            
                return "";
            } else  {
                return ptovta.getCentrocentroId().getDescripcion();
            }
        }
    }
    public String getRoom(Integer ptovtaId) {
        if (ptovtaId==null) {
            return "";
        } else  {
            ptovta=ptovtaFacadeLocal.find(ptovtaId);
            if (ptovta==null) {            
                return "";
            } else  {
                return ptovta.getRoomroomId().getDescripcion();
            }
        }
    }
    public String getFloor(Integer ptovtaId) {
        if (ptovtaId==null) {
            return "";
        } else  {
            ptovta=ptovtaFacadeLocal.find(ptovtaId);
            if (ptovta==null) {            
                return "";
            } else  {
                return ptovta.getFloorfloorId().getDescripcion();
            }
        }
    }
    public String getContacto(Integer contactoId) {
        
        if ( contactoId==null) {
            return "";
        }
        if ( contactoId==0)  {
            return "";
        } else  {
            Usuario usuario = usuarioFacadeLocal.find(contactoId);
            return usuario.getUsuario();
        }
    }  

    public String getQr() {
    //    return qr;
       return "";
    }

    public void setQr(String qr) {
    //    this.qr = qr;
    }

    public List<datos.incidente.Ptovta> getPtovtas() {
        List<datos.incidente.Ptovta> ptovtas = ptovtaFacadeLocal.findBreve();
        return ptovtas;
    }

    public List<datos.incidente.Ptovta> getPuntos() {
        List<datos.incidente.Ptovta> puntos = ptovtaFacadeLocal.findAll();
        return puntos;
    }
    
    
    public void setPtovtas(List<datos.incidente.Ptovta> ptovtas) {
        this.ptovtas = ptovtas;
    }
}

