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
public class T_PEDCABFacade extends AbstractFacade<T_PEDCAB> implements T_PEDCABFacadeLocal {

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
    public T_PEDCABFacade() {
        super(T_PEDCAB.class);
    }
    public List<T_PEDCAB> findAll(){
        String query = "select o from T_PEDCAB as o WHERE o.estado != '999' "
                + " ORDER BY o.numped DESC ";
        Query q = getEntityManager().createQuery(query);
        return  q.getResultList();
    }
    
}
