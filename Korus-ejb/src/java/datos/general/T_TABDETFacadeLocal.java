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
 * @author Carla
 */
@Local
public interface T_TABDETFacadeLocal {

    void create(T_TABDET t_TABDET);

    void edit(T_TABDET t_TABDET);

    void remove(T_TABDET t_TABDET);

    T_TABDET find(Object id);

    List<T_TABDET> findAll();


    public List<T_TABDET> findFeriados(String tabla, String mes ) ;
    public List<T_TABDET> findFilas(String tabla) ;
    public String findValorById (Integer id) ;
    public String findCodespe (String codespe) ;
    
    
}
