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
public class TicketMaterialFacade extends AbstractFacade<TicketMaterial> implements TicketMaterialFacadeLocal {


    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public TicketMaterialFacade() {
        super(TicketMaterial.class);
    }
    public void create(TicketMaterial ticketMaterial) {
        em.persist(ticketMaterial);
    }

    
    public List<TicketMaterial> findMaterial(Integer ticketId ) {
      Query q = em.createQuery("select m from TicketMaterial m "
              + "WHERE m.ticketid.ticketId=:id1");
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }    
    public List<TicketMaterial> findByEstado(String estado ) {
      Query q = em.createQuery("select m from TicketMaterial m "
              + "WHERE m.estado=:id1");
              q.setParameter("id1", estado);
        return q.getResultList();        
    }    
    public List<TicketMaterial> findMaterialPendiente(Integer ticketId ) {
      Query q = em.createQuery("select m from TicketMaterial m "
              + "WHERE m.ticketid.ticketId=:id1 and m.estado=:id2 " );
              q.setParameter("id1", ticketId);
              q.setParameter("id2", "0");
        return q.getResultList();        
    }  
     public List<TicketMaterial> findAll() {
      Query q = em.createQuery("select o from TicketMaterial o ");
      return q.getResultList();
    }            
    
}
