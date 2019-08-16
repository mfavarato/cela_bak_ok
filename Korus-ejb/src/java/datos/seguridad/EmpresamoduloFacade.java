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
public class EmpresamoduloFacade extends AbstractFacade<Empresamodulo> implements EmpresamoduloFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public EmpresamoduloFacade() {
        super(Empresamodulo.class);
    }
    public List<Empresamodulo> findByEmpresaId(int empresaId) {
      Query q = em.createQuery("select t from Empresamodulo as t "+
              " where t.empresaId=:id1 ");
      q.setParameter("id1", empresaId);
      return q.getResultList();
    }    
    public void borraEmpresaModulo(int empresaId)  {
        String query = "DELETE FROM Empresamodulo as o WHERE o.empresaId = :id1 "; 
        Query q = em.createQuery(query);
        q.setParameter("id1", empresaId);
        q.executeUpdate();
    }    
    
}
