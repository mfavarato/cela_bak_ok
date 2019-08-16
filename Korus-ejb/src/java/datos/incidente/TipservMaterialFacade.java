/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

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
public class TipservMaterialFacade extends AbstractFacade<TipservMaterial> implements TipservMaterialFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public TipservMaterialFacade() {
        super(TipservMaterial.class);
    }
    public List<TipservMaterial> findByTipoId(int tipservId) {
      Query q = em.createQuery("select t from TipservMaterial as t "+
              " where t.tipservMaterialPK.tipservId=:id1 ");
      q.setParameter("id1", tipservId);
      return q.getResultList();
    }    
    public void borraMateriales(int tipservId)  {
        String query = "DELETE FROM TipservMaterial as o WHERE o.tipservMaterialPK.tipservId = :id1 "; 
        Query q = em.createQuery(query);
        q.setParameter("id1", tipservId);
        q.executeUpdate();
    }    
}
