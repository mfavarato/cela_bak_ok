/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import datos.seguridad.Usuario;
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
 * @author Carla
 */
@Stateless
public class PtovtaFacade extends AbstractFacade<Ptovta> implements PtovtaFacadeLocal {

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
    
    public PtovtaFacade() {
        super(Ptovta.class);
    }
    public List<Ticket> findTodos() {
      Query q = getEntityManager().createQuery("select p from Ptovta p "
              + " ORDER BY p.descripcion");
        return q.getResultList();        
    }
    public List<Ptovta> findBreve() {
      Query q = getEntityManager().createQuery("select p from Ptovta p "
              + "ORDER BY p.corta");
        return q.getResultList();        
    }
    public List<Ptovta> findByFloor(int floorId) {
      Query q = getEntityManager().createQuery("select p from Ptovta p "
              + "WHERE p.floorfloorId.floorId=:id1 " );
        q.setParameter("id1", floorId);        
        return q.getResultList();
    }        
    public List<Usuario> findContactos(Integer centroId, Integer roomId, Integer floorId) {
      Query q = getEntityManager().createQuery("select u from Usuario u "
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
       Query q = getEntityManager().createQuery("select p from Ptovta as p "+
                " where p.ptoVtaId=:id");
        q.setParameter("id", ptovtaId);
        return (Ptovta) q.getSingleResult();
    }
    public List<Ptovta> findAll() {
      Query q = getEntityManager().createQuery("select o from Ptovta o "
              + "ORDER BY o.corta");
      return q.getResultList();
    }        
    public Integer findIdByCorta(String corta) {
       Query q = getEntityManager().createQuery("select p.ptoVtaId from Ptovta as p "+
                " where p.corta=:id");
        q.setParameter("id", corta);
        if (q.getResultList().get(0) != null ) {
            return (Integer) q.getSingleResult() ;
        } else {
            return 0 ;
        }    
    }
    public Ptovta findPoS(Integer centroId, Integer roomId, Integer floorId) {
       String query = "select p from Ptovta as p "
               + " where p.centrocentroId.centroId=:id1 "
               + " and   p.roomroomId.roomId=:id2 "
               + " and   p.floorfloorId.floorId=:id3 " ;
        Query q = getEntityManager().createQuery(query);
        q.setParameter("id1", centroId);
        q.setParameter("id2", roomId);
        q.setParameter("id3", floorId);
        return (Ptovta) q.getSingleResult();
    }
    public List<Ptovta> findcentroRooms(Integer centroId) {
      Query q = getEntityManager().createQuery("select p from Ptovta p "
              + " WHERE (p.centrocentroId.centroId=:id1 OR 0 =:id1) "
              + " GROUP BY p.roomroomId.roomId");
        q.setParameter("id1", centroId);        
        return q.getResultList();
    }    
    public List<Ptovta> findcentroRoomFloors(int centroId, int roomId) {
        
      Query q = getEntityManager().createQuery("select p from Ptovta p "
                + " WHERE ( p.centrocentroId.centroId=:id1 OR 0=:id1 ) "
                + " AND   ( (p.roomroomId.roomId=:id2 AND p.roomroomId.roomId!=0) OR 0=:id2 )"
                + " GROUP BY p.floorfloorId.floorId" );   
        q.setParameter("id1", centroId);        
        q.setParameter("id2", roomId);        
        return q.getResultList();
    }            
    public List<Ptovta> findByFiltro(String sw, int centroId, int roomId, int floorId) {
       Query q = getEntityManager().createQuery("select p from Ptovta as p "
                + " WHERE ( (p.centrocentroId.centroId=:id1 AND p.centrocentroId.centroId!=0) OR 0=:id1 )"
                + " AND   ( (p.roomroomId.roomId=:id2       AND p.roomroomId.roomId!=0) OR 0=:id2 )"
                + " AND   ( (p.floorfloorId.floorId=:id3    AND p.floorfloorId.floorId!=0) OR 0=:id3 )"
                //+ " AND   p.contrato=:id4 "
                + " GROUP BY p.corta" );   
        q.setParameter("id1", centroId);
        q.setParameter("id2", roomId);        
        q.setParameter("id3", floorId);        
        //q.setParameter("id4", sw);        
        return q.getResultList();
    }    
}
