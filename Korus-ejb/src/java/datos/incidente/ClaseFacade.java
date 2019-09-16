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
public class ClaseFacade extends AbstractFacade<Clase> implements ClaseFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
// reeempazar em por getEntityManager() */
    public ClaseFacade() {
        super(Clase.class);
    }
    public List<Clase> findByCategoriaId(int categoriaId) {
      Query q = em.createQuery("select c from Clase as c "+
              " where c.categoriaID.categoriaId=:id1 ");
      q.setParameter("id1", categoriaId);
      return q.getResultList();
    }    
    public List<Clase> findAll() {
      Query q = em.createQuery("select o from Clase o ORDER BY o.descripcion");
      return q.getResultList();
    }    
}
