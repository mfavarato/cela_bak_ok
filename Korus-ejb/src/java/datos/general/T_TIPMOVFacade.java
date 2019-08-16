/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.NoResultException;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

/**
 *
 * @author Administrador
 */
@Stateless
public class T_TIPMOVFacade extends AbstractFacade<T_TIPMOV> implements T_TIPMOVFacadeLocal {
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }    
    public T_TIPMOVFacade() {
        super(T_TIPMOV.class);
    }
    
    public List<T_TIPMOV> findByClaseId(String claMov) {
      Query q = em.createQuery("select o from T_TIPMOV as o "+
              " where o.claMov =:id1 ");
      q.setParameter("id1", claMov);
      return q.getResultList();
    }
    
    public String findBytipMov(String tipMov) {
      try{  
      Query q = em.createQuery("select o.nomTipMov from T_TIPMOV as o "+
              " where o.tipMov=:id1 ");
        q.setParameter("id1", tipMov);
        String tipo = q.getSingleResult().toString();
            return  tipo;
        } catch(NoResultException e) {
            return null;
        }
      } 
    
}
