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
 * @author Carla
 */
@Stateless
public class EmpresaFacade  extends AbstractFacade<Empresa> implements EmpresaFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public EmpresaFacade() {
        super(Empresa.class);
    }
    
   public Empresa findById(Integer id) {
       Query q = em.createQuery("select o from Empresa o "+
                " where o.empresaId=:id  ");
        q.setParameter("id", id);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (Empresa)(q.getResultList().get(0));
        }else{
            return null;
        }
    }

    @Override
    public List<Empresa> findAll() {
       Query q = em.createQuery("SELECT o FROM  Empresa o " );
     return (q.getResultList());
    }
        
}
