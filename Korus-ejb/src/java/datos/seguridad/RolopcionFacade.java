/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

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
public class RolopcionFacade extends AbstractFacade<Rolopcion> implements RolopcionFacadeLocal {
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
    public RolopcionFacade() {
        super(Rolopcion.class);
    }
    public List<Rolopcion> findByRolId(Integer RolId) {
        Query q = getEntityManager().createQuery("select o from Rolopcion as o " +
                " where o.rolopcionPK.rolId=:id1 ");
        q.setParameter("id1", RolId);
        return q.getResultList();
    }

    public Rolopcion findByRolIdOpcionId(Integer RolId, Integer OpcionId) {
        Query q = getEntityManager().createQuery("select o from Rolopcion as o " +
                " where o.rolopcionPK.rolId=:id1 and  o.rolopcionPK.opcionId=:id2 ");
        q.setParameter("id1", RolId);
        q.setParameter("id2", OpcionId);


        if (q.getResultList() != null && q.getResultList() != null && q.getResultList().size() > 0) {
            return (Rolopcion) (q.getResultList().get(0));
        } else {
            return null;
        }


    }
    
}
