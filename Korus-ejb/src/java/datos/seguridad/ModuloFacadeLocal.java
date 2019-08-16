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
public interface ModuloFacadeLocal {

    void create(Modulo modulo);

    void edit(Modulo modulo);

    void remove(Modulo modulo);

    Modulo find(Object id);

    List<Modulo> findAll(); //activos
    List<Modulo> todos();
    
    List<ListaModulo> listaModulo(int UsuarioId) ;

    List<Modulo> findRange(int[] range);

    int count();
    
}
