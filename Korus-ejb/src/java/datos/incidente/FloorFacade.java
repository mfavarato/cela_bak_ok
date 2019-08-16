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
public class FloorFacade extends AbstractFacade<Floor> implements FloorFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
// reeempazar em por getEntityManager() */
    public FloorFacade() {
        super(Floor.class);
    }
      public List<Floor> findTodos() {
      Query q = em.createQuery("select f from Floor f "
              + "ORDER BY f.descripcion");
        return q.getResultList();        
    }
    public List<Floor> findAll() {
      Query q = em.createQuery("select o from Floor o ");
      return q.getResultList();
    }    
      
}
