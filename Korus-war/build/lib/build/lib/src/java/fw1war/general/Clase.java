/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.incidente.ClaseFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Clase {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    ClaseFacadeLocal claseFacadeLocal = conexion.lookupClaseFacadeLocal();
    //Entity
    private datos.incidente.Clase clase ;
    private List<datos.incidente.Clase> clases; 
    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    public Clase() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                clase = new datos.incidente.Clase();
                modo = "Nuevo";
            } else {
                clase = claseFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR cargaEditar" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            clase.setDescripcion(request.getParameter("txt_clase_descripcion"));
            clase.setCategoriaID(new datos.incidente.Categoria(Integer.parseInt(request.getParameter("cmb_categoria"))));
            
            
            
            if (clase.getClaseId()== null || clase.getClaseId().equals("")) {
                claseFacadeLocal.create(clase);
                siguientePagina = "listaClase.jsp?resultadoEditar=1";
            } else {
                claseFacadeLocal.edit(clase);
                siguientePagina = "listaClase.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR procesaEditar: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.incidente.Clase claseBorrar = claseFacadeLocal.find(cod);
            if (claseBorrar != null && claseBorrar.getClaseId()!= null && !claseBorrar.getClaseId().equals("")) {
                claseFacadeLocal.remove(claseBorrar);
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

    public datos.incidente.Clase getT_clase() {
        return clase;
    }

    public void setT_clase(datos.incidente.Clase clase) {
        this.clase = clase;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }


    public void setT_clases(List<datos.incidente.Clase> clases) {
        this.clases = clases;
    }

    public List<datos.incidente.Clase> getClases() {
        clases = claseFacadeLocal.findAll(); // TODOS
        return clases;
    }

    public void setClases(List<datos.incidente.Clase> clases) {
        this.clases = clases;
    }
    
}
