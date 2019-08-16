/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

/**
 *
 * @author Carla
 */
@Stateless
public class CentroFacade extends AbstractFacade<Centro> implements CentroFacadeLocal {


    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    

// reeempazar em por getEntityManager()

    public CentroFacade() {
        super(Centro.class);
    }
    public  List<Centro> findAll(){
      Query q = em.createQuery("select c from Centro c ");
        return q.getResultList();
        
    }
    
    public String centro(Integer ticketId) {
      Query q = em.createQuery("select t.ptoVtaptoVtaId.centrocentroId.centroId from Ticket t "
              + "WHERE t.ticketId=:id1");
              q.setParameter("id1", ticketId);   
        return (q.getSingleResult().toString());
    }

}
