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
public interface FloorFacadeLocal {

    void create(Floor floor);

    void edit(Floor floor);

    void remove(Floor floor);

    Floor find(Object id);

    List<Floor> findAll();

    public List<Floor> findTodos();
    
}
