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
import javax.persistence.NoResultException;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;
/**
 *
 * @author Administrador
 */
@Stateless
public class OpcionFacade extends AbstractFacade<Opcion> implements OpcionFacadeLocal {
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
    public OpcionFacade() {
        super(Opcion.class);
    }
    public List<Opcion> findAll() {
      Query q = getEntityManager().createQuery("select o from Opcion as o order by o.modulo.moduloId ");
      return q.getResultList();
    }
    
    public List<Opcion> findByModuloId(Modulo modulo) {
      Query q = getEntityManager().createQuery("select o from Opcion as o "+
              " where o.modulo=:id1 and (o.itemId = 0 or o.itemId IS NULL) order by o.secuencia");
      q.setParameter("id1", modulo);
      return q.getResultList();
    }
    
    public List<Opcion> findByStrModuloId(String ModuloId) {
      Query q = getEntityManager().createQuery("select o from Opcion as o "+
              " where o.modulo.moduloId =:id1  order by o.secuencia");
      q.setParameter("id1", Integer.parseInt(ModuloId));
      return q.getResultList();
    }
    public List<Opcion> findByItemId(Opcion opcion) {
      Query q = getEntityManager().createQuery("select o from Opcion as o "+
              " where o.itemId=:id1 order by o.secuencia");
      q.setParameter("id1", opcion.getOpcionId());
      return q.getResultList();
    }
    public Opcion findByModuloIdOpcionId(Integer ModuloId,Integer OpcionId) {
        Query q = getEntityManager().createQuery("select o from Opcion as o "+
                " where o.moduloId=:id1 and o.opcionId=:id2 ");
        q.setParameter("id1", ModuloId);
        q.setParameter("id2", OpcionId);
        
        List<Opcion> opcions = q.getResultList();
        if (opcions != null && opcions.size() > 0) {
            return (Opcion) (opcions.get(0));
        } else {
            return null;
        }
    }
    public String findByOpcionId(Integer itemId) {
      try{
  
      Query q = getEntityManager().createQuery("select o.descripcion from Opcion as o "+
              " where o.opcionId=:id1 ");
        q.setParameter("id1", itemId);
        String opcion = q.getSingleResult().toString();
            return  opcion;
        } catch(NoResultException e) {
            return null;
        }
      } 
   public byte[] getImageByOpcionId(Integer opcionId) {
       Query q = getEntityManager().createQuery("select o.imagen from Opcion as o "+
                " where o.opcionId=:id  ");
        q.setParameter("id", opcionId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }

    
}
