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
public class CentroFacade extends AbstractFacade<Centro> implements CentroFacadeLocal {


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
    

// reeempazar em por getEntityManager()

    public CentroFacade() {
        super(Centro.class);
    }
    public  List<Centro> findAll(){
      Query q = getEntityManager().createQuery("select c from Centro c ");
        return q.getResultList();
        
    }
    
    public String centro(Integer ticketId) {
      Query q = getEntityManager().createQuery("select t.ptoVtaptoVtaId.centrocentroId.centroId from Ticket t "
              + "WHERE t.ticketId=:id1");
              q.setParameter("id1", ticketId);   
        return (q.getSingleResult().toString());
    }

}
