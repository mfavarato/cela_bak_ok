/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.general;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author user
 */
@Local
public interface UbigeoFacadeLocal {

    void create(Ubigeo ubigeo);

    void edit(Ubigeo ubigeo);

    void remove(Ubigeo ubigeo);

    Ubigeo find(Object id);

    List<Ubigeo> findAll();
    public List<Ubigeo> findDistritos() ;

    
}
