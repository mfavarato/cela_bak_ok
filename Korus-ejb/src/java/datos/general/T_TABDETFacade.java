/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.general;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

/**
 *
 * @author Carla
 */
@Stateless

public class T_TABDETFacade extends AbstractFacade<T_TABDET> implements T_TABDETFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }    
    
    public T_TABDETFacade() {
        super(T_TABDET.class);
    }
    public List<T_TABDET> findFilas(String tabla) {
       Query q = em.createQuery("SELECT o FROM  T_TABDET o WHERE  o.codtab = :id1 order by o.valor" );
                q.setParameter("id1",tabla);       
     return (q.getResultList());
    }    
    public List<T_TABDET> findFeriados(String tabla, String mes ) {
       Query q = em.createQuery("SELECT o FROM  T_TABDET o WHERE  o.codtab = :id1 and o.codespe = :id2 " );
                q.setParameter("id1",tabla);       
                q.setParameter("id2",mes);       
     return (q.getResultList());
    }    
    public String findValorById (Integer id) {
       Query q = getEntityManager().createQuery("SELECT t.valor FROM  T_TABDET t WHERE  t.id = :id1 " );
                q.setParameter("id1",id);       
        if (q.getResultList().get(0) != null ) {
            return (q.getSingleResult().toString());
        } else {
            return "" ;
        }
    }        
    public String findCodespe (String codespe) {
       Query q = getEntityManager().createQuery("SELECT t.valor FROM  T_TABDET t WHERE  t.codespe = :id1 " );
                q.setParameter("id1",codespe);       
        if (q.getResultList().get(0) != null ) {
            return (q.getSingleResult().toString());
        } else {
            return "" ;
        }
    }        
}
