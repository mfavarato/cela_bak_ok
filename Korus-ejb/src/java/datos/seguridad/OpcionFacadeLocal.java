/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author Administrador
 */
@Local
public interface OpcionFacadeLocal {

    void create(Opcion opcion);

    void edit(Opcion opcion);

    void remove(Opcion opcion);

    Opcion find(Object id);

    List<Opcion> findRange(int[] range);

    int count();
    
    public List<Opcion> findAll();
    public List<Opcion> findByModuloId(Modulo modulo);
    public List<Opcion> findByStrModuloId(String ModuloId);    
    public List<Opcion> findByItemId(Opcion opcion);
    public Opcion findByModuloIdOpcionId(Integer ModuloId, Integer OpcionId);
    public String findByOpcionId(Integer ItemId);
    public byte[] getImageByOpcionId(Integer opcionId) ;
    
}
