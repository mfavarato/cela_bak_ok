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
public interface T_TIPMOVFacadeLocal {

    void create(T_TIPMOV t_TIPMOV);

    void edit(T_TIPMOV t_TIPMOV);

    void remove(T_TIPMOV t_TIPMOV);

    T_TIPMOV find(Object id);

    List<T_TIPMOV> findAll();

    public List<T_TIPMOV> findByClaseId(String claMov);
    
    public String findBytipMov(String tipMov);

}
