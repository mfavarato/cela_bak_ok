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
public interface TipservMaterialFacadeLocal {

    void create(TipservMaterial tipservMaterial);

    void edit(TipservMaterial tipservMaterial);

    void remove(TipservMaterial tipservMaterial);

    TipservMaterial find(Object id);

    List<TipservMaterial> findAll();
    public List<TipservMaterial> findByTipoId(int tipservId) ;
    public void borraMateriales(int tipservId)  ;
    
}
