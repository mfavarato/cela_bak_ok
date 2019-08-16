/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import java.util.Date;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.NoResultException;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

/**
 *
 * @author wiljo
 */
@Stateless
public class T_PERIODOFacade extends AbstractFacade<T_PERIODO> implements T_PERIODOFacadeLocal {
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public T_PERIODOFacade() {
        super(T_PERIODO.class);
    }

    public String getPeriodoId(Date fecha) {
      try{  
      Query q = em.createQuery("select o.periodoId from T_PERIODO as o "+
              " where :id1 >= o.desde AND :id1 <= o.hasta ");
            q.setParameter("id1", fecha);
            String periodoId = q.getSingleResult().toString();
            return  periodoId;
        } catch(NoResultException e) {
            System.out.println("fecha "+fecha);
            return null;
        }
      }
    
    public  T_PERIODO findByperiodoId(String periodoId) {
        String query = "select o  from T_PERIODO as o WHERE o.periodoId = :id1 "; 
        Query q = em.createQuery(query);
        q.setParameter("id1", periodoId);
        return (T_PERIODO) q.getSingleResult();
    }
    
}





