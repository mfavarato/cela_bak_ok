/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.mantenimiento;

import datos.seguridad.Modulo;
import datos.seguridad.ModuloFacadeLocal;
import datos.seguridad.Opcion;
import datos.seguridad.OpcionFacadeLocal;
import datos.seguridad.RolFacadeLocal;
import datos.seguridad.Rolopcion;
import datos.seguridad.RolopcionFacadeLocal;
import datos.seguridad.RolopcionPK;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;

/**
 *
 * @author Mario
 */
public class Rol {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    RolFacadeLocal rolFacadeLocal = conexion.lookupRolFacadeLocal();
    RolopcionFacadeLocal rolOpcionFacadeLocal = conexion.lookupRolopcionFacadeLocal();
    OpcionFacadeLocal opcionFacadeLocal = conexion.lookupOpcionFacadeLocal();
    ModuloFacadeLocal moduloFacadeLocal = conexion.lookupModuloFacadeLocal();
    //Entity
    private datos.seguridad.Rol rol = null;
    //otros
    String modo = null;
    private int usuarioID;

    public Rol() {
    }


    //Pantalla Detalle
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                rol = new datos.seguridad.Rol();
                modo = "Nuevo";
            } else {
                rol = rolFacadeLocal.find(new Integer(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje",  "ERROR: "+Utiles.getExceptionMessage(ex));
        }

    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            rol.setDescripcion(request.getParameter("txt_rol_descripcion"));    
            //usuarioID = Integer.parseInt(request.getParameter("usuarioID"));
            if (rol.getRolId() == null || rol.getRolId() == 0) {
                rolFacadeLocal.create(rol,usuarioID,request.getRemoteAddr());
                siguientePagina = "listaRol.jsp?resultadoEditar=1";
            } else {
                rolFacadeLocal.edit(rol,usuarioID,request.getRemoteAddr());
                //borra los rolOpcion
                List<Rolopcion> rolesOpciones = rolOpcionFacadeLocal.findByRolId(rol.getRolId());
                for (Rolopcion rolOpcion : rolesOpciones) {
                   rolOpcionFacadeLocal.remove(rolOpcion);
                }
                siguientePagina = "listaRol.jsp?resultadoEditar=2";
            }
            //agrega los rolOpcion seleccionados
            List<Modulo> modulos = moduloFacadeLocal.findAll();
            for (Modulo modulo : modulos) {
                List<Opcion> opciones = opcionFacadeLocal.findByModuloId(modulo);
                for (Opcion opcion : opciones) {
                    String check = request.getParameter("chk_opcion_" + opcion.getOpcionId() + "");
                    if (check != null) {
                        Rolopcion rolOpcion = new Rolopcion(new RolopcionPK(rol.getRolId(), opcion.getOpcionId()));
                        rolOpcionFacadeLocal.create(rolOpcion);
                    }
                }
            }

            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: "+Utiles.getExceptionMessage(ex));
        }

    }
    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.seguridad.Rol rolBorrar = rolFacadeLocal.find(Integer.parseInt(request.getParameter("cod")));
            if (rolBorrar != null && rolBorrar.getRolId() != null && !rolBorrar.getRolId().equals("")) {
                rolFacadeLocal.remove(rolBorrar);
                request.setAttribute("mensaje", "El rol '" + request.getParameter("cod") + "' fue borrado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    //Getters and Setters
    public String getModo() {
        return modo;
    }

    public datos.seguridad.Rol getRol() {
        return rol;
    }

    public List getRoles() {
        List<datos.seguridad.Rol> roles = rolFacadeLocal.findAll();
        return roles;
    }

    public String getOpciones() {
        StringBuffer resultado = new StringBuffer();
        resultado.append("<table width='100%'  border=1>");
        List<Modulo> modulos = moduloFacadeLocal.findAll();
        for (Modulo modulo : modulos) {
            resultado.append("<tr>");
            resultado.append("<td>");
            resultado.append(modulo.getDescripcion());
            resultado.append("</td>");

            resultado.append("<td nowrap>");
            List<Opcion> opciones = opcionFacadeLocal.findByModuloId(modulo);
            for (Opcion opcion : opciones) {
                Rolopcion rolOpcion = rolOpcionFacadeLocal.findByRolIdOpcionId(rol.getRolId(), opcion.getOpcionId());
                String checked = rolOpcion != null ? "checked" : "";
                resultado.append("<input type='checkbox' id='chk_opcion_" + opcion.getOpcionId() + "' name='chk_opcion_" + opcion.getOpcionId() + "' " + checked + " value='1'> " + opcion.getDescripcion() + "<br>");
            }
            resultado.append("</td>");


            resultado.append("</tr>");
        }
        resultado.append("</table>");
        return resultado.toString();
    }

    public int getUsuarioID() {
        return usuarioID;
    }

    public void setUsuarioID(int usuarioID) {
        this.usuarioID = usuarioID;
    }

}
