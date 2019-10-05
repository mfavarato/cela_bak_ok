/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.incidente.PlanCabFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Plan {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    PlanCabFacadeLocal planCabFacadeLocal = conexion.lookupPlanCabFacadeLocal();
    //Entity
    private datos.incidente.PlanCab plancab ;
    private List<datos.incidente.PlanCab> plancabs; 
    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    public Plan() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                plancab = new datos.incidente.PlanCab();
                modo = "Nuevo";
            } else {
                plancab = planCabFacadeLocal.find(Integer.parseInt(cod));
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
            //plancab.setDescripcion(request.getParameter("txt_plancab_descripcion"));
            if (plancab.getPlanid()== null || plancab.getPlanid().equals("")) {
                planCabFacadeLocal.create(plancab);
                siguientePagina = "listaPlanCab.jsp?resultadoEditar=1";
            } else {
                planCabFacadeLocal.edit(plancab);
                siguientePagina = "listaPlanCab.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.incidente.PlanCab plancabBorrar = planCabFacadeLocal.find(cod);
            if (plancabBorrar != null && plancabBorrar.getPlanid()!= null && !plancabBorrar.getPlanid().equals("")) {
                planCabFacadeLocal.remove(plancabBorrar);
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

    public datos.incidente.PlanCab getT_plancab() {
        return plancab;
    }

    public void setT_plancab(datos.incidente.PlanCab plancab) {
        this.plancab = plancab;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }


    public void setT_plancabs(List<datos.incidente.PlanCab> plancabs) {
        this.plancabs = plancabs;
    }

    public List<datos.incidente.PlanCab> getPlanCabs() {
        plancabs = planCabFacadeLocal.findAll(); // TODOS
        return plancabs;
    }

    public void setPlanCabs(List<datos.incidente.PlanCab> plancabs) {
        this.plancabs = plancabs;
    }
    
}
