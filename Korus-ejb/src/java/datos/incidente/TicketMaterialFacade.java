/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Carla
 */
@Stateless
public class TicketMaterialFacade extends AbstractFacade<TicketMaterial> implements TicketMaterialFacadeLocal {

    @Resource
    private SessionContext sessionContext;
    
    @Inject
    private HttpSession httpSession;   

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em1;
    @PersistenceContext(unitName = "puma-ejbPU")
    private EntityManager em2;

    @Override
    protected EntityManager getEntityManager() {
        if (httpSession.getAttribute("pu").equals("cela-ejbPU")) {
            return em1;
        } else {
            return em2;
        }    
    }    
    public TicketMaterialFacade() {
        super(TicketMaterial.class);
    }
    public void create(TicketMaterial ticketMaterial) {
        getEntityManager().persist(ticketMaterial);
    }

    
    public List<TicketMaterial> findMaterial(Integer ticketId ) {
      Query q = getEntityManager().createQuery("select m from TicketMaterial m "
              + "WHERE m.ticketid.ticketId=:id1");
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }    
    public List<TicketMaterial> findByEstado(String estado ) {
      Query q = getEntityManager().createQuery("select m from TicketMaterial m "
              + "WHERE m.estado=:id1");
              q.setParameter("id1", estado);
        return q.getResultList();        
    }    
    public List<TicketMaterial> findMaterialPendiente(Integer ticketId ) {
      Query q = getEntityManager().createQuery("select m from TicketMaterial m "
              + "WHERE m.ticketid.ticketId=:id1 and m.estado=:id2 " );
              q.setParameter("id1", ticketId);
              q.setParameter("id2", "0");
        return q.getResultList();        
    }  
     public List<TicketMaterial> findAll() {
      Query q = getEntityManager().createQuery("select o from TicketMaterial o ");
      return q.getResultList();
    }            
    
}
