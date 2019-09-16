/* 
    Documento  : TipPro
    Clase      : fw1war.mantenimiento.TipPro
    Variable   : v
    Items      : vs
    URL        : editaV.jsp
    Id         : vId
    Created on : 20/10/2013, 08:32:58 PM
    Author     : Mario 
*/ 
package fw1war.existencias;

import datos.existencias.T_TIPPROFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class TipPro {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_TIPPROFacadeLocal t_tipproFacadeLocal = conexion.lookupT_TIPPROFacadeLocal();
    //Entity
    private datos.existencias.T_TIPPRO t_tippro ;
    private List<datos.existencias.T_TIPPRO> t_tippros; 
    //otros
    private String modo = null;
    public static String ciaName = Login.ciaName;

    public TipPro() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                t_tippro = new datos.existencias.T_TIPPRO();
                modo = "Nuevo";
            } else {
                t_tippro = t_tipproFacadeLocal.find(cod);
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
            
            //t_tippro.setTipPro(cod);
            t_tippro.setNomTipPro(request.getParameter("txt_tippro_nom"));
            t_tippro.setAbrTipPro(request.getParameter("txt_tippro_corto"));
            
            t_tippro.setClasepro(request.getParameter("txt_tippro_clase"));           
            t_tippro.setCtactb(request.getParameter("txt_tippro_cuenta"));
            t_tippro.setTipexiSUNAT(request.getParameter("txt_tippro_sunat"));
            t_tippro.setEstado(request.getParameter("txt_tippro_estado"));
            
            
            if (t_tippro.getTipPro()== null || t_tippro.getTipPro().equals("")) {
                t_tippro.setTipPro(t_tipproFacadeLocal.auto_cod());                
                t_tipproFacadeLocal.create(t_tippro);
                siguientePagina = "listaTipPro.jsp?resultadoEditar=1";
            } else {
                t_tipproFacadeLocal.edit(t_tippro);
                siguientePagina = "listaTipPro.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.existencias.T_TIPPRO t_tipproBorrar = t_tipproFacadeLocal.find("cod");
            if (t_tipproBorrar != null && t_tipproBorrar.getTipPro()!= null && !t_tipproBorrar.getTipPro().equals("")) {
                t_tipproFacadeLocal.remove(t_tipproBorrar);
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

    public datos.existencias.T_TIPPRO getT_tippro() {
        return t_tippro;
    }

    public void setT_tippro(datos.existencias.T_TIPPRO t_tippro) {
        this.t_tippro = t_tippro;
    }

    public List<datos.existencias.T_TIPPRO> getT_tippros() {
        List<datos.existencias.T_TIPPRO> t_tippros = t_tipproFacadeLocal.findAll();
        return t_tippros;
    }

    public void setT_tippros(List<datos.existencias.T_TIPPRO> t_tippros) {
        this.t_tippros = t_tippros;
    }

}
