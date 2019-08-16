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
 * @author user
 */
@Stateless
public class IncidenciaFacade extends AbstractFacade<Incidencia> implements IncidenciaFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public IncidenciaFacade() {
        super(Incidencia.class);
    }
    public List<Incidencia> findByCategoriaId(int categoriaId) {
      Query q = em.createQuery("select c from Incidencia as c "+
              " where c.categoriaId.categoriaId=:id1 ");
      q.setParameter("id1", categoriaId);
      return q.getResultList();
    }    
    public List<Incidencia> findAll() {
      Query q = em.createQuery("select o from Incidencia o ");
      return q.getResultList();
    }    
    
}
