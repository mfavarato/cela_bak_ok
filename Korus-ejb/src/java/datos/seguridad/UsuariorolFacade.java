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
public class UsuariorolFacade extends AbstractFacade<Usuariorol> implements UsuariorolFacadeLocal {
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
    public UsuariorolFacade() {
        super(Usuariorol.class);
    }
    public List<Usuariorol> findByUsuarioId(Integer usuarioId) {
        Query q = getEntityManager().createQuery("select o from Usuariorol as o " +
                " where o.usuariorolPK.usuarioId=:id1 ");
        q.setParameter("id1", usuarioId);
        return q.getResultList();
    }

    public List<Usuariorol> findByRolId() {
        Query q = getEntityManager().createQuery("select o from Usuariorol as o " +
                " where o.rol.modificacionUsuarioId=1");
        return q.getResultList();
    }
    
    public Usuariorol findByUsuarioIdRolId(Integer UsuarioId, Integer RolId) {
       
        Query q = getEntityManager().createQuery("select o from UsuarioRol as o " +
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
