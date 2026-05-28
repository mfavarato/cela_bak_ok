/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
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
 * @author user
 */
@Stateless
public class UsuarioempresaFacade extends AbstractFacade<Usuarioempresa> implements UsuarioempresaFacadeLocal {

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
    public UsuarioempresaFacade() {
        super(Usuarioempresa.class);
    }
    public List<Usuarioempresa> findByUsuarioId(int usuarioId) {
      Query q = getEntityManager().createQuery("select t from Usuarioempresa as t "+
              " where t.usuarioempresaPK.usuarioId=:id1 ");
      q.setParameter("id1", usuarioId);
      return q.getResultList();
    }    
    public void borraUsuarios(int usuarioId)  {
        String query = "DELETE FROM Usuarioempresa as o WHERE o.usuarioempresaPK.usuarioId = :id1 "; 
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", usuarioId);
        q.executeUpdate();
    }    
    
}
