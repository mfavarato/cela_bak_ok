/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.seguridad;

import datos.general.Empresa;
import datos.general.EmpresaFacadeLocal;
import datos.incidente.PtovtaFacadeLocal;
import datos.seguridad.Usuario;
import datos.seguridad.UsuarioFacadeLocal;
import fw1war.utiles.Conexion;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import fw1war.utiles.Utiles;
import java.io.Serializable;
import javax.enterprise.context.SessionScoped;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
/**
 *
 * @author Mario
 */
@SessionScoped
public class Login implements Serializable {    
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    EmpresaFacadeLocal empresaFacadeLocal = conexion.lookupEmpresaFacadeLocal();
    PtovtaFacadeLocal ptovtaFacadeLocal = conexion.lookupPtovtaFacadeLocal();      
   
    private Usuario usuario;
    private Integer usuarioID;
    private String user;
    private String estado;
    private String hostname;
    private int empresaId;
    private static Empresa empresa;
    private static Object breve;
    public static String ciaName;
    private Integer  ptoVtaId = 0;
    private Integer  limite = 0;
    private Integer  nivel = 0;
    
    public void procesaLogin(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            session=request.getSession(); 
            empresaId = 1;
            //empresaId = Integer.parseInt(request.getParameter("cmb_usuario_empresa"));
            empresa = empresaFacadeLocal.findById(empresaId);
            usuario = usuarioFacadeLocal.findByUsuarioClave(request.getParameter("txt_usuario"), request.getParameter("txt_clave"));
            hostname= empresa.getHost();
            limite=empresa.getLimite();
            
            if (usuario != null ) {
                usuarioID =   usuario.getUsuarioId();
                user  = usuario.getUsuario();
                nivel= usuario.getNivel();
                estado = empresa.getEstado(); // 0=con flujo  1=sin flujo                
                ciaName=empresa.getNombre();
                breve=empresa.getBreve();
                guardaSession(usuarioID, session);  
                response.sendRedirect("home.jsp");
            }
        } catch (Exception ex) {
            System.out.println("ERROR2....." +ex);
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
        request.setAttribute("mensaje", "Usuario y/o Clave inválidos.");
    }
    public void loginAndroid(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            session=request.getSession(); 
            empresaId = 1; // cela
            empresa = empresaFacadeLocal.findById(empresaId);
            usuario = usuarioFacadeLocal.findByUsuarioClave(request.getParameter("txt_usuario"), request.getParameter("txt_clave"));
            hostname= empresa.getDireccion();
            if (usuario != null  ) {
                usuarioID =   usuario.getUsuarioId(); // 1
                user  = usuario.getUsuario(); // mfavarato
                nivel= usuario.getNivel();
                estado = empresa.getEstado(); // 0=con flujo  1=sin flujo                
                ciaName=empresa.getNombre();
                breve=empresa.getBreve();
                guardaSession(usuarioID, session);  
                //request.setAttribute("ptoVtaId", ptoVtaId);                
                //response.sendRedirect("listaTicket.jsp");
                //request.getRequestDispatcher("ubicacion.jsp").forward(request, response);
                response.sendRedirect("ubicacion.jsp");
                
            }
        } catch (Exception ex) {
            System.out.println("ERROR2....." +ex);
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
        request.setAttribute("mensaje", "Usuario y/o Clave inválidos.");
        
    }
    public void ubicacion(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            session=request.getSession(); 
            int centro = Integer.parseInt(request.getParameter("cmb_centro"));
            int room  = Integer.parseInt(request.getParameter("cmb_room"));
            int floor = Integer.parseInt(request.getParameter("cmb_floor"));
            ptoVtaId = ptovtaFacadeLocal.findPoS(centro,room,floor).getPtoVtaId();
            session.setAttribute("ptoVtaId", ptoVtaId);        
            session.setAttribute("centroId", centro);        
            //request.getRequestDispatcher("listaTicket.jsp").forward(request, response);
            response.sendRedirect("listaTicket.jsp?ptoVtaId="+ptoVtaId);
        } catch (Exception ex) {
            System.out.println("ERROR2....." +ex);
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
        request.setAttribute("mensaje", "Ubicacion  y/o Clave inválidos.");
        
    }
    public void guardaSession(int UsuarioId, HttpSession session) {
        Usuario usuario = usuarioFacadeLocal.find(UsuarioId);
        // INICIA SESION
        session.setAttribute("usuarioId", usuario.getUsuarioId());
        session.setAttribute("usuario", usuario.getNombres()+" "+usuario.getApellidoPaterno());
        session.setAttribute("user", usuario.getUsuario());
        session.setAttribute("ciaName", ciaName);
        session.setAttribute("breve", breve);
        session.setAttribute("hostname", hostname);
        session.setAttribute("estado", estado);        
        //session.setAttribute("ptoVtaId", ptoVtaId);            
        session.setAttribute("limite", limite);            
        session.setAttribute("nivel", nivel);            
    }
    public Usuario getUsuario() {
        return usuario;
    }
    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }
    public Integer getUsuarioID() {
        return usuarioID;
    }
    public void setUsuarioID(Integer usuarioID) {
        this.usuarioID = usuarioID;
    }

    public String getUser() {        
        return usuario.getUsuario();
    }

    public void setUser(String user) {
        this.user = user;
    }


    public String getHostname() {
        return hostname;
    }

    public void setHostname(String hostname) {
        this.hostname = hostname;
    }
    public static String getCiaName() {
        return ciaName;
    }

    public static void setCiaName(String aCiaName) {
        ciaName = aCiaName;
    }

    public static Object getBreve() {
        return breve;
    }    

    public Integer getLimite() {
        return limite;
    }

    public void setLimite(Integer limite) {
        this.limite = limite;
    }
}
