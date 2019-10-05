/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.Date;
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
public class TicketActividadFacade extends AbstractFacade<TicketActividad> implements TicketActividadFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public TicketActividadFacade() {
        super(TicketActividad.class);
    }
    public void creaActividad(TicketActividad ticketActividad){
        em.persist(ticketActividad);
    }

    public List<TicketActividad> findActividad(Integer ticketId ) {
      Query q = em.createQuery("select m from TicketActividad m "
              + "WHERE m.ticketid.ticketId=:id1");
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }    
    public List<TicketActividad> findByEstado(String estado ) {
      Query q = em.createQuery("select m from TicketActividad m "
              + "WHERE m.estado=:id1");
              q.setParameter("id1", estado);
        return q.getResultList();        
    }    
    public List<TicketActividad> findActividadPendiente(Integer ticketId ) {
      Query q = em.createQuery("select m from TicketActividad m "
              + "WHERE m.ticketid.ticketId=:id1 " );
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }  
     public List<TicketActividad> findAll() {
      Query q = em.createQuery("select o from TicketActividad o ");
      return q.getResultList();
    }  
    public Date maxFecAtn(int ticketid) { // Ultima fecha de atencion  
      Query q = em.createQuery("select MAX(t.fecatn) from TicketActividad WHERE t.ticketid.ticketId =:id1 ");
            q.setParameter("id1", ticketid);
            return  (Date) q.getSingleResult() ;
    }   
     public List paraComprar() {
            Query q = em.createQuery(
            "SELECT t.ptoVtaptoVtaId.centrocentroId.descripcion, "  //0
            + "t.ptoVtaptoVtaId.roomroomId.descripcion,  "          //1 
            + "t.ptoVtaptoVtaId.centrocentroId.centroId,  "         //2
            + "t.ptoVtaptoVtaId.roomroomId.roomId  "                //3
            + "FROM Ticket t  "
            + "LEFT JOIN t.ptoVtaptoVtaId p "
            + "JOIN t.ticketActividadCollection a "
            + "WHERE a.estado=0 AND t.estadoestadoId.estadoId=100 AND p.contrato='si' "
            + "GROUP BY t.ptoVtaptoVtaId.centrocentroId.centroId,t.ptoVtaptoVtaId.roomroomId.roomId ");
            return q.getResultList();
    }
     public List<TicketActividad> findByCentroRoom(Integer centroId,Integer roomId){
      Query q = em.createQuery("select o from TicketActividad o "
            + "JOIN  o.ticketid t " 
            + "JOIN  t.ptoVtaptoVtaId p "
            + "JOIN  t.estadoestadoId e "
            + "WHERE p.centrocentroId.centroId=:id1 AND "
            + "p.roomroomId.roomId=:id2 AND o.estado=0 AND e.estadoId=100  AND p.contrato='si'  " );
              q.setParameter("id1", centroId);
              q.setParameter("id2", roomId);
      return q.getResultList();
    }  
     
     
}
