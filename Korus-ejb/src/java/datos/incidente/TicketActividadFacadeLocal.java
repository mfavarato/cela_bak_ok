/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.Date;
import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author user
 */
@Local
public interface TicketActividadFacadeLocal {

    void create(TicketActividad ticketActividad);

    void edit(TicketActividad ticketActividad);

    void remove(TicketActividad ticketActividad);

    TicketActividad find(Object id);

    List<TicketActividad> findAll();
    public List<TicketActividad> findActividad(Integer ticketId ) ;
    public List<TicketActividad> findByEstado(String estado ) ;
    public List<TicketActividad> findActividadPendiente(Integer ticketId ) ;
    public void creaActividad(TicketActividad ticketActividad);
    public Date maxFecAtn(int ticketid);      
    public List paraComprar() ;
    public List<TicketActividad> findByCentroRoom(Integer centroId,Integer roomId);
    public List<TicketActividad> listaRecepcionAndroid(Integer ptovtaid ) ;
}
