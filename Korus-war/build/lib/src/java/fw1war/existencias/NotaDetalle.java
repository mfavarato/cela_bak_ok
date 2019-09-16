/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.existencias;
import datos.existencias.T_MAEPRO;
import datos.existencias.T_MOVEXIFacadeLocal;
import datos.existencias.T_NOTDET;
import datos.existencias.T_NOTDETFacadeLocal;
import datos.existencias.T_NOTDETPK;
import fw1war.seguridad.Login;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.util.List;

public class NotaDetalle {
    Conexion conexion = new Conexion();
    //Facades para conexion
    
    T_MOVEXIFacadeLocal t_movexiFacadeLocal = conexion.lookupT_MOVEXIFacadeLocal();
    T_NOTDETFacadeLocal t_notdetFacadeLocal = conexion.lookupT_NOTDETFacadeLocal();
    //Entity
    private String modo;    
    private T_MAEPRO nomPro;
    //private T_TABSEC secuencia;
    private T_NOTDET notaDet;
    private String alm;
    private String cla;
    private String num;
    private String sec;
    private List<T_NOTDET> notaDets;
    private int nSec;
    private String siguientePagina;

    public static String ciaName = Login.ciaName;

    public NotaDetalle() {
    }
        public void cargaEditarDetalle(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        //Parametros
        alm = request.getParameter("codAlm");
        cla = request.getParameter("codCla");
        num = request.getParameter("codNum");
        sec = request.getParameter("codSec");
        try {
            if (sec == null) {
                notaDet = new T_NOTDET();
                modo = "Nuevo";
            } else {                
                notaDet = t_notdetFacadeLocal.findDet(alm,cla,Integer.parseInt(num),Integer.parseInt(sec));
                modo = "Editar";
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    public void procesaEditarDetalle(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
                //Atributos Simple                
                notaDet.setCodPro(request.getParameter("cmb_producto"));
                notaDet.setCanEnt(Double.parseDouble("det_cantidad"));
                notaDet.setCanEntCons(Double.parseDouble("det_cantidad_cons"));
                if (sec == null ) {
                    sec = "1";
                    notaDet.setT_NOTDETPK(new T_NOTDETPK(alm, cla , Integer.parseInt(num), Integer.parseInt(sec)));
                    t_notdetFacadeLocal.create(notaDet);
                    siguientePagina = "listaNotaAlmacen.jsp?resultadoEditar=1";
                } else {
                    t_notdetFacadeLocal.edit(notaDet);
                    siguientePagina = "listaNotaAlmacen.jsp?resultadoEditar=2";
                }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible asignar el correlativo, revise la tabla gen_clamov" );
        }
    }

    public void procesaBorrarDetalle(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        //Parametros
        String cod = request.getParameter("cod");
        int num = Integer.parseInt(cod);               
        String alm = request.getParameter("alm");
        String cla = request.getParameter("cla");        
    }    //Getters and Setters

    
    public String getModo() {
        return modo;
    }

    public List getNotaDets(String codAlm, String codCla,Integer numero) {
        List<T_NOTDET> notaDets = t_notdetFacadeLocal.findAll(codAlm, codCla, numero );
        return notaDets;
    }
    public List getMovimientos() {
        List<T_NOTDET> notaDets = t_notdetFacadeLocal.findAllMovimientos();
        return notaDets;
    }

    public T_NOTDET getNotaDet() {
        return notaDet;
    }

    public void setNotaDet(T_NOTDET notaDet) {
        this.notaDet = notaDet;
    }


    public void setNotaDets(List<T_NOTDET> notaDets) {
        this.notaDets = notaDets;
    }

}
