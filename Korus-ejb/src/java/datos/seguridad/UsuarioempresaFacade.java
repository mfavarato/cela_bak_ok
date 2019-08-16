/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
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
 * @author user
 */
@Stateless
public class UsuarioempresaFacade extends AbstractFacade<Usuarioempresa> implements UsuarioempresaFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public UsuarioempresaFacade() {
        super(Usuarioempresa.class);
    }
    public List<Usuarioempresa> findByUsuarioId(int usuarioId) {
      Query q = em.createQuery("select t from Usuarioempresa as t "+
              " where t.usuarioempresaPK.usuarioId=:id1 ");
      q.setParameter("id1", usuarioId);
      return q.getResultList();
    }    
    public void borraUsuarios(int usuarioId)  {
        String query = "DELETE FROM Usuarioempresa as o WHERE o.usuarioempresaPK.usuarioId = :id1 "; 
        Query q = em.createQuery(query);
        q.setParameter("id1", usuarioId);
        q.executeUpdate();
    }    
    
}
