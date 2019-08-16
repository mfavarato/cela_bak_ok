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
public class EstadoFacade extends AbstractFacade<Estado> implements EstadoFacadeLocal {


    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public EstadoFacade() {
        super(Estado.class);
    }
    public String findBycodigo(Integer num)  {
        String query = "select e.descripcion  from Estado e where e.esdtadoId=:id1 "; 
        Query q = em.createQuery(query);
        q.setParameter("id1", num);
        if (q.getResultList().get(0) != null ) {
            return (String) q.getSingleResult();        
        } else {
            return "" ;
        }
    }
    public List<Estado> findAll() {
      Query q = em.createQuery("select o from Estado o ");
      return q.getResultList();
    }    
    
    
}
