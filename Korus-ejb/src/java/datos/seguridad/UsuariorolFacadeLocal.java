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
public interface UsuariorolFacadeLocal {

    void create(Usuariorol usuariorol);

    void edit(Usuariorol usuariorol);

    void remove(Usuariorol usuariorol);

    Usuariorol find(Object id);

    List<Usuariorol> findAll();

    List<Usuariorol> findRange(int[] range);

    int count();
    

    public datos.seguridad.Usuariorol findByUsuarioIdRolId(java.lang.Integer UsuarioId, java.lang.Integer RolId);
    public List<Usuariorol> findByUsuarioId(Integer UsuarioId) ;
    public List<Usuariorol> findByRolId() ;

    
}
