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
public class EmpresamoduloFacade extends AbstractFacade<Empresamodulo> implements EmpresamoduloFacadeLocal {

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
    public EmpresamoduloFacade() {
        super(Empresamodulo.class);
    }
    public List<Empresamodulo> findByEmpresaId(int empresaId) {
      Query q = getEntityManager().createQuery("select t from Empresamodulo as t "+
              " where t.empresaId=:id1 ");
      q.setParameter("id1", empresaId);
      return q.getResultList();
    }    
    public void borraEmpresaModulo(int empresaId)  {
        String query = "DELETE FROM Empresamodulo as o WHERE o.empresaId = :id1 "; 
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", empresaId);
        q.executeUpdate();
    }    
    
}
