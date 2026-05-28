/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.general;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.servlet.http.HttpSession;
/**
 *
 * @author Carla
 */
@Stateless
public class EmpresaFacade  extends AbstractFacade<Empresa> implements EmpresaFacadeLocal {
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
    
    public EmpresaFacade() {
        super(Empresa.class);
    }

    @Override
    public List<Empresa> findAll() {
       Query q = getEntityManager().createQuery("SELECT o FROM  Empresa o " );
     return (q.getResultList());
    }

    public Empresa findById(Integer id) {
        Query q = getEntityManager().createQuery("select o from Empresa o "+
                " where o.empresaId=:id  ");
        q.setParameter("id", id);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (Empresa)(q.getResultList().get(0));
        }else{
            return null;
        }
    }
        
}
