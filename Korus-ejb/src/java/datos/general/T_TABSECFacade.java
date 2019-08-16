/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

/**
 *
 * @author Administrador
 */
@Stateless
public class T_TABSECFacade extends AbstractFacade<T_TABSEC> implements T_TABSECFacadeLocal {
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }    
    public T_TABSECFacade() {
        super(T_TABSEC.class);
    }
    
    public T_TABSEC findBycodlOC(String marca){
        Query q = em.createQuery("select o from T_TABSEC as o "+
                " where o.codEsp=:id1" );
        q.setParameter("id1", marca);
        return (T_TABSEC) q.getSingleResult();        
    }}
