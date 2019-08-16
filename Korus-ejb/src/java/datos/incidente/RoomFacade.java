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
public class RoomFacade extends AbstractFacade<Room> implements RoomFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
// reeempazar em por getEntityManager() */
    
    public RoomFacade() {
        super(Room.class);
    }
    public List<Room> findTodos() {
    Query q = em.createQuery("select r from Room r "
            + "ORDER BY r.descripcion");
      return q.getResultList();        
    }
     public List<Room> findAll() {
      Query q = em.createQuery("select o from Room o ");
      return q.getResultList();
    }         
    
}
