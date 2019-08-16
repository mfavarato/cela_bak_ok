/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import java.util.Date;
import java.util.List;
import javax.ejb.Local;
import javax.persistence.EntityManager;

/**
 *
 * @author wiljo
 */
@Local
public interface T_PERIODOFacadeLocal {

    void create(T_PERIODO t_PERIODO);

    void edit(T_PERIODO t_PERIODO);

    void remove(T_PERIODO t_PERIODO);

    T_PERIODO find(Object id);    

    public  T_PERIODO findByperiodoId(String periodoId);

    List<T_PERIODO> findAll();

    public String getPeriodoId(Date fecha) ;
    
}
