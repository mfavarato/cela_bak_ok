/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import datos.seguridad.Usuario;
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
public class PtovtaFacade extends AbstractFacade<Ptovta> implements PtovtaFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }    
// reeempazar em por getEntityManager() */
    public PtovtaFacade() {
        super(Ptovta.class);
    }
    public List<Ticket> findTodos() {
      Query q = em.createQuery("select p from Ptovta p "
              + " ORDER BY p.descripcion");
        return q.getResultList();        
    }
    public List<Ptovta> findBreve() {
      Query q = em.createQuery("select p from Ptovta p "
              + "ORDER BY p.corta");
        return q.getResultList();        
    }
    public List<Ptovta> findcentroRooms(int centroId) {
      Query q = em.createQuery("select p from Ptovta p "
              + " WHERE p.centrocentroId.centroId=:id1"
              + " GROUP BY p.roomroomId.roomId");
        q.setParameter("id1", centroId);        
        return q.getResultList();
    }    
    public List<Ptovta> findcentroRoomFloors(int centroId, int roomId) {
      Query q = em.createQuery("select p from Ptovta p "
              + "WHERE p.centrocentroId.centroId=:id1 AND p.roomroomId.roomId=:id2 " );
        q.setParameter("id1", centroId);        
        q.setParameter("id2", roomId);        
        return q.getResultList();
    }    
    
    public List<Ptovta> findByFloor(int floorId) {
      Query q = em.createQuery("select p from Ptovta p "
              + "WHERE p.floorfloorId.floorId=:id1 " );
        q.setParameter("id1", floorId);        
        return q.getResultList();
    }    
    
    public List<Usuario> findContactos(Integer centroId, Integer roomId, Integer floorId) {
      Query q = em.createQuery("select u from Usuario u "
              + "WHERE (u.centrocentroId.centroId=:id1 OR u.centrocentroId.codigo=:id0)  AND "
              + "(u.roomroomId.roomId=:id2 OR u.roomroomId.codigo=:id0) AND "
              + "(u.floorfloorId.floorId=:id3 OR u.floorfloorId.codigo=:id0) "
              + " ORDER BY u.usuario " );
        q.setParameter("id0", "TOD");        
        q.setParameter("id1", centroId);        
        q.setParameter("id2", roomId);        
        q.setParameter("id3", floorId);        
        return q.getResultList();
    }
    public Ptovta findById(Integer ptovtaId) {
       Query q = em.createQuery("select p from Ptovta as p "+
                " where p.ptoVtaId=:id");
        q.setParameter("id", ptovtaId);
        return (Ptovta) q.getSingleResult();
    }
    public List<Ptovta> findAll() {
      Query q = em.createQuery("select o from Ptovta o "
              + "ORDER BY o.corta");
      return q.getResultList();
    }        
    public Integer findIdByCorta(String corta) {
       Query q = em.createQuery("select p.ptoVtaId from Ptovta as p "+
                " where p.corta=:id");
        q.setParameter("id", corta);
        if (q.getResultList().get(0) != null ) {
            return (Integer) q.getSingleResult() ;
        } else {
            return 0 ;
        }    
    }
    public Ptovta findPoS(Integer centroId, Integer roomId, Integer floorId) {
       Query q = em.createQuery("select p from Ptovta as p "+
                " where p.centrocentroId.centroId=:id1 "
               + "and   p.roomroomId.roomId=:id2 "
               + "and   p.floorfloorId.floorId=:id3");
        q.setParameter("id1", centroId);
        q.setParameter("id2", roomId);
        q.setParameter("id3", floorId);
        return (Ptovta) q.getSingleResult();
    }
}
