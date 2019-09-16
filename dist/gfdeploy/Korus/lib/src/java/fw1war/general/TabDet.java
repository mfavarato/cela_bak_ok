/* 
    Documento  : TabDet
    Clase      : fw1war.mantenimiento.TabDet
    Variable   : v
    Items      : vs
    URL        : editaV.jsp
    Id         : vId
    Created on : 20/10/2013, 08:32:58 PM
    Author     : Mario 
*/ 
package fw1war.general;

import datos.general.T_TABDETFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class TabDet {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_TABDETFacadeLocal t_tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    //Entity
    private datos.general.T_TABDET t_tabdet ;
    private List<datos.general.T_TABDET> t_tabdets; 
    //otros
    private String modo = null;
    private String cod;
    private String det;
    private String codespe;
    public TabDet() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            cod = request.getParameter("cod");
            if (cod == null) {
                t_tabdet = new datos.general.T_TABDET();
                modo = "Nuevo";
            } else {
                t_tabdet = t_tabdetFacadeLocal.find(Integer.parseInt(cod));
                modo = "Modificar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el registro" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            t_tabdet.setCodtab(request.getParameter("txt_tabdet_tabla"));
            t_tabdet.setCodespe(request.getParameter("txt_tabdet_codigo"));
            t_tabdet.setValor(request.getParameter("txt_tabdet_valor"));
            t_tabdet.setFuncion(request.getParameter("txt_tabdet_funcion"));
            
            if (cod== null ) {
                t_tabdetFacadeLocal.create(t_tabdet);
                siguientePagina = "listaTabDet.jsp?resultadoEditar=1";
            } else {
                t_tabdetFacadeLocal.edit(t_tabdet);
                siguientePagina = "listaTabDet.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "NO ESTA PERMITIDO CAMBIAR EL CODGO ESPECIFICO " );
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.general.T_TABDET t_tabdetBorrar = t_tabdetFacadeLocal.find("cod");
      //      if (t_tabdetBorrar != null && t_tabdetBorrar.getTabDet()!= null && !t_tabdetBorrar.getTabDet().equals("")) {
      //          t_tabdetFacadeLocal.remove(t_tabdetBorrar);
      //          request.setAttribute("mensaje", "El tipo de documento fue eliminado");
      //      }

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

    public List<datos.general.T_TABDET> getT_tabdets() {        
    t_tabdets = t_tabdetFacadeLocal.findAll();
        return t_tabdets;
    }
    public List getFilas(String tabla ) {
        List<datos.general.T_TABDET> filas = t_tabdetFacadeLocal.findFilas(tabla);
        return filas;
    }

    public void setT_tabdets(List<datos.general.T_TABDET> t_tabdets) {
        this.t_tabdets = t_tabdets;
    }

    public datos.general.T_TABDET getT_tabdet() {
        return t_tabdet;
    }

    public void setT_tabdet(datos.general.T_TABDET t_tabdet) {
        this.t_tabdet = t_tabdet;
    }
    public String getValor(Integer id) {
        String valor=  t_tabdetFacadeLocal.findValorById(id);
        return valor;
    }

    public String getCodespe(String codespe) {
        String valor=  t_tabdetFacadeLocal.findCodespe(codespe);        
        return valor;
    }

    public void setCodespe(String codespe) {
        this.codespe = codespe;
    }
    
    
}
