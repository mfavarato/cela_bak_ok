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
public interface UsuarioempresaFacadeLocal {

    void create(Usuarioempresa usuarioempresa);

    void edit(Usuarioempresa usuarioempresa);

    void remove(Usuarioempresa usuarioempresa);

    Usuarioempresa find(Object id);

    List<Usuarioempresa> findAll();
    public List<Usuarioempresa> findByUsuarioId(int usuarioId) ;
    public void borraUsuarios(int usuarioId)  ;
    
}
