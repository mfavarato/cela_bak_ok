/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author Administrador
 */
@Local
public interface RolFacadeLocal {

    void create(Rol rol);

    void edit(Rol rol);

    void remove(Rol rol);

    Rol find(Object id);

    List<Rol> findAll();

    List<Rol> findRange(int[] range);

    int count();
    
    public void create(datos.seguridad.Rol rol, java.lang.Integer UsuarioId, java.lang.String Terminal);

    public void edit(datos.seguridad.Rol rol, java.lang.Integer UsuarioId, java.lang.String Terminal);
   
}
