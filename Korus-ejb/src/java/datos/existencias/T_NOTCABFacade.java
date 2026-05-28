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
 * @author Administrador
 */
@Stateless
public class T_NOTCABFacade extends AbstractFacade<T_NOTCAB> implements T_NOTCABFacadeLocal {
    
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
// reeempazar em por getEntityManager()
    public T_NOTCABFacade() {
        super(T_NOTCAB.class);
    }
    public T_NOTCAB find(String alm, String cla, int num) {
        String query = "select o from T_NOTCAB as o where o.t_NOTCABPK.codAlm=:id1 and o.t_NOTCABPK.claMov=:id2 and o.t_NOTCABPK.numMov=:id3 ";
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", alm);
        q.setParameter("id2", cla);
        q.setParameter("id3", num);
        return (T_NOTCAB)(q.getResultList().get(0));
    }
    public List<T_NOTCAB> findAll() {
    return getEntityManager().createQuery("select object(o) from T_NOTCAB as o").getResultList();
    }
    public int numGui()  {  // ULTIMO NUMERO CONSECUTIVO
        String query = "select MAX(o.t_NOTCABPK.numMov) from T_NOTCAB as o  "; 
        Query q = getEntityManager().createQuery(query);
        if (q.getResultList().get(0) != null ) {
            return  (int) q.getSingleResult();        
        } else {
            return 100 ;
        }
    }    
    public List<T_NOTCAB> findImprime( List<String> guiasList) {
        String query = "select o from T_NOTCAB as o where o.t_NOTCABPK.numMov IN :id1 ";
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", guiasList);
        return (q.getResultList());
    }
}
