/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

/**
 *
 * @author Administrador
 */
@Stateless
public class RolopcionFacade extends AbstractFacade<Rolopcion> implements RolopcionFacadeLocal {
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public RolopcionFacade() {
        super(Rolopcion.class);
    }
    public List<Rolopcion> findByRolId(Integer RolId) {
        Query q = em.createQuery("select o from Rolopcion as o " +
                " where o.rolopcionPK.rolId=:id1 ");
        q.setParameter("id1", RolId);
        return q.getResultList();
    }

    public Rolopcion findByRolIdOpcionId(Integer RolId, Integer OpcionId) {
        Query q = em.createQuery("select o from Rolopcion as o " +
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
