/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.ejb.Local;
import javax.persistence.EntityManager;

/**
 *
 * @author Carla
 */
@Local
public interface TicketEstadoFacadeLocal {

    void create(TicketEstado ticketEstado);

    void edit(TicketEstado ticketEstado);

    void remove(TicketEstado ticketEstado);

    TicketEstado find(Object id);

    List<TicketEstado> findAll();

    public List<TicketEstado> listaEstado(Integer ticketId ) ;
    
}
