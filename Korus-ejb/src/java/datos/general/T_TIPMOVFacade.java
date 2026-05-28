/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import java.util.List;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.persistence.EntityManager;
import javax.persistence.NoResultException;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Administrador
 */
@Stateless
public class T_TIPMOVFacade extends AbstractFacade<T_TIPMOV> implements T_TIPMOVFacadeLocal {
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
    
    public T_TIPMOVFacade() {
        super(T_TIPMOV.class);
    }
    
    public List<T_TIPMOV> findByClaseId(String claMov) {
      Query q = getEntityManager().createQuery("select o from T_TIPMOV as o "+
              " where o.claMov =:id1 ");
      q.setParameter("id1", claMov);
      return q.getResultList();
    }
    
    public String findBytipMov(String tipMov) {
      try{  
      Query q = getEntityManager().createQuery("select o.nomTipMov from T_TIPMOV as o "+
              " where o.tipMov=:id1 ");
        q.setParameter("id1", tipMov);
        String tipo = q.getSingleResult().toString();
            return  tipo;
        } catch(NoResultException e) {
            return null;
        }
      } 
    
}
