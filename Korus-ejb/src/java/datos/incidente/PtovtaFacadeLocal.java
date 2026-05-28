/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import datos.seguridad.Usuario;
import java.util.List;
import javax.ejb.Local;
import javax.persistence.EntityManager;

/**
 *
 * @author Carla
 */
@Local
public interface PtovtaFacadeLocal {

    void create(Ptovta ptovta);

    void edit(Ptovta ptovta);

    void remove(Ptovta ptovta);

    Ptovta find(Object id);

    List<Ptovta> findAll();

    public List<Ticket> findTodos() ;
    public List<Ptovta> findcentroRooms(Integer centroId) ;
    public List<Ptovta> findcentroRoomFloors(int centroId, int roomId) ;
    public List<Usuario> findContactos(Integer centro, Integer room, Integer floor) ;
    public List<Ptovta> findBreve() ;
    public List<Ptovta> findByFloor(int floorId) ;
    public Ptovta findById(Integer ptovtaId) ;
    public Integer findIdByCorta(String corta) ;
    public Ptovta findPoS(Integer centroId, Integer roomId, Integer floorId) ;
    public List<Ptovta> findByFiltro(String sw, int centroId, int roomId, int floorId) ;
}
