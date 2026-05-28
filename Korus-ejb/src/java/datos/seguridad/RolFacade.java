/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.Date;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Administrador
 */
@Stateless
public class RolFacade extends AbstractFacade<Rol> implements RolFacadeLocal {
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
    public RolFacade() {
        super(Rol.class);
    }

    public void create(Rol rol, Integer UsuarioId, String Terminal) {
        rol.setCreacionFecha(new Date());
        rol.setCreacionUsuarioId(UsuarioId);
        rol.setCreacionTerminal(Terminal);
        getEntityManager().persist(rol);
    }

    public void edit(Rol rol, Integer UsuarioId, String Terminal) {
         rol.setModificacionFecha(new Date());
        rol.setModificacionUsuarioId(UsuarioId);
        rol.setModificacionTerminal(Terminal);
        getEntityManager().merge(rol);
    }
    
}
