/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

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
 * @author Administrador
 */
@Stateless
public class T_TABSECFacade extends AbstractFacade<T_TABSEC> implements T_TABSECFacadeLocal {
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
    public T_TABSECFacade() {
        super(T_TABSEC.class);
    }
    
    public T_TABSEC findBycodlOC(String marca){
        Query q = getEntityManager().createQuery("select o from T_TABSEC as o "+
                " where o.codEsp=:id1" );
        q.setParameter("id1", marca);
        return (T_TABSEC) q.getSingleResult();        
    }}
