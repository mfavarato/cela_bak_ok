/* 
    Documento  : Periodo
    Clase      : fw1war.mantenimiento.Periodo
    Variable   : v
    Items      : vs
    URL        : editaV.jsp
    Id         : vId
    Created on : 20/10/2013, 08:32:58 PM
    Author     : Mario 
*/ 
package fw1war.general;

import datos.general.PeriodoFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Periodo {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    PeriodoFacadeLocal periodoFacadeLocal = conexion.lookupPeriodoFacadeLocal();
    //Entity
    private datos.general.Periodo t_periodo ;
    private List<datos.general.Periodo> t_periodos; 
    private List<datos.general.Periodo> periodos; 
    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    public Periodo() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            System.out.println("cod  "+cod);
            if (cod == null) {
                t_periodo = new datos.general.Periodo();
                modo = "Nuevo";
            } else {
                t_periodo = periodoFacadeLocal.find(cod);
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
            t_periodo.setPeriodoId(request.getParameter("txt_periodo_codigo"));
            t_periodo.setDesde(sdf.parse(request.getParameter("dat_periodo_desde")));
            t_periodo.setHasta(sdf.parse(request.getParameter("dat_periodo_hasta")));
            t_periodo.setEstado(Integer.parseInt(request.getParameter("int_periodo_estado")));
            if (t_periodo.getPeriodoId()== null || t_periodo.getPeriodoId().equals("")) {
                periodoFacadeLocal.create(t_periodo);
                siguientePagina = "listaPeriodo.jsp?resultadoEditar=1";
            } else {
                periodoFacadeLocal.edit(t_periodo);
                siguientePagina = "listaPeriodo.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.general.Periodo t_periodoBorrar = periodoFacadeLocal.find(cod);
            if (t_periodoBorrar != null && t_periodoBorrar.getPeriodoId()!= null && !t_periodoBorrar.getPeriodoId().equals("")) {
                periodoFacadeLocal.remove(t_periodoBorrar);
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

    public datos.general.Periodo getT_periodo() {
        return t_periodo;
    }

    public void setT_periodo(datos.general.Periodo t_periodo) {
        this.t_periodo = t_periodo;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }

    public List<datos.general.Periodo> getT_periodos() {
        t_periodos = periodoFacadeLocal.findAbierto(); // SOLO ABIERTOS
        return t_periodos;
    }

    public void setT_periodos(List<datos.general.Periodo> t_periodos) {
        this.t_periodos = t_periodos;
    }

    public List<datos.general.Periodo> getPeriodos() {
        periodos = periodoFacadeLocal.findAll(); // TODOS
        return periodos;
    }

    public void setPeriodos(List<datos.general.Periodo> periodos) {
        this.periodos = periodos;
    }
    
}
