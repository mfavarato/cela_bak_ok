/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.existencias;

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
 * @author user
 */
@Stateless
public class T_PEDFACFacade extends AbstractFacade<T_PEDFAC> implements T_PEDFACFacadeLocal {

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

    public T_PEDFACFacade() {
        super(T_PEDFAC.class);
    }
    public List<T_PEDFAC> findBynumped(Integer numped) {
        String query = "select o from T_PEDFAC as o where o.numped.numped =:id1 ";
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", numped);
        return  q.getResultList();
    }
    
}
