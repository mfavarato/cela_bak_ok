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
public class TipservFacade extends AbstractFacade<Tipserv> implements TipservFacadeLocal {


    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public TipservFacade() {
        super(Tipserv.class);
    }
    public List<Tipserv> findByClaseId(int claseId) {
      Query q = em.createQuery("select t from Tipserv as t "+
              " where t.claseId.claseId=:id1 ");
      q.setParameter("id1", claseId);
      return q.getResultList();
    }    
     public List<Tipserv> findAll() {
      Query q = em.createQuery("select o from Tipserv o ORDER BY o.descripcion ");
      return q.getResultList();
    }            
    
}
