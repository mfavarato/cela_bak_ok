/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import datos.general.EmpresaFacadeLocal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;


/**
 *
 * @author Carla
 */
@Stateless
public class TicketFacade extends AbstractFacade<Ticket> implements  TicketFacadeLocal {
    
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

    public TicketFacade() {
        super(Ticket.class);
    }    

    
    public Integer ultimo() { //  
      Query q = getEntityManager().createQuery("select MAX(t.ticketId) from Ticket t ");
        if (q.getResultList().get(0) != null ) {
            int siguiente =  (int) q.getSingleResult() ;
            return  siguiente;        
        } else {
            return 1 ;
        }    
    }    
    
    public List<Ticket> findByptoVtaId(Integer ptoVtaId, int limit) { //  reportados por: centro + room + floor
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.ptoVtaptoVtaId.ptoVtaId=:id1 and t.estadoestadoId.estadoId=100 and t.fecprog = null"
              + " ORDER BY t.ticketId DESC " );
      
        q.setParameter("id1", ptoVtaId);        
        return q.setMaxResults(limit).getResultList();
    }    
    public List<Ticket> findByfinalizar(Integer ptoVtaId, int limit) { // autorizados por finalizar
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.ptoVtaptoVtaId.ptoVtaId=:id1 and t.estadoestadoId.estadoId=400"); // programado
        q.setParameter("id1", ptoVtaId);        
        return q.setMaxResults(limit).getResultList();
    }    
   // antes
   public byte[] getImageAntes(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgAntes from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public byte[] getImageAntes1(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgAntes1 from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public byte[] getImageAntes2(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgAntes2 from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public byte[] getImageAntes3(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgAntes3 from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
/// img despues   
   public byte[] getImageDespues(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgDespues from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public byte[] getImageDespues1(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgDespues1 from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public byte[] getImageDespues2(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgDespues2 from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public byte[] getImageDespues3(Integer ticketId) {
       Query q = getEntityManager().createQuery("select o.imgDespues3 from Ticket as o "+
                " where o.ticketId=:id  ");
        q.setParameter("id", ticketId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }
    public List<Ticket> findByFechaProgramada(int responsable, Date fecha) {
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.fecprog=:id2 and t.responsabe=:id1" );
        q.setParameter("id1", responsable);        
        q.setParameter("id2", fecha);        
        return q.getResultList();
    }         
         
    public List<Ticket> findTicketMes(int mes) {
        
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.mes=:id1 and t.estadoestadoId.estadoId in (300,400,900) and EXTRACT(YEAR, t.fecprog))=2019 "
              + "and t.calendario != null and t.fecprog != null " ); // agenda
        q.setParameter("id1", mes);        
        return q.getResultList();
    }         
    public List<Ticket> findTicketsTurno(int mes, String id) {
        
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.mes=:id1 and t.calendario=:id2" );
        q.setParameter("id1", mes);        
        q.setParameter("id2", id);        
        return q.getResultList();
    }         
    public List<Ticket> findByEstado(Integer estadoId, int limit) {
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.estadoestadoId.estadoId=:id1");
        q.setParameter("id1", estadoId);        
        return q.setMaxResults(limit).getResultList();
    }
    public List<Ticket> groupByContactoId() { // programados
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.estadoestadoId.estadoId=400 "
              + "GROUP BY t.ptoVtaptoVtaId.contactoId1 ");
        return q.getResultList();
    }
         
    public List<Ticket> puntosDeVenta(int contactoId) { // programados
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + " WHERE t.estadoestadoId.estadoId=400 "
              + " AND t.ptoVtaptoVtaId.contactoId1=:id1 "
              + " ORDER BY t.ptoVtaptoVtaId.roomroomId.roomId ");
            q.setParameter("id1", contactoId);        
        return q.getResultList();
    }
    public List<Ticket> findNextPos(Integer ticketId, Integer ptoVtaId) { // siguiente
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.ptoVtaptoVtaId.ptoVtaId=:id2 "
              + " and t.estadoestadoId.estadoId=100"
              + " and t.ticketId >:id1 ");
        q.setParameter("id1", ticketId);        
        q.setParameter("id2", ptoVtaId);        
        return q.getResultList();
    }
    public List<Ticket> findNextRoomFloor(Integer ticketId,Integer centroId,Integer roomId) { // reportados por: centro + room
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.ptoVtaptoVtaId.roomroomId.roomId=:id1 and t.ptoVtaptoVtaId.centrocentroId.centroId=:id2 and t.estadoestadoId.estadoId=100"
              + " and t.ticketId !=:id3");
        q.setParameter("id1", roomId);        
        q.setParameter("id2", centroId);        
        q.setParameter("id3", ticketId);        
        return q.getResultList();
    }
    public List<Ticket> findNextCentro(Integer ticketId,Integer centroId) { // reportados por: centro
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.ptoVtaptoVtaId.centrocentroId.centroId=:id1 and t.estadoestadoId.estadoId=100 "
              + " and t.ticketId >:id2"
              + " ORDER BY "
              + " t.ptoVtaptoVtaId.roomroomId.roomId, "
              + " t.ptoVtaptoVtaId.floorfloorId.floorId ");
        q.setParameter("id1", centroId);        
        q.setParameter("id2", ticketId);        
        return q.getResultList();
    }
    
    public List<Ticket> findBackPos(Integer ticketId, Integer ptoVtaId) { // retrocede
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.ptoVtaptoVtaId.ptoVtaId=:id2 "
              + " and t.estadoestadoId.estadoId=100"
              + " and t.ticketId <:id1 ");
        q.setParameter("id1", ticketId);        
        q.setParameter("id2", ptoVtaId);        
        return q.getResultList();
    }
    public List<Ticket> findVip() {
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.userId IN ( select s.valor from T_TABDET s where s.codtab='USER_VIP') ");
        return q.getResultList();
    }
    public List<Ticket> consulta(Date desde, Date hasta, String filtro, int limit) {
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.fecreg >= :id1 AND t.fecreg <= :id2 AND " + filtro );
        q.setParameter("id1", desde);        
        q.setParameter("id2", hasta);              
        return q.setMaxResults(limit).getResultList();
    }
    public List<Ticket> findByOrden(String fecha, String turno) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        try {
            Date fecprog = sdf.parse(fecha);
            Query q = getEntityManager().createQuery("select t from Ticket t "
            + "WHERE t.fecprog=:id1 and t.turno=:id2 and t.estadoestadoId.estadoId=500"
            + " GROUP BY t.responsable" );
            q.setParameter("id1", fecprog);        
            q.setParameter("id2", turno);        
            return q.getResultList();
        } catch (ParseException ex) {
            Logger.getLogger(TicketFacade.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;    
    }         
    public List<Ticket> findByProgramar(int limit) {
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.estadoestadoId.estadoId=:id1 OR  t.estadoestadoId.estadoId=:id2 ");
        q.setParameter("id1", 100);        
        q.setParameter("id2", 300);        
        return q.setMaxResults(limit).getResultList();
    }
    public List<Estado> distinctEstados(String desde, String hasta) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");     
    Query q = getEntityManager().createQuery("select DISTINCT(t.estadoestadoId) from Ticket t " );
        return q.getResultList();
    }
    public List<Centro> distinctCentros(String desde, String hasta) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd"); 
    Query q = getEntityManager().createQuery("select DISTINCT(t.ptoVtaptoVtaId.centrocentroId) from Ticket t ");
        return q.getResultList();
    }
    public List<Room> distinctRooms(String desde, String hasta) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");     
    Query q = getEntityManager().createQuery("select DISTINCT(t.ptoVtaptoVtaId.roomroomId) from Ticket t ");
        return q.getResultList();
    }    
    public List<Floor> distinctFloors(String desde, String hasta) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");     
    Query q = getEntityManager().createQuery("select DISTINCT(t.ptoVtaptoVtaId.floorfloorId) from Ticket t ");
        return q.getResultList();
    }    
    public List<Categoria> distinctCategorias(String desde, String hasta) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");     
    Query q = getEntityManager().createQuery("select DISTINCT(t.tipServtipServId.claseId.categoriaID) FROM Ticket t " );
        return q.getResultList();
    }   
    public List<Clase> distinctClases(String desde, String hasta) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");     
    Query q = getEntityManager().createQuery("select DISTINCT(t.tipServtipServId.claseId) FROM Ticket t ");
        return q.getResultList();
    }    
    public List<Tipserv> distinctTipos(String desde, String hasta) {
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");     
    Query q = getEntityManager().createQuery("select DISTINCT(t.tipServtipServId) FROM Ticket t ");
        return q.getResultList();
    }    
    public List<Ticket> findByAnular(int limit) {
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.estadoestadoId.estadoId!=:id1 ORDER BY t.ticketId DESC   ");
        q.setParameter("id1", 999);        
        return q.setMaxResults(limit).getResultList();
    }
    public List<Ticket> findFinalizados(int limit) {
      Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE t.estadoestadoId.estadoId=:id1 OR t.estadoestadoId.estadoId=:id2 ");
        q.setParameter("id1", 500);        
        q.setParameter("id2", 900);        
        return q.setMaxResults(limit).getResultList();
    }
    public List<Ticket> findAll(int limit) {
      Query q = getEntityManager().createQuery("select o from Ticket o ORDER BY o.ticketId DESC ");
      return q.setMaxResults(limit).getResultList();
    }  
    public List<Ticket> findAtender() {
        Query q = getEntityManager().createQuery("select t from Ticket t "
              + "INNER JOIN TicketActividad a "
              + "WHERE a.estado='0' ");
        return q.getResultList();
    }
    public List<Ticket> listaDiagnosticados() {
        Query q = getEntityManager().createQuery("select t from Ticket t "
              + "WHERE size(t.ticketActividadCollection)>0 AND t.estadoestadoId.estadoId = 100 ");
        return q.getResultList();
    }
    public List<Ticket> siguienteFinalizar() {
        Query q = getEntityManager().createQuery("select t from Ticket t "
              + " WHERE t.estadoestadoId.estadoId<900 and t.fecprog is not null ") ;
        return q.getResultList();
    }
}
