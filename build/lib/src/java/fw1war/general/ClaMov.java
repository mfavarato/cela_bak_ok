/* 
    Documento  : ClaMOv
    Clase      : fw1war.mantenimiento.ClaMOv
    Variable   : v
    Items      : vs
    URL        : editaV.jsp
    Id         : vId
    Created on : 21/10/2013, 08:50:18 PM
    Author     : Mario 
*/ 
package fw1war.general;

import datos.general.T_CLAMOVFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class ClaMov {
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_CLAMOVFacadeLocal t_clamovFacadeLocal = conexion.lookupT_CLAMOVFacadeLocal();
    //Entity
    private datos.general.T_CLAMOV t_clamov ;
    private List<datos.general.T_CLAMOV> t_clamovs; 

    //otros
    private String modo = null;
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");

    public ClaMov() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                t_clamov = new datos.general.T_CLAMOV();
                modo = "Nuevo";
            } else {
                t_clamov = t_clamovFacadeLocal.find(cod);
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
            t_clamov.setClaMov(request.getParameter("txt_clamov_codigo"));
            t_clamov.setNomClaMov(request.getParameter("txt_clamov_nombre"));
            t_clamov.setTipClaMov(request.getParameter("txt_clamov_tipo"));
            t_clamov.setCorClaMov(Integer.parseInt(request.getParameter("txt_clamov_correlativo")));
            
            if (t_clamov.getClaMov()== null || t_clamov.getClaMov().equals("")) {
                t_clamovFacadeLocal.create(t_clamov);
                siguientePagina = "listaClaMov.jsp?resultadoEditar=1";
            } else {
                t_clamovFacadeLocal.edit(t_clamov);
                siguientePagina = "listaClaMov.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.general.T_CLAMOV t_clamovBorrar = t_clamovFacadeLocal.find(cod);
            if (t_clamovBorrar != null && t_clamovBorrar.getClaMov()!= null && !t_clamovBorrar.getClaMov().equals("")) {
                t_clamovFacadeLocal.remove(t_clamov);
                request.setAttribute("mensaje", "El Tipo de documento fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public List<datos.general.T_CLAMOV> getT_clamovs() {
        List<datos.general.T_CLAMOV> t_clamovs = t_clamovFacadeLocal.findAll();

        return t_clamovs;
    }

    public void setT_clamovs(List<datos.general.T_CLAMOV> t_clamovs) {
        this.t_clamovs = t_clamovs;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }

    public datos.general.T_CLAMOV getT_clamov() {
        return t_clamov;
    }

    public void setT_clamov(datos.general.T_CLAMOV t_clamov) {
        this.t_clamov = t_clamov;
    }

}
