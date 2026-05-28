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
public class TicketEstadoFacade extends AbstractFacade<TicketEstado> implements TicketEstadoFacadeLocal {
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
    
    public TicketEstadoFacade() {
        super(TicketEstado.class);
    }
    public List<TicketEstado> listaEstado(Integer ticketId ) {
      Query q = getEntityManager().createQuery("select t from TicketEstado t "
              + "WHERE t.ticketticketId.ticketId=:id1");
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }    
     public List<TicketEstado> findAll() {
      Query q = getEntityManager().createQuery("select o from TicketEstado o ");
      return q.getResultList();
    }        
}
