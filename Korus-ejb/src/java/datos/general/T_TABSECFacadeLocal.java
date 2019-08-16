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
public interface T_TABSECFacadeLocal {

    void create(T_TABSEC t_TABSEC);

    void edit(T_TABSEC t_TABSEC);

    void remove(T_TABSEC t_TABSEC);

    T_TABSEC find(Object id);

    List<T_TABSEC> findAll();

    public T_TABSEC findBycodlOC(String marca);

}
