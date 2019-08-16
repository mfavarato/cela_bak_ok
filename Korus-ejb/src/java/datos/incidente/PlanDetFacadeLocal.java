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
public interface PlanDetFacadeLocal {

    void create(PlanDet planDet);

    void edit(PlanDet planDet);

    void remove(PlanDet planDet);

    PlanDet find(Object id);

    List<PlanDet> findAll();

}
