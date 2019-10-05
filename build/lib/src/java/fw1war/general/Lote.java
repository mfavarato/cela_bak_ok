/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.incidente.LotecabFacadeLocal;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Lote {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    LotecabFacadeLocal lotecabFacadeLocal = conexion.lookupLotecabFacadeLocal();
    //Entity
    private datos.incidente.Lotecab lotecab ;
    private List<datos.incidente.Lotecab> lotecabs; 
    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    public Lote() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                lotecab = new datos.incidente.Lotecab();
                modo = "Nuevo";
            } else {
                lotecab = lotecabFacadeLocal.find(Integer.parseInt(cod));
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
            lotecab.setDescripcion(request.getParameter("txt_lotecab_descripcion"));
            
            if (lotecab.getLoteId()== null || lotecab.getLoteId().equals("")) {
                lotecabFacadeLocal.create(lotecab);
                siguientePagina = "listaLoteCab.jsp?resultadoEditar=1";
            } else {
                lotecabFacadeLocal.edit(lotecab);
                siguientePagina = "listaLoteCab.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.incidente.Lotecab lotecabBorrar = lotecabFacadeLocal.find(cod);
            if (lotecabBorrar != null && lotecabBorrar.getLoteId()!= null && !lotecabBorrar.getLoteId().equals("")) {
                lotecabFacadeLocal.remove(lotecabBorrar);
                request.setAttribute("mensaje", "El tipo de documento fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public SimpleDateFormat getSdf() {
        return sdf;
    }

    public void setSdf(SimpleDateFormat sdf) {
        this.sdf = sdf;
    }

    public datos.incidente.Lotecab getT_lotecab() {
        return lotecab;
    }

    public void setT_lotecab(datos.incidente.Lotecab lotecab) {
        this.lotecab = lotecab;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }

    public List<datos.incidente.Lotecab> getLotecabs() {
        lotecabFacadeLocal.findAll();
        return lotecabs;
    }

    public void setLotecabs(List<datos.incidente.Lotecab> lotecabs) {
        this.lotecabs = lotecabs;
    }
}
