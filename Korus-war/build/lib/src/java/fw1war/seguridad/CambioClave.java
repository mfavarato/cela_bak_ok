/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.seguridad;
import datos.seguridad.Usuario;
import datos.seguridad.UsuarioFacadeLocal;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;

/**
 *
 * @author Mario
 */
public class CambioClave {
    //ConexiÃ³n
    Conexion conexion = new Conexion();
    //Facades
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    public void procesa(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
 
        String usua=request.getParameter("txt_usuario");//request.getParameter("txt_usuario");
        String clave=request.getParameter("txt_clave");
        String clave1=request.getParameter("txt_clave1");
        String clave2=request.getParameter("txt_clave2");
        Usuario usuario=usuarioFacadeLocal.findByUsuarioClave(usua,clave);
        try {
        if(usuario!=null){
                if(clave1.equals(clave2)&& !usuario.getUsuario().startsWith("ez")){
                    usuarioFacadeLocal.updateUsuarioClave1Clave2(usua, clave, clave2);
                    request.setAttribute("mensaje","La clave fue cambiada exitosamente");
                }
                else{
                    if(usuario.getUsuario().startsWith("ez"))
                        request.setAttribute("mensaje","El Usuario no tiene acceso al cambio de clave");
                    else
                    request.setAttribute("mensaje","La nueva clave no coincide con el re-ingreso");
                }

        }
        else{
            request.setAttribute("mensaje","Usuario y/o clave invalidos");
        }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
}
