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
 * @author Carla
 */
@Local
public interface CentroFacadeLocal {

    void create(Centro centro);

    void edit(Centro centro);

    void remove(Centro centro);

    Centro find(Object id);
    public  List<Centro> findAll();

}
