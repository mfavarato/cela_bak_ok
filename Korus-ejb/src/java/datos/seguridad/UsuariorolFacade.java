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
public class UsuariorolFacade extends AbstractFacade<Usuariorol> implements UsuariorolFacadeLocal {
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public UsuariorolFacade() {
        super(Usuariorol.class);
    }
    public List<Usuariorol> findByUsuarioId(Integer usuarioId) {
        Query q = em.createQuery("select o from Usuariorol as o " +
                " where o.usuariorolPK.usuarioId=:id1 ");
        q.setParameter("id1", usuarioId);
        return q.getResultList();
    }

    public List<Usuariorol> findByRolId() {
        Query q = em.createQuery("select o from Usuariorol as o " +
                " where o.rol.modificacionUsuarioId=1");
        return q.getResultList();
    }
    
    public Usuariorol findByUsuarioIdRolId(Integer UsuarioId, Integer RolId) {
       
        Query q = em.createQuery("select o from UsuarioRol as o " +
                " where o.usuariorolPK.usuarioId=:id1 and  o.usuariorolPK.rolId=:id2 ");
        
        q.setParameter("id1", UsuarioId);
        q.setParameter("id2", RolId);


        if (q.getResultList() != null && q.getResultList() != null && q.getResultList().size() > 0) {
            return (Usuariorol) (q.getResultList().get(0));
        } else {
            return null;
        }
    }
    
}
