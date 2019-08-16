/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author user
 */
@Local
public interface ImagenesFacadeLocal {

    void create(Imagenes imagenes);

    void edit(Imagenes imagenes);

    void remove(Imagenes imagenes);

    Imagenes find(Object id);

    List<Imagenes> findAll();
    public List<Imagenes> findByCod(Integer ticketId, Integer tipo) ;
    public List<Imagenes> findByTicketid(Integer ticketId);
    public List<Imagenes> findByPed(Integer numped, Integer tipo);
    
}
