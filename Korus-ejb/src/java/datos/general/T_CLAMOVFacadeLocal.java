/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import java.util.List;
import javax.ejb.Local;
import javax.persistence.EntityManager;

/**
 *
 * @author Administrador
 */
@Local
public interface T_CLAMOVFacadeLocal {

    void create(T_CLAMOV t_CLAMOV);

    void edit(T_CLAMOV t_CLAMOV);

    void remove(T_CLAMOV t_CLAMOV);

    T_CLAMOV find(Object id);

    List<T_CLAMOV> findAll();
    
}
