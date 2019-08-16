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
public interface RolopcionFacadeLocal {

    void create(Rolopcion rolopcion);

    void edit(Rolopcion rolopcion);

    void remove(Rolopcion rolopcion);

    Rolopcion find(Object id);

    List<Rolopcion> findAll();

    List<Rolopcion> findRange(int[] range);

    int count();

    public java.util.List<datos.seguridad.Rolopcion> findByRolId(java.lang.Integer RolId);

    public datos.seguridad.Rolopcion findByRolIdOpcionId(java.lang.Integer RolId, java.lang.Integer OpcionId);


    
}
