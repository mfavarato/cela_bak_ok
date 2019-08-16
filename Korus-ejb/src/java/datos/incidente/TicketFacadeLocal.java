/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.Date;
import java.util.List;
import javax.ejb.Local;
import javax.persistence.EntityManager;

/**
 *
 * @author Carla
 */
@Local
public interface TicketFacadeLocal {
    
    void create(Ticket ticket);

    void edit(Ticket ticket);

    void remove(Ticket ticket);

    Ticket find(Object id);

    List<Ticket> findAll(int limit);

   // antes
    public byte[] getImageAntes(Integer ticketId) ;
    public byte[] getImageAntes1(Integer ticketId) ;
    public byte[] getImageAntes2(Integer ticketId) ;
    public byte[] getImageAntes3(Integer ticketId) ;    
   // despues 
    public byte[] getImageDespues(Integer ticketId) ;
    public byte[] getImageDespues1(Integer ticketId) ;
    public byte[] getImageDespues2(Integer ticketId) ;
    public byte[] getImageDespues3(Integer ticketId) ;
       
    public List<Ticket> findByFechaProgramada(int responsable, Date fecha) ;
    public List<Ticket> findTicketMes(int mes) ;
    public List<Ticket> findTicketsTurno(int mes, String Id) ;
    public List<Ticket> findByEstado(Integer estadoId, int limit);
    public List<Ticket> groupByContactoId() ;
    public List<Ticket> puntosDeVenta(int contactoId);
    public List<Ticket> findByptoVtaId(Integer ptoVtaId, int limit);
    public List<Ticket> findByfinalizar(Integer ptoVtaId, int limit) ;
    public List<Ticket> findNextPos(Integer ticketId, Integer ptoVtaId);
    public List<Ticket> findBackPos(Integer ticketId, Integer ptoVtaId);
    public List<Ticket> findNextRoomFloor(Integer ticketId,Integer centroId,Integer roomId);
    public List<Ticket> findNextCentro(Integer ticketId,Integer centroId);
    public List<Ticket> findByProgramar(int limit) ;
    
    
    public List<Ticket> findVip();
    public List<Ticket> consulta(Date desde, Date hasta, String filtro, int limit) ;
    //public List<Ticket> findByOrden(String fecha);
    public List<Ticket> findByOrden(String fecha, String turno) ;
    public List<Estado> distinctEstados(String desde, String hasta) ;
    public List<Centro> distinctCentros(String desde, String hasta) ;
    public List<Room>   distinctRooms(String desde, String hasta) ;
    public List<Floor> distinctFloors(String desde, String hasta) ;
    public List<Categoria> distinctCategorias(String desde, String hasta) ;
    public List<Clase> distinctClases(String desde, String hasta);
    public List<Tipserv> distinctTipos(String desde, String hasta) ;
    public List<Ticket> findByAnular(int limit) ;
    public List<Ticket> findFinalizados(int limit); 
    public Integer ultimo();
    public List<Ticket> findAtender() ;
    public List<Ticket> listaDiagnosticados();
    public List<Ticket> siguienteFinalizar() ;    
}
