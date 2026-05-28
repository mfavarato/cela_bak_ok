/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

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
public class TipservMaterialFacade extends AbstractFacade<TipservMaterial> implements TipservMaterialFacadeLocal {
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
    public TipservMaterialFacade() {
        super(TipservMaterial.class);
    }
    public List<TipservMaterial> findByTipoId(int tipservId) {
      Query q = getEntityManager().createQuery("select t from TipservMaterial as t "+
              " where t.tipservMaterialPK.tipservId=:id1 ");
      q.setParameter("id1", tipservId);
      return q.getResultList();
    }    
    public void borraMateriales(int tipservId)  {
        String query = "DELETE FROM TipservMaterial as o WHERE o.tipservMaterialPK.tipservId = :id1 "; 
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", tipservId);
        q.executeUpdate();
    }    
}
