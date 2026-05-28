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
public class EstadoFacade extends AbstractFacade<Estado> implements EstadoFacadeLocal {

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
    public EstadoFacade() {
        super(Estado.class);
    }
    public String findBycodigo(Integer num)  {
        String query = "select e.descripcion  from Estado e where e.esdtadoId=:id1 "; 
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", num);
        if (q.getResultList().get(0) != null ) {
            return (String) q.getSingleResult();        
        } else {
            return "" ;
        }
    }
    public List<Estado> findAll() {
      Query q = getEntityManager().createQuery("select o from Estado o ");
      return q.getResultList();
    }    
    
    
}
