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
public class ModuloFacade extends AbstractFacade<Modulo> implements ModuloFacadeLocal {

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
    public ModuloFacade() {
        super(Modulo.class);
    }
    public List<Modulo> findAll() {
      Query q = getEntityManager().createQuery("select m from Modulo m where m.estado = 1 order by m.secuencia ");
      return q.getResultList();
    }

    public List<Modulo> todos() {
      Query q = getEntityManager().createQuery("select m from Modulo m  order by m.secuencia ");
      return q.getResultList();
    }

    
    public List<datos.seguridad.ListaModulo> listaModulo(int UsuarioId) {
        String query = "SELECT DISTINCT NEW datos.seguridad.ListaModulo( m.descripcion, m.secuencia) "
              + "FROM Modulo m "
              + "JOIN Opcion o ON o.modulo.moduloId= m.moduloId "
              + "WHERE  o.opcionId IN (SELECT  ro.opcion.opcionId FROM Rolopcion ro "
              + "JOIN Rol r ON r.rolId=ro.rol.rolId  "
              + "WHERE ro.rol.rolId=:id1 ) ORDER BY m.secuencia";
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", UsuarioId);        
        return q.getResultList();
    }
}
