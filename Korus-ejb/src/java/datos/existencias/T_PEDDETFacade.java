/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.existencias;

import java.math.BigDecimal;
import java.util.List;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.lang.model.element.Element;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;

/**
 *
 * @author user
 */
@Stateless
public class T_PEDDETFacade extends AbstractFacade<T_PEDDET> implements T_PEDDETFacadeLocal {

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

    public T_PEDDETFacade() {
        super(T_PEDDET.class);
    }
    public List<T_PEDDET> findBynumped(Integer numped) {
        String query = "select o from T_PEDDET as o where o.numped.numped =:id1 ";
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", numped);
        return  q.getResultList();
    }
    public Number total_ped(Integer numped)  {
        String query = "select SUM(o.precio*o.canate) AS importe from T_PEDDET as o where o.numped.numped=:id1 "; 
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", numped);
        if (!q.getResultList().isEmpty() ) {
            Number result = (Number) q.getSingleResult ();
            return(result);
        } else {
            return(0);  
        }
    }
    
}
