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
public class FloorFacade extends AbstractFacade<Floor> implements FloorFacadeLocal {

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
// reeempazar em por getEntityManager() */
    public FloorFacade() {
        super(Floor.class);
    }
      public List<Floor> findTodos() {
      Query q = getEntityManager().createQuery("select f from Floor f "
              + "ORDER BY f.descripcion");
        return q.getResultList();        
    }
    public List<Floor> findAll() {
      Query q = getEntityManager().createQuery("select o from Floor o ");
      return q.getResultList();
    }    
      
}
