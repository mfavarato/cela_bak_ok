/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.util.List;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Administrador
 */
@Stateless
public class UsuarioFacade extends AbstractFacade<Usuario> implements UsuarioFacadeLocal {
    @Resource
    private SessionContext sessionContext;
    
    @Inject
    private HttpSession httpSession;   
    
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em1;
    @PersistenceContext(unitName = "puma-ejbPU")
    private EntityManager em2;
    
    @Override
    protected EntityManager getEntityManager() {
        if (httpSession.getAttribute("pu").equals("cela-ejbPU")) {
            return em1;
        } else {
            System.out.println("puma-ejbPU");
            return em2;
        }    
    }
    public UsuarioFacade() {
        super(Usuario.class);
    }
        
   public Usuario findByUsuarioClave(String Usuario,String Clave) {
        //String pu = sessionStorage.getAttribute("pu").toString() ;        
        Query q = getEntityManager().createQuery("select o from Usuario as o "+
                " where o.usuario=:id and o.clave=:id2 ");
        q.setParameter("id", Usuario);
        q.setParameter("id2", Clave);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (Usuario) (q.getResultList().get(0));
        }else{
            return null;
        }        
    } 
   public Usuario findByUsuario(Integer Codigo) {
       Query q = getEntityManager().createQuery("select o from Usuario as o "+
                " where o.usuarioId=:id  ");
        q.setParameter("id", Codigo);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (Usuario)(q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public byte[] getImageByUsuarioId(Integer usuarioId) {
       Query q = getEntityManager().createQuery("select o.imagen from Usuario as o "+
                " where o.usuarioId=:id  ");
        q.setParameter("id", usuarioId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (byte[]) (q.getResultList().get(0));
        }else{
            return null;
        }
    }

   
   public List<Usuario> findAllFP() {
        // equipoZonalId=0 cuando no selecciona especialista del combo
        return getEntityManager().createQuery("select object(o) from Usuario as o ORDER BY o.nombres ").getResultList();
    }

    public List<Usuario> findAllPM() {
        // equipoZonalId=0 cuando no selecciona especialista del combo
        return getEntityManager().createQuery("select object(o) from Usuario as o WHERE o.equipoZonalId='0' ").getResultList();
    }
    public List<Usuario> findAllES() {
        // equipoZonalId=0 cuando no selecciona especialista del combo
        return getEntityManager().createQuery("select object(o) from Usuario as o WHERE o.equipoZonalId <> '0' ").getResultList();
    }
    


   public void updateUsuarioClave1Clave2(String usuario,String clave1, String clave2){
       Query q=getEntityManager().createQuery("UPDATE Usuario u SET u.clave=:id WHERE u.usuario=:id1 and u.clave=:id2");
       q.setParameter("id1",usuario);
       q.setParameter("id2", clave1);
       q.setParameter("id", clave2);
       q.executeUpdate();
   }

   public List<Usuario> findUsuarios(String empresaId) {
        Query q = getEntityManager().createQuery("select o from Usuario as o "+
                " where o.empresaId.codespe=:id1 and o.estadoId=:id2 order by o.usuario");
        q.setParameter("id1",empresaId);
        q.setParameter("id2",1);

        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            
            return q.getResultList();
        }else{
            
            return null;
        }
    }
   public Usuario findByFloorId(Integer floorId) {
       Query q = getEntityManager().createQuery("select o from Usuario as o "+
                " where o.floorfloorId.floorId=:id and o.centrocentroId.codigo='TOD' and o.roomroomId.codigo='TOD'  ");
        q.setParameter("id", floorId);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (Usuario)(q.getResultList().get(0));
        }else{
            return null;
        }
    }
   public Usuario findByUser(String user) {
       Query q = getEntityManager().createQuery("select o from Usuario as o "+
                " where o.usuario=:id1 ");
        q.setParameter("id1", user);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (Usuario)(q.getResultList().get(0));
        }else{
            return null;
        }        
    } 
   public Integer findByLogin(String user) {
       Query q = getEntityManager().createQuery("select o.usuarioId from Usuario as o "+
                " where o.usuario=:id1 ");
        q.setParameter("id1", user);
        if(q.getResultList()!=null && q.getResultList()!=null && q.getResultList().size()>0 ){
            return (Integer) (q.getResultList().get(0));
        }else{
            return null;
        }        
    } 
    
}
