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
public class ModuloFacade extends AbstractFacade<Modulo> implements ModuloFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public ModuloFacade() {
        super(Modulo.class);
    }
    public List<Modulo> findAll() {
      Query q = em.createQuery("select m from Modulo m where m.estado = 1 order by m.secuencia ");
      return q.getResultList();
    }

    public List<Modulo> todos() {
      Query q = em.createQuery("select m from Modulo m  order by m.secuencia ");
      return q.getResultList();
    }

    
    public List<datos.seguridad.ListaModulo> listaModulo(int UsuarioId) {
        String query = "SELECT DISTINCT NEW datos.seguridad.ListaModulo( m.descripcion, m.secuencia) "
              + "FROM Modulo m "
              + "JOIN Opcion o ON o.modulo.moduloId= m.moduloId "
              + "WHERE  o.opcionId IN (SELECT  ro.opcion.opcionId FROM Rolopcion ro "
              + "JOIN Rol r ON r.rolId=ro.rol.rolId  "
              + "WHERE ro.rol.rolId=:id1 ) ORDER BY m.secuencia";
        Query q = em.createQuery(query);
        q.setParameter("id1", UsuarioId);        
        return q.getResultList();
    }
}
