/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.ventas;

import java.util.Date;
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
 * @author wiljo
 */
@Stateless
public class T_VTAPEDIDOFacade extends AbstractFacade<T_VTAPEDIDO> implements T_VTAPEDIDOFacadeLocal {
// manejo de empresas  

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
    public T_VTAPEDIDOFacade() {
        super(T_VTAPEDIDO.class);
    }
    
    public void create(T_VTAPEDIDO vtapedido) {
        vtapedido.setRef3("REGISTRADO");
        getEntityManager().persist(vtapedido);
    }    
    
    public List<T_VTAPEDIDO> findTodos()  {
        String query = "select o from T_VTAPEDIDO as o "; 
        Query q = getEntityManager().createQuery(query);
        return (q.getResultList());
    }
    public List<T_VTAPEDIDO> findAllreg()  {
        String query = "select o from T_VTAPEDIDO as o where o.estado='REGISTRADO' "; 
        Query q = getEntityManager().createQuery(query);
        return (q.getResultList());
    }
    public T_VTAPEDIDO find(int idPedido) {
        String query = "select o from T_VTAPEDIDO as o where o.idvtaPedido=:id1  ";
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", idPedido);
        return (T_VTAPEDIDO)(q.getResultList().get(0));
    }
   public List<T_VTAPEDIDO> findByPeriodo(Date desde, Date hasta) {
        String query = "select o from T_VTAPEDIDO as o where o.fecped >= :id1 and o.fecped <= :id2 and o.estado='REGISTRADO'  "  ;
        Query q = getEntityManager().createQuery(query) ;               
        q.setParameter("id1", desde);
        q.setParameter("id2", hasta);
        return q.getResultList();        
    }
}
