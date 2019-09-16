/* 
    Documento  : TipMov
    Clase      : fw1war.mantenimiento.TipMov
    Variable   : v
    Items      : vs
    URL        : editaV.jsp
    Id         : vId
    Created on : 20/10/2013, 08:32:58 PM
    Author     : Mario 
*/ 
package fw1war.general;

import datos.general.T_TIPMOVFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class TipMov {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_TIPMOVFacadeLocal t_tipmovFacadeLocal = conexion.lookupT_TIPMOVFacadeLocal();
    //Entity
    private datos.general.T_TIPMOV t_tipmov ;
    private List<datos.general.T_TIPMOV> t_tipmovs; 
    //otros
    private String modo = null;
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");

    public TipMov() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            System.out.println("cod  "+cod);
            if (cod == null) {
                t_tipmov = new datos.general.T_TIPMOV();
                modo = "Nuevo";
            } else {
                t_tipmov = t_tipmovFacadeLocal.find(cod);
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el registro" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            t_tipmov.setTipMov(request.getParameter("txt_tipmov_codigo"));
            t_tipmov.setNomTipMov(request.getParameter("txt_tipmov_nombre"));
            t_tipmov.setClaMov(request.getParameter("txt_tipmov_clase"));
            if (t_tipmov.getTipMov()== null || t_tipmov.getTipMov().equals("")) {
                t_tipmovFacadeLocal.create(t_tipmov);
                siguientePagina = "listaTipMov.jsp?resultadoEditar=1";
            } else {
                t_tipmovFacadeLocal.edit(t_tipmov);
                siguientePagina = "listaTipMov.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.general.T_TIPMOV t_tipmovBorrar = t_tipmovFacadeLocal.find(cod);
            if (t_tipmovBorrar != null && t_tipmovBorrar.getTipMov()!= null && !t_tipmovBorrar.getTipMov().equals("")) {
                t_tipmovFacadeLocal.remove(t_tipmovBorrar);
                request.setAttribute("mensaje", "El tipo de documento fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }

    public datos.general.T_TIPMOV getT_tipmov() {
        return t_tipmov;
    }

    public void setT_tipmov(datos.general.T_TIPMOV t_tipmov) {
        this.t_tipmov = t_tipmov;
    }

    public List<datos.general.T_TIPMOV> getT_tipmovs() {
        List<datos.general.T_TIPMOV> t_tipmovs = t_tipmovFacadeLocal.findAll();
        return t_tipmovs;
    }

    public void setT_tipmovs(List<datos.general.T_TIPMOV> t_tipmovs) {
        this.t_tipmovs = t_tipmovs;
    }
    public String getDescripcionTipo(String tipMov) {     
        String nomTipMov = t_tipmovFacadeLocal.findBytipMov(tipMov); 
        return nomTipMov ;
    }

}
