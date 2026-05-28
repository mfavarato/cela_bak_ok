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
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;

/**
 *
 * @author user
 */
@Stateless
public class UbigeoFacade extends AbstractFacade<Ubigeo> implements UbigeoFacadeLocal {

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

    public UbigeoFacade() {
        super(Ubigeo.class);
    }
    public List<Ubigeo> findDistritos() {
       Query q = getEntityManager().createQuery("SELECT o FROM  Ubigeo o WHERE  o.departamento = :id1"
               + " and o.provincia = :id2" );
                q.setParameter("id1","15");       
                q.setParameter("id2","01");       
     return (q.getResultList());
    }        
}
