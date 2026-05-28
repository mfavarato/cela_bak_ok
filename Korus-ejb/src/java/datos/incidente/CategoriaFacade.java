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
public class CategoriaFacade extends AbstractFacade<Categoria> implements CategoriaFacadeLocal {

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
    public CategoriaFacade() {
        super(Categoria.class);
    }
    public List<Ticket> findTodos() { // temporal
      Query q = getEntityManager().createQuery("select DISTINCT(t.categoriaId) from Ticket t "
              + "ORDER BY p.descripcion");
        return q.getResultList();        
    }
    public List<Categoria> findAll() { 
      Query q = getEntityManager().createQuery("select o from Categoria o "
              + "ORDER BY o.descripcion");
        return q.getResultList();        
    }
    public List<Categoria> findAll_reporte() { // todos menos tercerizacion
      Query q = getEntityManager().createQuery("select o from Categoria o WHERE o.categoriaId != 6  " 
              + " ORDER BY o.descripcion");
        return q.getResultList();        
    }
    
}
