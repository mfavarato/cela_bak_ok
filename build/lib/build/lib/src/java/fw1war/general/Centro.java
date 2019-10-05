/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.incidente.CentroFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Centro {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    CentroFacadeLocal centroFacadeLocal = conexion.lookupCentroFacadeLocal();
    //Entity
    private datos.incidente.Centro centro ;
    private List<datos.incidente.Centro> centros; 
    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    public static String ciaName = Login.ciaName;

    public Centro() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                centro = new datos.incidente.Centro();
                modo = "Nuevo";
            } else {
                centro = centroFacadeLocal.find(Integer.parseInt(cod));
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
            centro.setCodigo(request.getParameter("txt_centro_codigo"));
            centro.setDescripcion(request.getParameter("txt_centro_descripcion"));
            centro.setDireccion(request.getParameter("txt_centro_direccion"));
            centro.setContactoId1(Integer.parseInt(request.getParameter("cmb_contacto")));
            centro.setLatitud(Float.parseFloat(request.getParameter("txt_centro_latitud")));
            centro.setLongitud(Float.parseFloat(request.getParameter("txt_centro_longitud")));
            if (centro.getCentroId()== null || centro.getCentroId().equals("")) {
                centroFacadeLocal.create(centro);
                siguientePagina = "listaCentro.jsp?resultadoEditar=1";
            } else {
                centroFacadeLocal.edit(centro);
                siguientePagina = "listaCentro.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.incidente.Centro centroBorrar = centroFacadeLocal.find(cod);
            if (centroBorrar != null && centroBorrar.getCentroId()!= null && !centroBorrar.getCentroId().equals("")) {
                centroFacadeLocal.remove(centroBorrar);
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

    public datos.incidente.Centro getT_centro() {
        return centro;
    }

    public void setT_centro(datos.incidente.Centro centro) {
        this.centro = centro;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }


    public void setT_centros(List<datos.incidente.Centro> centros) {
        this.centros = centros;
    }

    public List<datos.incidente.Centro> getCentros() {
        
        centros = centroFacadeLocal.findAll(); // TODOS
        return centros;
    }

    public void setCentros(List<datos.incidente.Centro> centros) {
        this.centros = centros;
    }
    
}
