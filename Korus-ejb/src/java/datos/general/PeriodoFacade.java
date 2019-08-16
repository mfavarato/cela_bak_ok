/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.general;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

/**
 *
 * @author Indra
 */
@Stateless
public class PeriodoFacade extends AbstractFacade<Periodo> implements PeriodoFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU") EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    

    public PeriodoFacade() {
        super(Periodo.class);
    }
    public List<Periodo> findAbierto() {
       Query q = getEntityManager().createQuery("SELECT o FROM  Periodo o WHERE  o.estado = :id1" );
                q.setParameter("id1",1);       
     return (q.getResultList());
    }    
    
}
