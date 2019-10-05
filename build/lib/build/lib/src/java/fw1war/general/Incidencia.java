/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.incidente.IncidenciaFacadeLocal;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author user
 */
public class Incidencia {
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    IncidenciaFacadeLocal incidenciaFacadeLocal = conexion.lookupIncidenciaFacadeLocal();
    //Entity
    private datos.incidente.Incidencia incidencia ;
    private List<datos.incidente.Incidencia> incidencias; 
    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    public Incidencia() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                incidencia = new datos.incidente.Incidencia();
                modo = "Nuevo";
            } else {
                incidencia = incidenciaFacadeLocal.find(Integer.parseInt(cod));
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
            incidencia.setCategoriaId(new datos.incidente.Categoria(Integer.parseInt(request.getParameter("cmb_categoria"))));
            incidencia.setDescripcion(request.getParameter("txt_incidencia_descripcion"));
            
            if (incidencia.getIncidenciaId()== null || incidencia.getIncidenciaId().equals("")) {
                incidenciaFacadeLocal.create(incidencia);
                siguientePagina = "listaIncidencia.jsp?resultadoEditar=1";
            } else {
                incidenciaFacadeLocal.edit(incidencia);
                siguientePagina = "listaIncidencia.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.incidente.Incidencia incidenciaBorrar = incidenciaFacadeLocal.find(cod);
            if (incidenciaBorrar != null && incidenciaBorrar.getIncidenciaId()!= null && !incidenciaBorrar.getIncidenciaId().equals("")) {
                incidenciaFacadeLocal.remove(incidenciaBorrar);
                request.setAttribute("mensaje", "El tipo de documento fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public List<datos.incidente.Incidencia> getIncidencias() {
        incidencias= incidenciaFacadeLocal.findAll();
        return incidencias;
    }

    public void setIncidencias(List<datos.incidente.Incidencia> incidencias) {
        this.incidencias = incidencias;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }

    public datos.incidente.Incidencia getIncidencia() {
        return incidencia;
    }

    public void setIncidencia(datos.incidente.Incidencia incidencia) {
        this.incidencia = incidencia;
    }
    
}
