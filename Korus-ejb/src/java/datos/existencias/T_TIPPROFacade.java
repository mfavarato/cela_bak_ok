/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.existencias;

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
public class T_TIPPROFacade extends AbstractFacade<T_TIPPRO> implements T_TIPPROFacadeLocal {
    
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
    public T_TIPPROFacade() {
        super(T_TIPPRO.class);
    }
    public String auto_cod()  {
        Integer cod;
        String query = "select MAX(o.tipPro) from T_TIPPRO as o "; 
        Query q = getEntityManager().createQuery(query);
        //cod =Integer.parseInt(q.getSingleResult().toString()) + 1;      
        //cod =(Integer) q.getSingleResult();
        if (q.getResultList().get(0) != null ) {
            cod =Integer.parseInt(q.getSingleResult().toString()) + 1;      
            return  String.format("%03d", cod);        
        } else {
            return "001" ;
        }
    }
    
}
