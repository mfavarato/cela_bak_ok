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
public interface TipservFacadeLocal {

    void create(Tipserv tipserv);

    void edit(Tipserv tipserv);

    void remove(Tipserv tipserv);

    Tipserv find(Object id);

    List<Tipserv> findAll();

    public List<Tipserv> findByClaseId(int claseId) ;
}
