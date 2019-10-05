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
public class CategoriaFacade extends AbstractFacade<Categoria> implements CategoriaFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU") EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
// reeempazar em por getEntityManager() */
    public CategoriaFacade() {
        super(Categoria.class);
    }
    public List<Ticket> findTodos() { // temporal
      Query q = em.createQuery("select DISTINCT(t.categoriaId) from Ticket t "
              + "ORDER BY p.descripcion");
        return q.getResultList();        
    }
    public List<Categoria> findAll() { 
      Query q = em.createQuery("select o from Categoria o "
              + "ORDER BY o.descripcion");
        return q.getResultList();        
    }
    public List<Categoria> findAll_reporte() { // todos menos tercerizacion
      Query q = em.createQuery("select o from Categoria o WHERE o.categoriaId != 6  " 
              + " ORDER BY o.descripcion");
        return q.getResultList();        
    }
    
}
