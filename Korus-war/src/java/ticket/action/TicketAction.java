/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package ticket.action;
import datos.general.T_TABDET;
import datos.general.T_TABDETFacadeLocal;
import datos.incidente.Categoria;
import datos.incidente.CategoriaFacadeLocal;
import datos.incidente.ClaseFacadeLocal;
import datos.incidente.Estado;
import datos.incidente.EstadoFacadeLocal;
import datos.incidente.Imagenes;
import datos.incidente.ImagenesFacadeLocal;
import datos.incidente.Incidencia;
import datos.incidente.IncidenciaFacadeLocal;
import datos.incidente.ListaIncidenteLocal;
import datos.incidente.Ptovta;
import datos.incidente.PtovtaFacadeLocal;
import datos.incidente.Ticket;
import datos.incidente.TicketActividad;
import datos.incidente.TicketActividadFacadeLocal;
import datos.incidente.TicketEstadoFacadeLocal;
import datos.incidente.TicketFacadeLocal;
import datos.incidente.TicketMaterial;
import datos.incidente.TicketMaterialFacadeLocal;
import datos.incidente.Tipserv;
import datos.incidente.TipservFacadeLocal;
import datos.seguridad.Usuario;
import datos.seguridad.UsuarioFacadeLocal;
import datos.seguridad.UsuariorolFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Base64;
import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.Iterator;
import javax.imageio.ImageIO;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;
import org.apache.commons.io.IOUtils;
public class TicketAction {

    private Integer ticketId;
    private String incidenteId;
    private String descripcion;
    private String user;
    private byte[] imgAntes;
    private byte[] imgDespues;
    private Date fecreg;
    private Date fecIni;
    private Date fecFin;
    private Date fecProg;
    private Date maxFecAtn;
    private String claseId;
    private String estadoId;
    private Integer prioridadId;
    private Integer ptoVtaId;
    private Integer month;
    private Integer year;
    private Integer day;
    private String turno;
    private Integer ultimo;
    private Boolean galeria;
    private Integer limite;

    //Conexión
    private final Conexion conexion = new Conexion();
    
    //Facades
    private TicketFacadeLocal ticketFacadeLocal  = conexion.lookupTicketFacadeLocal();
    private TicketEstadoFacadeLocal ticketestadoFacadeLocal  = conexion.lookupTicketEstadoFacadeLocal();    
    private TicketMaterialFacadeLocal ticketmaterialFacadeLocal  = conexion.lookupTicketMaterialFacadeLocal();    
    private TicketActividadFacadeLocal ticketactividadFacadeLocal  = conexion.lookupTicketActividadFacadeLocal();    
    private EstadoFacadeLocal estadoFacadeLocal  = conexion.lookupEstadoFacadeLocal();    
    private TipservFacadeLocal tipservFacadeLocal = conexion.lookupTipservFacadeLocal();    
    private PtovtaFacadeLocal ptovtaFacadeLocal  = conexion.lookupPtovtaFacadeLocal();    
    private CategoriaFacadeLocal categoriaFacadeLocal = conexion.lookupCategoriaFacadeLocal();   
    private ClaseFacadeLocal claseFacadeLocal = conexion.lookupClaseFacadeLocal();   
    private UsuariorolFacadeLocal usuariorolFacadeLocal = conexion.lookupUsuariorolFacadeLocal();
    private UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    private T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    private IncidenciaFacadeLocal incidenciaFacadeLocal = conexion.lookupIncidenciaFacadeLocal();
    private ListaIncidenteLocal ListaIncidenteLocal = conexion.lookupListaIncidenteLocal();
    private ImagenesFacadeLocal imagenesFacadeLocal  = conexion.lookupImagenesFacadeLocal();    
    
    //Entity
    public datos.incidente.Ticket ticket = null;
    private TicketActividad ticketactividad;
    private datos.incidente.Tipserv tipserv ;
    private datos.incidente.Estado estado ;
    private datos.incidente.Ptovta ptovta ;
    private datos.incidente.Clase clase ;
    private datos.incidente.Imagenes imagenes;
    //otros
    private String tipo; // 1=antes 2=despues    
    private String titulo;
    private String siguientepagina;
    private String pos;
    private String cod ;
    private String corta ;
    private String siguiente ;
    private String modo ;
    private String carga ;
    private String mensaje;
    private String empresa;
    private String estado_empresa;
    private Map<Integer,String> listaTipos =new HashMap<Integer,String>();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    private java.util.Date dateNull = null;
    private List<datos.incidente.Ticket> reportados ;   
    private List<Ticket> todos;    
    private List<Ticket> programados;
    private List<Ticket> reportadosDiagnostico;
    private List<Ticket> siguientes;
    private List<Ticket> filtro ;
    private Categoria categoria;
    private Integer pod=1 ; //filtro  muestra  solo los reportados
    private List<Ticket> consultas;
    private int usuarioID;
    private Usuario usuario;
    private List<Ticket> autorizados;
    private List<Ticket> pendAut;
    public static String ciaName = Login.ciaName;
    private List<Imagenes> fotos;
    private List<Imagenes> fotos_antes;
    private List<Imagenes> fotos_despues;
    private boolean todo ;
    private String siguientePagina;
    private Incidencia incidencia;
    private List<Object[]> lista;
    private List<Object[]> programar;  
    private List<Object[]> consultar;  
    private List<Object[]> finalizar;  
    private List<Object[]> anular;
    private List<Object[]> atender;
    private List<Object[]> atenderAndroid;
    private List<TicketActividad> recepcionAndroid;
    private List<Object[]> diagnosticados ;   
    private List<Object[]> atendidos ;   
    private List<Object[]> exportaXLS ;   
    private List<Object[]> exportaMaterialXLS ;   
    private List<TicketMaterial> pendCompra;
    private List<Estado> estados;
    private List paraComprar;
    private String modulo;
    
    public TicketAction() {
    }
    
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            tipo= request.getParameter("tipo");
            titulo=request.getParameter("titulo");
            cod = request.getParameter("cod");
            pos = request.getParameter("pos");
            if (cod == null) {
                ticket = new datos.incidente.Ticket();
                ptovta = ptovtaFacadeLocal.findById(Integer.parseInt(pos));                                       
                ticket.setPtoVtaptoVtaId (ptovta);
                ticket.setFecIni(new Date());
                modo = "Nuevo";
            } else {
                ticket = ticketFacadeLocal.find(Integer.parseInt(cod));            
                //cargaFotos(request,response,session);
            }
        } catch (NumberFormatException ex) {
            request.setAttribute("mensaje", "ERROR: cargaEditar" );
        }
    }        
    public void cargaImagen(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            tipo= request.getParameter("tipo");
            cod = request.getParameter("cod");
            ticket = ticketFacadeLocal.find(Integer.parseInt(cod));   
            fotos = imagenesFacadeLocal.findByCod(Integer.parseInt(cod),Integer.parseInt(tipo));
         } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR cargaAndroid2 " );
        }
    }        
    public void cargaVerificar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            titulo=request.getParameter("titulo");
            cod = request.getParameter("cod");
            pos = request.getParameter("pos");
            if (cod==null)  { // hay siguientes
                reportadosDiagnostico = ticketFacadeLocal.listaDiagnosticados();
                Iterator it = reportadosDiagnostico.iterator();
                if (it.hasNext() )  { // hay siguientes
                    ticket = (Ticket) it.next();
                } 
            }else{
                ticket = ticketFacadeLocal.find(Integer.parseInt(cod));                           
            }
            ptovta = ptovtaFacadeLocal.findById(Integer.parseInt(pos));                                       
            fotos = imagenesFacadeLocal.findByCod(Integer.parseInt(cod),Integer.parseInt(tipo));
        } catch (NumberFormatException ex) {
            request.setAttribute("mensaje", "ERROR: cargaEditar" );
        }
    }        
    public void cargaAtendidos(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
        try {
            titulo=request.getParameter("titulo");
            cod = request.getParameter("cod");
            pos = request.getParameter("pos");
            if (cod==null)  { // hay siguientes
                siguientes = ticketFacadeLocal.siguienteFinalizar();
                Iterator it = siguientes.iterator();
                if (it.hasNext() )  { // hay siguientes
                    ticket =  (Ticket) it.next();
                }else{
                    response.sendRedirect("listaFinalizar.jsp?titulo="+titulo);
                }
            }else{
                ticket = ticketFacadeLocal.find(Integer.parseInt(cod));                           
            }
            ptovta = ptovtaFacadeLocal.findById(Integer.parseInt(pos));                                       
            fotos = imagenesFacadeLocal.findByCod(Integer.parseInt(cod),Integer.parseInt(tipo));
        } catch (NumberFormatException ex) {
            request.setAttribute("mensaje", "ERROR: cargaEditar" );
        }
    }        
    public void cargaLista(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            titulo=request.getParameter("titulo");
            modulo=request.getParameter("modulo");
            limite = Integer.parseInt(session.getAttribute("limite").toString());
            mensaje = request.getParameter("msg");
            estado_empresa=session.getAttribute("estado").toString(); // 0=con flujo 1=sin flujo
        } catch (NumberFormatException ex) {
            request.setAttribute("mensaje", "ERROR cargaLista " );
        }
    }
    public void cargaListaAndroid(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            titulo=request.getParameter("titulo");
            limite = Integer.parseInt(session.getAttribute("limite").toString());
            ptoVtaId= Integer.parseInt(request.getParameter("ptoVtaId"));            
            mensaje = request.getParameter("msg");
            //estado_empresa=session.getAttribute("estado").toString(); // 0=con flujo 1=sin flujo
            estado_empresa="0";
        } catch (NumberFormatException ex) {
            request.setAttribute("mensaje", "ERROR cargaLista Android" );
        }
    }
    public void cargaListaAndroid1(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            titulo=request.getParameter("titulo");
            limite = Integer.parseInt(session.getAttribute("limite").toString());
            ptoVtaId = Integer.parseInt(session.getAttribute("ptoVtaId").toString());
            mensaje = request.getParameter("msg");
            estado_empresa=session.getAttribute("estado").toString(); // 0=con flujo 1=sin flujo
        } catch (NumberFormatException ex) {
            request.setAttribute("mensaje", "ERROR cargaLista Android" );
        }
    }
    public void cargaProgramar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            try {
                pod = Integer.parseInt(request.getParameter("pod"));
            } catch (Exception ex) {
            }
            if ( pod==1 ) {
               todo=false;
            } else {
               todo=true;
            }
            ////////////////
            cod = request.getParameter("cod");
            Integer pos = (request.getParameter("pos") == null) ? 0 : Integer.parseInt(request.getParameter("pos"));// viene del boton siguiente
            if (pos > 0)  { //busca siguiente reportado del mismo punto de venta POS ( centro + room + floor)
                    Integer ticketId = Integer.parseInt(cod);                    
                    ptovta = ptovtaFacadeLocal.findById(pos);                    
                    Integer roomId = ptovta.getRoomroomId().getRoomId();
                    Integer centroId = ptovta.getCentrocentroId().getCentroId();
                    reportados = ticketFacadeLocal.findNextPos(ticketId,pos); // avanza
                    Iterator it = reportados.iterator();
                    if (it.hasNext() )  { // hay siguientes
                        ticket = (Ticket) it.next();
                        cargaFotos(request, response, session);
                    } else {
                        //reportados = ticketFacadeLocal.findBackPos(ticketId,pos); // retrocede
                        reportados = ticketFacadeLocal.findNextCentro(ticketId,centroId); // avanza 
                        Iterator itb = reportados.iterator();
                        if (itb.hasNext() )  { // hay siguientes
                            ticket = (Ticket) itb.next();
                            cargaFotos(request, response, session);
                        } else {
                            /// siguiente nivel POS ( centro + room)
                            reportados = ticketFacadeLocal.findNextRoomFloor(ticketId,centroId,roomId); // avanza 
                            Iterator itr = reportados.iterator();
                            if (itr.hasNext() )  { // hay siguientes
                                ticket = (Ticket) itr.next();
                                cargaFotos(request, response, session);
                            } else {
                                /// siguiente nivel POS ( centro)
                                reportados = ticketFacadeLocal.findNextCentro(ticketId,centroId); // avanza 
                                Iterator itc = reportados.iterator();
                                if (itc.hasNext() )  { // hay siguientes
                                    ticket = (Ticket) itc.next();
                                    cargaFotos(request, response, session);
                                } else {
                                    response.sendRedirect("listaPrograma.jsp?pod=1");
                                }
                            }
                        }
                    }
            } else {
                    ticket = ticketFacadeLocal.find(Integer.parseInt(cod));     
                    cargaFotos(request, response, session);
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR:cargaProgramar " );
        }
    }
    public void cargaAndroid1(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            // datos de login
            ptoVtaId = Integer.parseInt(session.getAttribute("ptoVtaId").toString());
            corta = ptovtaFacadeLocal.find(Integer.parseInt(session.getAttribute("ptoVtaId").toString())).getCorta();
            usuarioID= Integer.parseInt(session.getAttribute("usuarioId").toString());
            usuario = usuarioFacadeLocal.findByUsuario(usuarioID);
            //   
            cod = request.getParameter("cod");
            if (cod == null) {
                ticket   = new datos.incidente.Ticket();
                modo = "Nuevo";
            } else {
                ticket = ticketFacadeLocal.find(Integer.parseInt(cod));            
                modo = "Editar";
            }
         } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR cargaAndroid1 " );
        }
    }        
    public void cargaAndroid2(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            tipo= request.getParameter("tipo");
            ptoVtaId = Integer.parseInt(session.getAttribute("ptoVtaId").toString());
            corta = ptovtaFacadeLocal.find(Integer.parseInt(session.getAttribute("ptoVtaId").toString())).getCorta();
            usuarioID= Integer.parseInt(session.getAttribute("usuarioId").toString());
            usuario = usuarioFacadeLocal.findByUsuario(usuarioID);
            cod = request.getParameter("cod");
            ticket = ticketFacadeLocal.find(Integer.parseInt(cod));   
            fotos = imagenesFacadeLocal.findByCod(Integer.parseInt(cod),Integer.parseInt(tipo));
         } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR cargaAndroid2 " );
        }
    }        
    public void cargaAndroid3(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            ptoVtaId = Integer.parseInt(session.getAttribute("ptoVtaId").toString());
            corta = ptovtaFacadeLocal.find(Integer.parseInt(session.getAttribute("ptoVtaId").toString())).getCorta();
            usuarioID= Integer.parseInt(session.getAttribute("usuarioId").toString());
            usuario = usuarioFacadeLocal.findByUsuario(usuarioID);
            cod = request.getParameter("cod");
            ticket = ticketFacadeLocal.find(Integer.parseInt(cod));            
         } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR cargaAndroid2 " );
        }
    }        
    public void procesaEditarAndroid_0(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
        try {
            //Atributos Simple
                ticket.setPtoVtaptoVtaId (new Ptovta(ptoVtaId));
                ticket.setUserId(session.getAttribute("user").toString());            
                ticket.setCategoriaId(Integer.parseInt(request.getParameter("cmb_categoria")));
                ticket.setFecreg(new Date());
                ticket.setFecIni(new Date());
                //ticket.setFecprog(null);
                ticket.setEstadoestadoId(new Estado(100)); // registrado
                ticket.setIncidenteId(Integer.parseInt(request.getParameter("cmb_incidencia")));
                ticket.setDescripcion(request.getParameter("txt_descripcion"));
                if (ticket.getTicketId()== null || ticket.getTicketId() == 0) {
                    ticketFacadeLocal.create(ticket);
                } else {
                    ticketFacadeLocal.edit(ticket);
                }
                siguientePagina ="imagenes_antes.jsp?cod="+ticket.getTicketId()+"&tipo=1";
                response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
                request.setAttribute("mensaje", "procesaEditarAndroid_0");
        }
    }  
    public void procesaEditarAndroid1(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
    // atender
        try {
                //if (request.getParameter("dat_prog").equals("")) {
                //    ticket.setFecprog(new Date());
                //}else{
                //    ticket.setFecprog(sdf.parse(request.getParameter("dat_prog")));
                //}
                //ticket.setFecreg(new Date());
                //ticket.setEstadoestadoId(new Estado(500)); // atendido
                ticket.setRealizado(request.getParameter("txt_realizado"));
                ticketFacadeLocal.edit(ticket);
                siguientePagina ="imagenes_despues.jsp?cod="+ticket.getTicketId()+"&tipo=2";
                response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
                request.setAttribute("mensaje", "procesaEditarAndroid1");
        }
    }  
    public void procesaEditarAndroid2(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
    // imagen despues y comentarios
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
            upload.setSizeMax(20000000);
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
                        //byte[] bImagen = IOUtils.toByteArray(resize(isr, 240, 240)); // reduce tamaño de la imagen
                        byte[] bImagen = IOUtils.toByteArray(resize(isr,150,150)); // reduce tamaño de la imagen
                        /*if ( item.getFieldName().equals("img_despues") ) {
                            ticket.setImgDespues(bImagen);                      
                        } else if ( item.getFieldName().equals("img_despues1") ) {
                            ticket.setImgDespues1(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues2") ) {
                            ticket.setImgDespues2(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues3") ) {
                            ticket.setImgDespues3(bImagen);                        
                        }*/
                    }
                }
            }
                ticket.setObservaciones(parameters.get("txt_observaciones"));
                ticketFacadeLocal.edit(ticket);
                siguientePagina ="atender.jsp?cod="+ticket.getTicketId();
                response.sendRedirect(siguientePagina);
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "procesaEditarAndroid2 " + Utiles.getExceptionMessage(ex));
        }
    }  
    public void procesaEditarAndroid3(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
    // actividades REALIZADAS
        try {
            cod = request.getParameter("cod");  
            //
            List<TicketActividad> actividades= ticketactividadFacadeLocal.findActividadPendiente(Integer.parseInt(cod));
            boolean sw1=false; 
            boolean sw2=true; 
            for (TicketActividad actividad : actividades) {
                String check = request.getParameter(""+actividad.getTicketactividadId()+"");
                actividad.setFecrecep(new Date());

                if (check != null) {
                    actividad.setEstado("1"); // validado
                    actividad.setFecatn(sdf.parse(request.getParameter("dat_atencion")));
                    sw1=true;
                }else{
                    actividad.setEstado("0"); // validado                        
                    actividad.setFecatn(null);
                    sw1=false;
                }
                ticketactividadFacadeLocal.edit(actividad);                    
            }
            ticket.setFecprog((sw1&&sw2 ?sdf.parse(request.getParameter("dat_atencion")):null));
            ticketFacadeLocal.edit(ticket);
            //siguientePagina ="listaAtender.jsp?cod="+cod;
            //response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "procesaEditarAndroid3 " + Utiles.getExceptionMessage(ex));
        }
    }  
    public void procesaEditarRecepcion(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
    // actividades REALIZADAS
        try {
            cod = request.getParameter("cod");  
            //
            List<TicketActividad> actividades= ticketactividadFacadeLocal.findActividadPendiente(Integer.parseInt(cod));
            boolean sw1=false; 
            boolean sw2=true; 
            for (TicketActividad actividad : actividades) {
                String check = request.getParameter(""+actividad.getTicketactividadId()+""); 
                if (check != null) {
                    actividad.setObservaciones(request.getParameter("T"+actividad.getTicketactividadId()+"")); 
                    actividad.setFecrecep(new Date());
                    sw1=true;
                }else{
                    actividad.setFecrecep(null);
                    sw1=false;
                }
                ticketactividadFacadeLocal.edit(actividad);                    
            }
            List<TicketActividad> ticketactividads= ticketactividadFacadeLocal.listaRecepcionAndroid(ptoVtaId);
            Iterator itr = ticketactividads.iterator();
            while(itr.hasNext()){  
                Object[] obj = (Object[])  itr.next();
                if( !String.valueOf(obj[4]).equals(cod)  && String.valueOf(obj[11])== "null"  ) {
                   itr.next();
                   cod = String.valueOf(obj[4]);
                   //break ;
                    siguientePagina ="editaRecepcion.jsp?cod="+cod;
                    response.sendRedirect(siguientePagina);
                }
            }
            siguientePagina ="listaRecepcion.jsp?ptoVtaId="+ptoVtaId;
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "procesaEditarRecepcion " + Utiles.getExceptionMessage(ex));
        }
    }  
    public void procesaConfirmaRecepcion(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
    // actividades REALIZADAS
        try {
            //Integer dni = Integer.parseInt(request.getParameter("dni"));  
            ptoVtaId = (Integer)request.getSession().getAttribute("ptoVtaId");            
            List<TicketActividad> ticketactividads= ticketactividadFacadeLocal.listaRecepcionAndroid(ptoVtaId);
            Iterator itr = ticketactividads.iterator();
            while(itr.hasNext()){  
                Object[] obj = (Object[])  itr.next();
                Integer cod = Integer.parseInt(String.valueOf(obj[4])); // ticketId
                List<TicketActividad> actividades= ticketactividadFacadeLocal.findActividadPendiente(cod);
                for (TicketActividad actividad : actividades) {
                    if( String.valueOf(obj[11])!= "null"  ) { // recepcionado
                        //actividad.setNumdoc(new Dni(dni));
                        actividad.setEstado("2");
                        ticketactividadFacadeLocal.edit(actividad);                    
                    }
                }
            }
            siguientePagina ="listaRecepcion.jsp?ptoVtaId="+ptoVtaId;
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "procesaConfirmaRecepcion " + Utiles.getExceptionMessage(ex));
        }
    }  
    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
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
            upload.setSizeMax(20000000);
            List<FileItem> items = upload.parseRequest(request);
            fotos=imagenesFacadeLocal.findByTicketid(ticket.getTicketId());
            for (Imagenes imagen : fotos)
            {
                imagen.setDefa(0);
                imagenesFacadeLocal.edit(imagen);                        
            }
            for (FileItem item : items)
            {
                if (item.isFormField()) { // Form Fields 
                    parameters.put(item.getFieldName(), item.getString());
                    try{  //imagenes
                        Integer.parseInt(item.getFieldName());
                        for (Imagenes imagen : fotos)
                        {
                            if (imagen.getImagenid().toString().equals(item.getFieldName())) {
                                imagen.setDefa(1);
                                imagenesFacadeLocal.edit(imagen);                        
                            }
                        }
                        // solo imagenes
                    }catch(NumberFormatException e){
                        //return false;
                    }
                    
                    /*
                } else { // File Fields 
                    sizeInBytes = item.getSize();
                    if (sizeInBytes > 0) {
                        parameters.put(item.getFieldName(), item.getName());
                        fileitems.put(item.getFieldName(), item);
                        String filename = FilenameUtils.getName(item.getName());
                        InputStream isr = item.getInputStream();
                        // reduce tamaño de la imagen
                        byte[] bImagen = IOUtils.toByteArray(resize(isr,150,150)); 
                        // Rota imagen
                        Integer grados=Integer.parseInt(parameters.get("button1"));
                        if (grados > 0) {
                            BufferedImage rotated ;
                            rotated = rotateImage(createImageFromBytes(bImagen),grados);
                            final  ByteArrayOutputStream os = new ByteArrayOutputStream() {
                            @Override
                            public synchronized byte[] toByteArray() {
                                return this.buf;
                            }
                            };    
                            ImageIO.write(rotated, "png", os);
                            bImagen = os.toByteArray(); 
                            //InputStream is = new ByteArrayInputStream(os.toByteArray());      
                        }
                        
                        if ( item.getFieldName().equals("img_antes") ) {
                            ticket.setImgAntes(bImagen);                        
                        } else if ( item.getFieldName().equals("img_antes1") ) {
                            ticket.setImgAntes1(bImagen);                        
                        } else if ( item.getFieldName().equals("img_antes2") ) {
                            ticket.setImgAntes2(bImagen);                        
                        } else if ( item.getFieldName().equals("img_antes3") ) {
                            ticket.setImgAntes3(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues") ) {
                            ticket.setImgDespues(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues1") ) {
                            ticket.setImgDespues1(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues2") ) {
                            ticket.setImgDespues2(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues3") ) {
                            ticket.setImgDespues3(bImagen);                        
                        }
                    }
                     */       
                }                
            }
                ptoVtaId=Integer.parseInt(parameters.get("cmb_ptovta"));
                ptovta = ptovtaFacadeLocal.findById(ptoVtaId);                                       
                ticket.setCategoriaId(Integer.parseInt(parameters.get("cmb_categoria")));
                ticket.setIncidenteId(Integer.parseInt(parameters.get("cmb_incidencia")));
                ticket.setClase( parameters.get("cmb_clase"));
                ticket.setPtoVtaptoVtaId (ptovta);
                ticket.setDescripcion(parameters.get("txt_descripcion").trim());
                ticket.setObservaciones(parameters.get("txt_observaciones"));
                ticket.setSolicitado(parameters.get("txt_solicitado"));
                ticket.setFlagMateriales(0);
                ticket.setTrabajo(parameters.get("txt_trabajo"));
                //ticket.setUserId(session.getAttribute("user").toString());
                //ticket.setFecIni(parameters.get("dat_ini")== null?new Date():sdf.parse(parameters.get("dat_ini")));
                ticket.setFecIni(sdf.parse(parameters.get("dat_ini")));
                ticket.setEstadoestadoId(new Estado(100)); // registrado
                if ( parameters.get("btn_verificar") == null ) { // edita
                    if (ticket.getTicketId() == null || ticket.getTicketId().equals("")) {
                        ticket.setFecreg(new Date());
                        ticket.setUserId(session.getAttribute("user").toString());
                        ticketFacadeLocal.create(ticket);
                    } else {
                        ticketFacadeLocal.edit(ticket);
                    }
                    siguientePagina ="editaImagenAntes.jsp?cod="+ticket.getTicketId()+"&tipo=1";
                    
                } else { //  FINALIZA
                        ticket.setFecFin(parameters.get("dat_fin")== null?ticket.getFecprog():sdf.parse(parameters.get("dat_fin")));
                        ticket.setEstadoestadoId(new Estado(900)); // verificado
                        ticketFacadeLocal.edit(ticket);
                        siguientePagina = "listaFinalizar.jsp?titulo=Finalizacion de Incidencias&modulo=27";
                }
                response.sendRedirect(siguientePagina);
            }     
        } catch (Exception ex) {
            request.setAttribute("mensaje", "El incidente no se ha registrado " );
        }
    }  
    public void procesaPrograma(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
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
            upload.setSizeMax(20000000);

            List<FileItem> items = upload.parseRequest(request);
            for (FileItem item : items)
            {
                parameters.put(item.getFieldName(), item.getString());
            }
            
            String responsable=parameters.get("cmb_rol");
            //String material=parameters.get("txt_material");
            int chkMat= ( parameters.get("chk_1")== null?0:Integer.parseInt(parameters.get("chk_1")));
            //int chkMat=Integer.parseInt(parameters.get("chk_1"));
            
            int responsableId=Integer.parseInt(responsable.toString());
            //ticket.setMateriales(material);
            ticket.setFlagMateriales(chkMat);
            ticket.setResponsable(Integer.parseInt(responsable)); 
            String fecha_programada = parameters.get("dat_fecha_prog");
            if (!fecha_programada.isEmpty()   )  { //  hay fecha de programacion              
                fecProg =  sdf.parse(fecha_programada);                
                ticket.setFecprog(fecProg);                
                Calendar cal = Calendar.getInstance();
                cal.setTime(fecProg);
                month=cal.get(Calendar.MONTH);
                year =cal.get(Calendar.YEAR);
                day = cal.get(Calendar.DAY_OF_MONTH);
                turno = (parameters.get("txt_turno"));
                Calendar calendar=new GregorianCalendar(year,month, 1);
                int dow = calendar.get(Calendar.DAY_OF_WEEK);
                String celdaId=""+(dow+day-2)+"."+turno ;
                ticket.setCalendario(celdaId); // id de la celda en calendario
                ticket.setEstadoestadoId(new Estado(200)); // programado
                ticket.setMes(month+1);
            } else { // fecha programada en blanco    
                ticket.setCalendario("0"); // id de la celda fuera del calendario
                ticket.setFecprog(dateNull);                
                //if ( !material.isEmpty()  ) { // hay materiales   
                if ( !getMaterialesPendientes(ticket.getTicketId()).isEmpty()  ) { // hay materiales   
                    ticket.setEstadoestadoId(new Estado(300)); // pendiente de materiales
                    } else {    
                    ticket.setEstadoestadoId(new Estado(100)); // reportado
                    }           
            }     
            ticket.setObservaciones(parameters.get("txt_observaciones").trim());
            //ticket.setUserId(session.getAttribute("usuario").toString());
            ticket.setTurno(turno);
            ticket.setTrabajo(parameters.get("txt_trabajo").trim());
            ticketFacadeLocal.edit(ticket);
            mensaje = "El registro se grabó correctamente";
            } 
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }  
    public void cambiaFecha(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try { 
            if (!request.getParameter("dat_fecha_prog").isEmpty() )  { //  hay fecha de programacion              
                turno = (request.getParameter("txt_turno"));
                fecProg = sdf.parse(request.getParameter("dat_fecha_prog"));                
                Calendar cal = Calendar.getInstance();
                cal.setTime(fecProg);
                month=cal.get(Calendar.MONTH);
                year =cal.get(Calendar.YEAR);
                day = cal.get(Calendar.DAY_OF_MONTH);
                //
                Calendar calendar=new GregorianCalendar(year,month, 1);
                int dow = calendar.get(Calendar.DAY_OF_WEEK);
                ticket.setFecprog(fecProg);                
                String celdaId=""+(dow+day-2)+"."+turno ;
                ticket.setCalendario(celdaId); // id de la celda en calendario
                ticket.setEstadoestadoId(new Estado(200)); // programado
                ticket.setTurno(turno); 
                ticket.setMes(month+1);
            } else { // fecha programada en blanco    
                ticket.setCalendario("0"); // id de la celda fuera del calendario
                ticket.setFecprog(dateNull);                
                //if ( !material.isEmpty()  ) { // hay materiales   
                if ( !getMaterialesPendientes(ticket.getTicketId()).isEmpty()  ) { // hay materiales   
                    ticket.setEstadoestadoId(new Estado(300)); // pendiente de materiales
                    } else {    
                    ticket.setEstadoestadoId(new Estado(100)); // reportado
                    }           
            } 
            ticket.setObservaciones(request.getParameter("txt_observaciones").trim());
            ticketFacadeLocal.edit(ticket);
                
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR:cambiaFecha " );
        }
    }  
    public void procesaAutorizar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        limite = Integer.parseInt(session.getAttribute("limite").toString());
        try { 
        List<Ticket> pendAut = ticketFacadeLocal.findByEstado(400,limite);
            for (Ticket auto : pendAut) {
                String check = request.getParameter(""+auto.getTicketId()+"");
                if (check != null) {
                    auto.setEstadoestadoId(new Estado(500)); // autorizado
                    auto.setFecaut(new Date());
                    ticketFacadeLocal.edit(auto);
                }
            }
        response.sendRedirect("listaAutorizacion.jsp");
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR no se ha autorizado : " );
        }
    }  
    public void procesaComprar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try { 
            List<TicketMaterial> pendientes = ticketmaterialFacadeLocal.findByEstado("0");
            for (TicketMaterial pendiente : pendientes) {
                String check = request.getParameter(""+pendiente.getTicketmaterialId()+"");
                if (check != null) {
                    pendiente.setEstado("1"); // comprado
                    ticketmaterialFacadeLocal.edit(pendiente);
                }
            }
        response.sendRedirect("listaRequerimiento.jsp");
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR no se ha autorizado : " );
        }
    }  
    public void procesaValidar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try { 
            List<Ticket> reportados = ticketFacadeLocal.findByEstado(100,10000);
            for (Ticket reportado : reportados) {
                String check = request.getParameter(""+reportado.getTicketId()+"");
                if (check != null) {
                ticket.setEstadoestadoId(new Estado(200)); // validado
                    ticketFacadeLocal.edit(reportado);
                }
            }
        response.sendRedirect("listaRequerimiento.jsp");
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR no se ha autorizado : " );
        }
    }  
    public void procesaFinalizar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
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
            upload.setSizeMax(20000000);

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
                        byte[] bImagen = IOUtils.toByteArray(resize(isr, 240, 240)); // reduce tamaño de la imagen
                        /*if ( item.getFieldName().equals("img_despues") ) {
                            ticket.setImgDespues(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues1") ) {
                            ticket.setImgDespues1(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues2") ) {
                            ticket.setImgDespues2(bImagen);                        
                        } else if ( item.getFieldName().equals("img_despues3") ) {
                            ticket.setImgDespues3(bImagen);                        
                        }*/
                    }
                }
            }
            if (modo == "Nuevo" ) {  //nuevo finalizar
                ptoVtaId=Integer.parseInt(parameters.get("cmb_ptovta"));
                claseId = ( parameters.get("cmb_clase").isEmpty()?ticket.getClase(): parameters.get("cmb_clase"));
                tipserv = ( parameters.get("cmb_tipo").isEmpty() ?ticket.getTipServtipServId() : new Tipserv(Integer.parseInt(parameters.get("cmb_tipo"))));
                ticket.setCategoriaId(Integer.parseInt(parameters.get("cmb_categoria")));
                ticket.setPtoVtaptoVtaId (new Ptovta(ptoVtaId));
                ticket.setClase(claseId);
                ticket.setTipServtipServId (tipserv);
                ticket.setDescripcion(parameters.get("txt_descripcion").trim());
                ticket.setFecreg(new Date());
                ticket.setObservaciones(parameters.get("txt_observaciones"));
                ticket.setSolicitado(parameters.get("txt_solicitado"));
                ticket.setFlagMateriales(0);
                ticket.setTrabajo(parameters.get("txt_trabajo"));
                ticket.setRealizado(parameters.get("txt_realizado"));
                ticket.setEstadoestadoId(new Estado(900)); // finalizado
                ticket.setFecFin(parameters.get("dat_fecha_fin")== null?new Date():sdf.parse(parameters.get("dat_fecha_fin")));
                ticket.setUserId(session.getAttribute("user").toString());
                ticketFacadeLocal.create(ticket);
                } else { // finalizar
                ticket.setRealizado(parameters.get("txt_realizado"));
                ticket.setEstadoestadoId(new Estado(900)); // finalizado
                ticket.setFecFin(parameters.get("dat_fecha_fin")== null?new Date():sdf.parse(parameters.get("dat_fecha_fin")));
                ticket.setUserId(session.getAttribute("user").toString());
                ticketFacadeLocal.edit(ticket);
                }     
            request.setAttribute("mensaje", "El registro se grabo correctamente");
            //response.sendRedirect("listaAtender.jsp?pod=1&ptoVtaId="+ticket.getPtoVtaptoVtaId().getPtoVtaId());
            }     
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    public void procesaAnular(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {       
            Integer estado = Integer.parseInt(request.getParameter("cmb_estado"));
            if (estado < 900) {
                ticket.setFecFin(null);                
            }
            ticket.setEstadoestadoId(new Estado(estado)); // anulado
            ticketFacadeLocal.edit(ticket);
            mensaje="El estado fue actualizado ";
            response.sendRedirect("listaAnular.jsp");
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }  
    public void procesaAtender(HttpServletRequest request, HttpServletResponse response, HttpSession session) throws IOException {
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
            upload.setSizeMax(20000000);

            List<FileItem> items = upload.parseRequest(request);
            for (FileItem item : items)
            {
                if (item.isFormField()) { // Form Fields 
                    parameters.put(item.getFieldName(), item.getString());
                } else { // File Fields 
                    sizeInBytes = item.getSize();
                }
            }
                ticket.setRealizado(parameters.get("txt_realizado"));
                //ticket.setEstadoestadoId(new Estado(500)); // atendido
                //ticket.setFecFin(parameters.get("dat_fecha_fin")== null?new Date():sdf.parse(parameters.get("dat_fecha_fin")));
                //ticket.setFecprog(parameters.get("dat_prog").equals("")?new Date():sdf.parse(parameters.get("dat_prog")));
                ticket.setUserId(session.getAttribute("user").toString());
                //ticketFacadeLocal.edit(ticket);
                List<TicketActividad> actividades= ticketactividadFacadeLocal.findActividadPendiente(ticket.getTicketId());
                boolean sw1=false; 
                boolean sw2=true; 
                for (TicketActividad actividad : actividades) {
                    String check = parameters.get(""+actividad.getTicketactividadId()+"");
                    if (check != null) {
                        actividad.setEstado("1"); // atendido
                        //actividad.setFecatn(sdf.parse(parameters.get("dat_atencion")));
                        actividad.setFecatn((actividad.getFecatn()== null?sdf.parse(parameters.get("dat_atencion")):actividad.getFecatn()));
                        sw1=true;
                    }else{
                        actividad.setEstado("0"); // no atendido                        
                        actividad.setFecatn(null);
                        sw2=false;
                    }
                    ticketactividadFacadeLocal.edit(actividad);                    
                }
                ticket.setFecprog((sw1&&sw2  ?sdf.parse(parameters.get("dat_atencion")):null));
                ticketFacadeLocal.edit(ticket);
                response.sendRedirect("listaAtender.jsp");
            }     
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    public String getListaRegistrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        limite = Integer.parseInt(session.getAttribute("limite").toString());
        List<String> lista = new ArrayList<String>();
        StringBuffer resultado = new StringBuffer();
        List<Ticket> reportados = ticketFacadeLocal.findByEstado(100,limite);
        List<T_TABDET> usuarios_vip = tabdetFacadeLocal.findFilas("USER_VIP");
        for (T_TABDET user : usuarios_vip) {
            lista.add(user.getValor().toString());
        }
        for (Ticket row : reportados) {
            String color="";
            if (lista.contains(row.getUserId()) ) {
               color="  style='background-color: #B257AE;' ";
            }
            resultado.append("<tr>");
            resultado.append("<td></td> ");
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getCentrocentroId().getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getRoomroomId().getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getFloorfloorId().getDescripcion()+"</td>" );
            resultado.append("<td >"+sdf.format(row.getFecreg())+"</td>" );
            resultado.append("<td > TK-"+row.getTicketId()+"</td>" );
            resultado.append("<td >"+getNombreCategoria(row.getCategoriaId())+"</td>" );
            resultado.append("<td >"+getNombreClase((row.getClase()==null)? 0 : Integer.parseInt(row.getClase()))+"</td>" );
            resultado.append("<td >"+row.getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getEstadoestadoId().getDescripcion()+"</td>" ) ;           
            resultado.append("<td "+color+">"+(row.getUserId() == null?"PoS":row.getUserId())+"</td>" );
            resultado.append("<td align='center'>");
            resultado.append("<a class='iconEdit' href='editaIncidente.jsp?cod="+row.getTicketId()+ "' >");
            resultado.append("</td></tr> ");
        }
        return resultado.toString();
    }
    public String getListaProgramar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        limite = Integer.parseInt(session.getAttribute("limite").toString());
        StringBuffer resultado = new StringBuffer();
        if (pod==1 || pod==5 ) {
            filtro = ticketFacadeLocal.findByProgramar(limite); // reportados y por comprar
        } else if (pod==2 ) {     
            filtro = ticketFacadeLocal.findAll(limite); //todos 
        } else if (pod==3 ) {     
            filtro = ticketFacadeLocal.findVip();
        } else if (pod==4 ) {     
            filtro = ticketFacadeLocal.findByAnular(limite); // todos menos anulados
        } else if (pod==6 ) {     
            filtro = ticketFacadeLocal.findFinalizados(limite); // finalizados
        }
        //for (Ticket row : filtro) {
        for (Ticket row : ticketFacadeLocal.findByProgramar(limite)) {
            String color="";
            //if (lista.contains(row.getUserId()) ) {
            //   color="  style='background-color: #B257AE;' ";
            //}
            resultado.append("<tr>");
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getCentrocentroId().getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getRoomroomId().getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getFloorfloorId().getDescripcion()+"</td>" );
            resultado.append("<td >"+sdf.format(row.getFecreg())+"</td>" );
            resultado.append("<td ><a href='editaPrograma.jsp?cod="+row.getTicketId()+"&pod=1'> TK-"+row.getTicketId()+"</td>" ); 
            resultado.append("<td >"+getNombreCategoria(row.getCategoriaId())+"</td>" );
            resultado.append("<td >"+getNombreClase((row.getClase()==null)? 0 : Integer.parseInt(row.getClase()))+"</td>" );
            resultado.append("<td >"+row.getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getEstadoestadoId().getDescripcion()+"</td>" ) ;           
            resultado.append("<td "+color+">"+(row.getUserId() == null?"PoS":row.getUserId())+"</td>" );
        }
        return resultado.toString();
    }
    public String getListaProgramarLoreal(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        limite = Integer.parseInt(session.getAttribute("limite").toString());
        List<String> lista = new ArrayList<String>();
        StringBuffer resultado = new StringBuffer();
        List<T_TABDET> usuarios_vip = tabdetFacadeLocal.findFilas("USER_VIP");
        
        for (T_TABDET user : usuarios_vip) {
            lista.add(user.getValor().toString());
        }
        if (pod==1 || pod==5 ) {
            filtro = ticketFacadeLocal.findByProgramar(limite); // reportados y por comprar
        } else if (pod==2 ) {     
            filtro = ticketFacadeLocal.findAll(limite); //todos 
        } else if (pod==3 ) {     
            filtro = ticketFacadeLocal.findVip();
        } else if (pod==4 ) {     
            filtro = ticketFacadeLocal.findByAnular(limite); // todos menos anulados
        } else if (pod==6 ) {     
            filtro = ticketFacadeLocal.findByEstado(900,limite); // finalizados
        }
        for (Ticket row : filtro) {
            String color="";
            if (lista.contains(row.getUserId()) ) {
               color="  style='background-color: #B257AE;' ";
            }
            String estado=null;
            Integer var=row.getEstadoestadoId().getEstadoId();
                if (var==100) {
                    estado= "1.Reportado"; // reportados 
                } else if (var==200 || var==300 || var==400 ||var==500) {     
                    estado= "2.Programado"; // programados y por comprar etc.
                } else if (var==900){     
                    estado= "3.Finalizado"; // finalizados
                }
            resultado.append("<tr>");
            resultado.append("<td></td> ");
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getCentrocentroId().getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getRoomroomId().getDescripcion()+"</td>" );
            resultado.append("<td >"+row.getPtoVtaptoVtaId().getFloorfloorId().getDescripcion()+"</td>" );
            resultado.append("<td >"+sdf.format(row.getFecreg())+"</td>" );
            resultado.append("<td >"+(var==900?sdf.format(row.getFecFin()):"")+"</td>" );
            resultado.append("<td ><a href='editaConsultarLoreal.jsp?cod="+row.getTicketId()+"&pod=1'> TK-"+row.getTicketId()+"</td>" ); 
            resultado.append("<td >"+getNombreCategoria(row.getCategoriaId())+"</td>" );
            resultado.append("<td >"+getNombreClase((row.getClase()==null)? 0 : Integer.parseInt(row.getClase()))+"</td>" );
            resultado.append("<td >"+row.getDescripcion()+"</td>" );
            // reportado(100), programado(200,300,400,500) , finalizado(900)
            resultado.append("<td >"+estado+"</td>" ) ;           
            resultado.append("<td "+color+">"+(row.getUserId() == null?"PoS":row.getUserId())+"</td>" );
        }
        return resultado.toString();
    }
    public void cargaFotos(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
                /*byte[] imgData = ticket.getImgAntes(); // blob antes 
                byte[] imgData1 = ticket.getImgAntes1(); // blob antes 
                byte[] imgData2 = ticket.getImgAntes2(); // blob antes 
                byte[] imgData3 = ticket.getImgAntes3(); // blob  antes 
                byte[] imgData4 = ticket.getImgDespues(); // blob despues 
                byte[] imgData5 = ticket.getImgDespues1(); // blob despues
                byte[] imgData6 = ticket.getImgDespues2(); // blob  despues
                byte[] imgData7 = ticket.getImgDespues3(); // blob  despues 
                String encode  = (imgData  == null)?"":Base64.getEncoder().encodeToString(imgData);
                String encode1 = (imgData1 == null)?"":Base64.getEncoder().encodeToString(imgData1);
                String encode2 = (imgData2 == null)?"":Base64.getEncoder().encodeToString(imgData2);
                String encode3 = (imgData3 == null)?"":Base64.getEncoder().encodeToString(imgData3);
                String encode4 = (imgData4 == null)?"":Base64.getEncoder().encodeToString(imgData4);
                String encode5 = (imgData5 == null)?"":Base64.getEncoder().encodeToString(imgData5);
                String encode6 = (imgData6 == null)?"":Base64.getEncoder().encodeToString(imgData6);
                String encode7 = (imgData7 == null)?"":Base64.getEncoder().encodeToString(imgData7);
                request.setAttribute("foto", encode); 
                request.setAttribute("foto1", encode1); 
                request.setAttribute("foto2", encode2); 
                request.setAttribute("foto3", encode3); 
                request.setAttribute("foto4", encode4); 
                request.setAttribute("foto5", encode5); 
                request.setAttribute("foto6", encode6); 
                request.setAttribute("foto7", encode7);     */
    }    
    public BufferedImage rotateImage( BufferedImage inputImage, int grados ){
            int width = inputImage.getWidth();
            int height = inputImage.getHeight();
            BufferedImage returnImage = new BufferedImage( height, width , inputImage.getType()  );
            if (grados==90) {
                for( int x = 0; x < width; x++ ) {
                        for( int y = 0; y < height; y++ ) {
                            returnImage.setRGB(height-y-1, x, inputImage.getRGB(x, y)); // rotate90
                        }
                }
            }else if (grados==180) {
                for( int x = 0; x < width; x++ ) {
                        for( int y = 0; y < height; y++ ) {
                            returnImage.setRGB(width-x-1, height-y-1, inputImage.getRGB(x, y)); //rotate180
                        }
                }
            }else if (grados==270) {
                for( int x = 0; x < width; x++ ) {
                        for( int y = 0; y < height; y++ ) {
                            returnImage.setRGB(y, width-x-1, inputImage.getRGB(x, y)); //rotate270
                        }
                }
                
            }
            return returnImage;
    }
    private BufferedImage createImageFromBytes(byte[] imageData) {
        ByteArrayInputStream bais = new ByteArrayInputStream(imageData);
        try {
            return ImageIO.read(bais);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }    
// Getters & Setters
    public String getCentro(int ptovtaId) {
         ptovta= ptovtaFacadeLocal.find(ptovtaId);
        return ptovta.getCentrocentroId().getDescripcion();
    }    
    public String getRoom(int ptovtaId) {
         ptovta= ptovtaFacadeLocal.find(ptovtaId);
        return ptovta.getRoomroomId().getDescripcion();
    }    
    public String getFloor(int ptovtaId) {
         ptovta= ptovtaFacadeLocal.find(ptovtaId);
        return ptovta.getFloorfloorId().getDescripcion();
    }    
    public String getEstado(int estadoId) {
        estado= estadoFacadeLocal.find(estadoId);
        return estado.getDescripcion();
    }    
    public String getMensaje() {
        return mensaje;
    }
    public void setMensaje(String mensaje) {
        this.mensaje = mensaje;
    }
    public List<datos.incidente.Ticket> getIncidentes() {
        List<datos.incidente.Ticket> incidentes = ticketFacadeLocal.findByptoVtaId(ptoVtaId, limite);
        return incidentes;
    }
    public List<datos.incidente.Ticket> getTickets() {
        List<datos.incidente.Ticket> tickets = ticketFacadeLocal.findAll(limite);
        return tickets;
    }
    public List<datos.incidente.Ticket> getReportados() {
         reportados = ticketFacadeLocal.findByEstado(100, 10000);
        return reportados;
    }
    public List<datos.incidente.Ticket> getProgramados() {
         programados = ticketFacadeLocal.findByEstado(200, limite);
        return programados;
    }
    public List<datos.incidente.Ticket> getPendAutorizar() {
        pendAut = ticketFacadeLocal.findByEstado(400, limite);
        return pendAut;
    }
    public List<datos.incidente.TicketMaterial> getPendCompra() {
        pendCompra = ticketmaterialFacadeLocal.findByEstado("0");
        return pendCompra;
    }
    public List<datos.incidente.Ticket> getAutorizados() {
        if (pod==1 ) {
            autorizados = ticketFacadeLocal.findByEstado(500, limite);
        } else if (pod==5 ) {   
            autorizados = ticketFacadeLocal.findByEstado(200, limite); // finaliza lo programado
        } else  {     
            autorizados = ticketFacadeLocal.findByEstado(900, limite);
        }
    return autorizados;
    }
    public List<datos.incidente.Tipserv> getTipservs() {
        List<datos.incidente.Tipserv> tipservs=  tipservFacadeLocal.findAll();
        return tipservs;
    }
    public List<datos.seguridad.Usuariorol> getUsuarios() {
        List<datos.seguridad.Usuariorol> usuarios= usuariorolFacadeLocal.findByRolId();
        return usuarios;
    }    
    public List<datos.seguridad.Usuario> getResponsables() {
        List<datos.seguridad.Usuario> responsables= usuarioFacadeLocal.findUsuarios("kor");
        return responsables;
    }        
    public List<datos.incidente.Ptovta> getPtovtas() {
        List<datos.incidente.Ptovta> ptovtas=  ptovtaFacadeLocal.findBreve();
        return ptovtas;
    }
     public List<datos.incidente.Categoria> getCategorias() {
        List<datos.incidente.Categoria> categorias = categoriaFacadeLocal.findAll();
        return categorias;
    }
     public List<datos.incidente.Categoria> getCategorias_reporte() {
        List<datos.incidente.Categoria> categorias_reporte = categoriaFacadeLocal.findAll_reporte();
        return categorias_reporte;
    }
     public List<datos.incidente.TicketMaterial> getMateriales(Integer ticketId) {
        List<datos.incidente.TicketMaterial> materiales = ticketmaterialFacadeLocal.findMaterial(ticketId);
        return materiales;
    }
     public List<datos.incidente.TicketActividad> getActividades(Integer ticketId) {
        List<datos.incidente.TicketActividad> actividades = ticketactividadFacadeLocal.findActividad(ticketId);
        return actividades;
    }
     public List<datos.incidente.TicketMaterial> getMaterialesPendientes(Integer ticketId) {
        List<datos.incidente.TicketMaterial> materialesPendientes = ticketmaterialFacadeLocal.findMaterialPendiente(ticketId);
        return materialesPendientes;
    }
     public List<datos.incidente.TicketEstado> TicketEstado(Integer ticketId) {
        List<datos.incidente.TicketEstado> ticketestados = ticketestadoFacadeLocal.listaEstado(ticketId);
        return ticketestados;
    }
    public datos.incidente.Ticket getTicket() {
        return ticket;
    }
    public void setTicket(datos.incidente.Ticket ticket) {
        this.ticket = ticket;
    }
    public String getNombreCategoria(int categoriaId) {
        String desc;
        try {            
            categoria= categoriaFacadeLocal.find(categoriaId);
            desc=categoria.getDescripcion();
        } catch (Exception ex) {
            desc="";
        }
        return desc;
    }    
    public String getNombreClase(int claseId) {
        String descripcion;
        try {            
            clase= claseFacadeLocal.find(claseId);
            descripcion=clase.getDescripcion();
        } catch (Exception ex) {
            descripcion="";
        }
        return descripcion;
    }    
    public String getNombreUser(Integer userId) {
        String nombre;
        try {            
            Usuario user = usuarioFacadeLocal.find(userId);
            nombre=user.getNombres()+" "+user.getApellidoPaterno();
        } catch (Exception ex) {
            nombre=null;
        }
        return nombre;
    }    
    public String getNombreIncidencia(int incidenciaId) {
        String descripcion;
        try {            
            incidencia= incidenciaFacadeLocal.find(incidenciaId);
            descripcion=incidencia.getDescripcion();
        } catch (Exception ex) {
            descripcion="";
        }
        return descripcion;
    }    
    public int getPtoVtaId() {
        return ptoVtaId;
    }
    public void setPtoVtaId(int ptoVtaId) {
        this.ptoVtaId = ptoVtaId;
    }
    public String getModo() {
        return modo;
    }
    public void setModo(String modo) {
        this.modo = modo;
    }
    public String getSiguiente() {
        return siguiente;
    }
    public void setSiguiente(String siguiente) {
        this.siguiente = siguiente;
    }
    public Integer getPod() {
        return pod;
    }
    public void setPod(Integer pod) {
        this.pod = pod;
    }
    public String getEmpresa() {
        return empresa;
    }
    public void setEmpresa(String empresa) {
        this.empresa = empresa;
    }
    public List<Ticket> getTodos() {
        todos=ticketFacadeLocal.findAll(limite);
        return todos;
    }
    public void setTodos(List<Ticket> todos) {
        this.todos = todos;
    }
    public boolean isTodo() {
        return todo;
    }
    public void setTodo(boolean todo) {
        this.todo = todo;
    }
    public static InputStream resize(InputStream isr , int newW, int newH) throws IOException {
        BufferedImage bufferedImage = ImageIO.read(isr);                
        int w = bufferedImage.getWidth();
        int h = bufferedImage.getHeight();
        BufferedImage imagenRedimensionada = new BufferedImage(newW, newH, bufferedImage.getType());       
        Graphics2D g = imagenRedimensionada.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        g.drawImage(bufferedImage, 0, 0, newW, newH, 0, 0, w, h, null);
        g.dispose();
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        ImageIO.write(bufferedImage, "jpg", bos);
        InputStream is = new ByteArrayInputStream(bos.toByteArray());
        return is;
    }    
    public datos.incidente.Ptovta getPtovta() {
        return ptovta;
    }
    public void setPtovta(datos.incidente.Ptovta ptovta) {
        this.ptovta = ptovta;
    }
    public String getCorta(int ptoVtaId) {
        corta= ptovtaFacadeLocal.findById(ptoVtaId).getCorta();
        return corta;
    }
    public String getLarga(int ptoVtaId) {
        String descripcion = ptovtaFacadeLocal.findById(ptoVtaId).getDescripcion();
        return descripcion;
    }
    public void setCorta(String corta) {
        this.corta = corta;
    }
    public Integer getUltimo() {
        int ultimo=ticketFacadeLocal.ultimo();
        return ultimo;
    }
    public void setUltimo(Integer ultimo) {
        this.ultimo = ultimo;
    }
    public Boolean getGaleria() {
        return galeria;
    }
    public void setGaleria(Boolean galeria) {
        this.galeria = galeria;
    }
    public Incidencia getIncidencia() {
        return incidencia;
    }
    public void setIncidencia(Incidencia incidencia) {
        this.incidencia = incidencia;
    }
    public List<Object[]> getLista() {
        lista = ListaIncidenteLocal.listaReportados();
        return lista;
    }
    public List<Object[]> getProgramar() {
        programar= ListaIncidenteLocal.listaProgramar();
    return programar;
    }
    public List<Object[]> getConsultar() {
        consultar= ListaIncidenteLocal.listaConsultar();
        return consultar;
    }
    public List<Object[]> getFinalizar() {
        finalizar = ListaIncidenteLocal.listaFinalizar();
        return finalizar;
    }
    public List<Object[]> getAnular() {
        anular= ListaIncidenteLocal.listaAnular();
        return anular;
    }
    public List<Object[]> getAtender() {
        atender = ListaIncidenteLocal.listaAtender();
        return atender;
    }
    public List<Object[]> getAtenderAndroid() {
        atenderAndroid = ListaIncidenteLocal.listaAtenderAndroid(ptoVtaId);
        return atenderAndroid;
    }
    public String getTitulo() {
        return titulo;
    }
    public List<Object[]> getDiagnosticados() {
        diagnosticados = ListaIncidenteLocal.listaDiagnosticados();
        return diagnosticados;        
    }
    public List<Object[]> getAtendidos() {
        atendidos = ListaIncidenteLocal.listaAtendidos();
        return atendidos;
    }    
    public String getCod() {
        return cod;
    }
    public void setCod(String cod) {
        this.cod = cod;
    }
    public List<Imagenes> getFotos() {
        return fotos;
    }
    public List<Imagenes> getFotos_antes(Integer ticketid) {
                fotos_antes = imagenesFacadeLocal.findByCod(ticketid,1);
        return fotos_antes;
    }
    public List<Imagenes> getFotos_despues(Integer ticketid) {
                fotos_despues = imagenesFacadeLocal.findByCod(ticketid,2);
        return fotos_despues;
    }
    public String getModulo() {
        return modulo;
    }
    public void setModulo(String modulo) {
        this.modulo = modulo;
    }
    public List<Object[]> getExportaXLS() {
         exportaXLS = ListaIncidenteLocal.exportarXLS();
        return exportaXLS;
    }
    public List<Object[]> getExportaMaterialXLS() {
         exportaMaterialXLS = ListaIncidenteLocal.exportarMaterialXLS();
        return exportaMaterialXLS;
    }
    public Date getMaxFecAtn(int ticketid) {
        maxFecAtn = ticketactividadFacadeLocal.maxFecAtn(ticketid);
        return maxFecAtn;
    }
    public List getParaComprar() {
        paraComprar = ticketactividadFacadeLocal.paraComprar();
        return paraComprar;
    }    
    public List<Estado> getEstados() {
        estados = estadoFacadeLocal.findAll();
        return estados;
    }
    public List<TicketActividad> getRecepcionAndroid() {
        recepcionAndroid = ticketactividadFacadeLocal.listaRecepcionAndroid(ptoVtaId);        
        return recepcionAndroid;    
    }
}
