/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author user
 */
@Local
public interface EmpresamoduloFacadeLocal {

    void create(Empresamodulo empresamodulo);

    void edit(Empresamodulo empresamodulo);

    void remove(Empresamodulo empresamodulo);

    Empresamodulo find(Object id);

    List<Empresamodulo> findAll();
    public List<Empresamodulo> findByEmpresaId(int empresaId) ;
    public void borraEmpresaModulo(int empresaId)  ;
    
}
