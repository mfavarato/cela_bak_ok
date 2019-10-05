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
public interface CategoriaFacadeLocal {

        public void create(Categoria categoria);

        public void edit(Categoria categoria);

    public void remove(Categoria categoria);

    public Categoria find(Object id);

    public List<Categoria> findAll();
    public List<Categoria> findAll_reporte() ; 
    
}
