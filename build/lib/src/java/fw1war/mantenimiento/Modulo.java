/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.seguridad.ListaModulo;
import datos.seguridad.ModuloFacadeLocal;
import datos.seguridad.OpcionFacadeLocal;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


/**
 *
 * @author Mario
 */
public class Modulo {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    ModuloFacadeLocal moduloFacadeLocal = conexion.lookupModuloFacadeLocal();    
    OpcionFacadeLocal opcionFacadeLocal = conexion.lookupOpcionFacadeLocal();    
    //Entity
    private datos.seguridad.Modulo modulo ;

    //otros
    String modo = null;
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");

    public Modulo() {
    }
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                modulo = new datos.seguridad.Modulo();
                modo = "Nuevo";
            } else {
                modulo = moduloFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el modulo" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            //String descripcion = Tools.validateEmail(request.getParameter("txt_modulo_descripcion"));
            //modulo.setDescripcion(descripcion);
            modulo.setDescripcion(request.getParameter("txt_modulo_descripcion"));
            modulo.setCodigo(request.getParameter("txt_modulo_codigo"));
            modulo.setSecuencia(Integer.parseInt(request.getParameter("txt_modulo_secuencia")));
            modulo.setEstado(Integer.parseInt(request.getParameter("cmb_modulo_estado")));            

            if (modulo.getModuloId() == null || modulo.getModuloId().equals("")) {
                moduloFacadeLocal.create(modulo);
                siguientePagina = "listaModulo.jsp?resultadoEditar=1";
            } else {
                moduloFacadeLocal.edit(modulo);
                siguientePagina = "listaModulo.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.seguridad.Modulo moduloBorrar = moduloFacadeLocal.find(Integer.parseInt(request.getParameter("cod")));
            if (moduloBorrar != null && moduloBorrar.getModuloId() != null && !moduloBorrar.getModuloId().equals("")) {
                moduloFacadeLocal.remove(moduloBorrar);
                request.setAttribute("mensaje", "El registro fue borrado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    //Getters and Setters
    public String getModo() {
        return modo;
    }

    public datos.seguridad.Modulo getModulo() {
        return modulo;
    }
    
    public List getModulos() {
        List<datos.seguridad.Modulo> modulos = moduloFacadeLocal.findAll();
        return modulos;
    }
    public List getListaModulos() {        
        List<datos.seguridad.ListaModulo> listaModulos = moduloFacadeLocal.listaModulo(8);
        return listaModulos;
    }
}
