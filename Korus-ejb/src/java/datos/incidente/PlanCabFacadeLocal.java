/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author user
 */
@Local
public interface PlanCabFacadeLocal {

    void create(PlanCab planCab);

    void edit(PlanCab planCab);

    void remove(PlanCab planCab);

    PlanCab find(Object id);

    List<PlanCab> findAll();

    
}
