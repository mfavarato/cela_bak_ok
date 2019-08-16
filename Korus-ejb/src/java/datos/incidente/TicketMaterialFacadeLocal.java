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
public interface TicketMaterialFacadeLocal {

    void create(TicketMaterial ticketMaterial);

    void edit(TicketMaterial ticketMaterial);

    void remove(TicketMaterial ticketMaterial);

    TicketMaterial find(Object id);

    List<TicketMaterial> findAll();

    public List<TicketMaterial> findMaterial(Integer ticketId ) ;
    public List<TicketMaterial> findByEstado(String estado ) ;
    public List<TicketMaterial> findMaterialPendiente(Integer ticketId ) ;
}
