/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.existencias;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author Administrador
 */
@Local
public interface T_MAEALMFacadeLocal {

    void create( T_MAEALM t_MAEALM);

    void edit( T_MAEALM t_MAEALM);

    void remove(T_MAEALM t_MAEALM);

    T_MAEALM find( Object id);

    List<T_MAEALM> findAll();

}
