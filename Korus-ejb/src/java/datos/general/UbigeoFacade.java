/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.general;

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
public class UbigeoFacade extends AbstractFacade<Ubigeo> implements UbigeoFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public UbigeoFacade() {
        super(Ubigeo.class);
    }
    public List<Ubigeo> findDistritos() {
       Query q = getEntityManager().createQuery("SELECT o FROM  Ubigeo o WHERE  o.departamento = :id1"
               + " and o.provincia = :id2" );
                q.setParameter("id1","15");       
                q.setParameter("id2","01");       
     return (q.getResultList());
    }        
}
