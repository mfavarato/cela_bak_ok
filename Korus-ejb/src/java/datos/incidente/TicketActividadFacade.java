/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.Date;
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
public class TicketActividadFacade extends AbstractFacade<TicketActividad> implements TicketActividadFacadeLocal {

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
    public TicketActividadFacade() {
        super(TicketActividad.class);
    }
    public void creaActividad(TicketActividad ticketActividad){
        getEntityManager().persist(ticketActividad);
    }

    public List<TicketActividad> findActividad(Integer ticketId ) {
      Query q = getEntityManager().createQuery("select m from TicketActividad m "
              + "WHERE m.ticketid.ticketId=:id1");
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }    
    public List<TicketActividad> findByEstado(String estado ) {
      Query q = getEntityManager().createQuery("select m from TicketActividad m "
              + "WHERE m.estado=:id1");
              q.setParameter("id1", estado);
        return q.getResultList();        
    }    
    public List<TicketActividad> findActividadPendiente(Integer ticketId ) {
      Query q = getEntityManager().createQuery("select m from TicketActividad m "
              + "WHERE m.ticketid.ticketId=:id1 " );
              q.setParameter("id1", ticketId);
        return q.getResultList();        
    }  
     public List<TicketActividad> findAll() {
      Query q = getEntityManager().createQuery("select o from TicketActividad o ");
      return q.getResultList();
    }  
    public Date maxFecAtn(int ticketid) { // Ultima fecha de atencion  
      Query q = getEntityManager().createQuery("select MAX(t.fecatn) from TicketActividad WHERE t.ticketid.ticketId =:id1 ");
            q.setParameter("id1", ticketid);
            return  (Date) q.getSingleResult() ;
    }   
     public List paraComprar() {
            Query q = getEntityManager().createQuery(
            "SELECT t.ptoVtaptoVtaId.centrocentroId.descripcion, "  //0
            + "t.ptoVtaptoVtaId.roomroomId.descripcion,  "          //1 
            + "t.ptoVtaptoVtaId.centrocentroId.centroId,  "         //2
            + "t.ptoVtaptoVtaId.roomroomId.roomId  "                //3
            + "FROM Ticket t  "
            + "LEFT JOIN t.ptoVtaptoVtaId p "
            + "JOIN t.ticketActividadCollection a "
            + "WHERE a.estado=0 AND t.estadoestadoId.estadoId=100 AND p.contrato='si' "
            + "GROUP BY t.ptoVtaptoVtaId.centrocentroId.centroId,t.ptoVtaptoVtaId.roomroomId.roomId ORDER BY 1 ");
            return q.getResultList();
    }
     public List<TicketActividad> findByCentroRoom(Integer centroId,Integer roomId){
      Query q = getEntityManager().createQuery("select o from TicketActividad o "
            + "JOIN  o.ticketid t " 
            + "JOIN  t.ptoVtaptoVtaId p "
            + "JOIN  t.estadoestadoId e "
            + "WHERE p.centrocentroId.centroId=:id1 AND "
            + "p.roomroomId.roomId=:id2 AND o.estado=0 AND e.estadoId=100  AND p.contrato='si'  " );
              q.setParameter("id1", centroId);
              q.setParameter("id2", roomId);
      return q.getResultList();
    }  
    public List<TicketActividad> listaRecepcionAndroid(Integer ptovtaid ) { // 
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.fecIni, "                                    //[3]
              + "t.ticketId, "                                  //[4]
              + "c.descripcion, " //tipo  de incidencia         //[5]   
              + "i.descripcion, " // incidencia                 //[6]
              + "t.descripcion, "                               //[7]
              + "t.userId,"                                     //[8]
              + "t.estadoestadoId.descripcion,"                  //[9]
              + "a.estado,"                                      //[10] atendido
              + "a.fecrecep"                                     //[11] recepcion
              + " from TicketActividad a "
              + " LEFT JOIN a.ticketid t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE t.estadoestadoId.estadoId < 900 AND  a.estado >= 1 AND t.ptoVtaptoVtaId.ptoVtaId=:id1 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
        q.setParameter("id1", ptovtaid);        
      return q.getResultList();
    }  
}
