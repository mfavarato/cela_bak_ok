/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.Date;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

/**
 *
 * @author Administrador
 */
@Stateless
public class RolFacade extends AbstractFacade<Rol> implements RolFacadeLocal {
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public RolFacade() {
        super(Rol.class);
    }

    public void create(Rol rol, Integer UsuarioId, String Terminal) {
        rol.setCreacionFecha(new Date());
        rol.setCreacionUsuarioId(UsuarioId);
        rol.setCreacionTerminal(Terminal);
        em.persist(rol);
    }

    public void edit(Rol rol, Integer UsuarioId, String Terminal) {
         rol.setModificacionFecha(new Date());
        rol.setModificacionUsuarioId(UsuarioId);
        rol.setModificacionTerminal(Terminal);
        em.merge(rol);
    }
    
}
