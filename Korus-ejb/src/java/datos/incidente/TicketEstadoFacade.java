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
public class TicketEstadoFacade extends AbstractFacade<TicketEstado> implements TicketEstadoFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
// reeempazar em por getEntityManager() */
    public TicketEstadoFacade() {
        super(TicketEstado.class);
    }
    public List<TicketEstado> listaEstado(Integer ticketId ) {
      Query q = em.createQuery("select t from TicketEstado t "
              + "WHERE t.ticketticketId.ticketId=:id1");
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }    
     public List<TicketEstado> findAll() {
      Query q = em.createQuery("select o from TicketEstado o ");
      return q.getResultList();
    }        
}
