/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.List;
import javax.ejb.Local;
import javax.persistence.Query;

/**
 *
 * @author Carla
 */
@Local
public interface UsuarioFacadeLocal {

    public void create(Usuario usuario) ;

    public void edit(Usuario usuario) ;

    void remove(Usuario usuario);

    Usuario find(Object id);

    List<Usuario> findAll();

    List<Usuario> findRange(int[] range);

    int count();
   public Usuario findByUsuarioClave(String Usuario,String Clave) ;
   public Usuario findByUsuario(Integer Codigo) ;
   public byte[] getImageByUsuarioId(Integer usuarioId) ;
   public List<Usuario> findAllFP() ;
    public List<Usuario> findAllPM() ; 
    public List<Usuario> findAllES() ;
   public void updateUsuarioClave1Clave2(String usuario,String clave1, String clave2); 
    public List<Usuario> findUsuarios(String empresaId) ;
   public Usuario findByFloorId(Integer floorId) ;
   public Usuario findByUser(String user) ;
   public Integer findByLogin(String user) ;
}
