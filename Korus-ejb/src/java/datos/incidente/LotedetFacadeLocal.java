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
public interface LotedetFacadeLocal {

    void create(Lotedet lotedet);

    void edit(Lotedet lotedet);

    void remove(Lotedet lotedet);

    Lotedet find(Object id);

    List<Lotedet> findAll();
    
}
