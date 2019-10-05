/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.existencias;

import datos.existencias.T_MAEALMFacadeLocal;
import fw1war.seguridad.Login;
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
public class Almacen {
    //Empresa
    String cia=Login.getCiaName();
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_MAEALMFacadeLocal t_maealmFacadeLocal = conexion.lookupT_MAEALMFacadeLocal();
    //Entity
    private datos.existencias.T_MAEALM t_maealm ;   
    //otros
    String modo = null;
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");

    public Almacen() {
    }    
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                t_maealm = new datos.existencias.T_MAEALM();
                modo = "Nuevo";
            } else {
                t_maealm = t_maealmFacadeLocal.find(cia,cod);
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
            //String descripcion = Tools.validateEmail(request.getParameter("txt_modulo_descripcion"));
            t_maealm.setCodAlm(request.getParameter("txt_almacen_codigo"));
            t_maealm.setNomAlm(request.getParameter("txt_almacen_descripcion"));
            t_maealm.setAbrAlm(request.getParameter("txt_almacen_corto"));
            //t_maealm.setCodLoc(request.getParameter("txt_almacen_local"));
            
            t_maealm.setDireccion(request.getParameter("txt_almacen_direccion"));
            t_maealm.setContacto(request.getParameter("txt_almacen_contacto"));
            t_maealm.setTelefono(request.getParameter("txt_almacen_telefono"));
            

            if (t_maealm.getCodAlm()== null || t_maealm.getCodAlm().equals("")) {
                t_maealmFacadeLocal.create(cia,t_maealm);
                siguientePagina = "listaAlmacen.jsp?resultadoEditar=1";
            } else {
                t_maealmFacadeLocal.edit(cia,t_maealm);
                siguientePagina = "listaAlmacen.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.existencias.T_MAEALM t_maealmBorrar = t_maealmFacadeLocal.find(cia,Integer.parseInt(request.getParameter("cod")));
            if (t_maealmBorrar != null && t_maealmBorrar.getCodAlm()!= null && !t_maealmBorrar.getCodAlm().equals("")) {
                t_maealmFacadeLocal.remove(cia,t_maealmBorrar);
                request.setAttribute("mensaje", "El almacen fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    //Getters and Setters
    public String getModo() {
        return modo;
    }
    public List getT_maealms() {
        List<datos.existencias.T_MAEALM> t_maealms = t_maealmFacadeLocal.findAll(cia);
        return t_maealms;
    }
    public datos.existencias.T_MAEALM getT_maealm() {
        return t_maealm;
    }
    public void setT_maealm(datos.existencias.T_MAEALM t_maealm) {
        this.t_maealm = t_maealm;
    }
}
