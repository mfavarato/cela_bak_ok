/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.general.T_TABDETFacadeLocal;
import datos.incidente.Centro;
import datos.incidente.Floor;
import datos.incidente.PtovtaFacadeLocal;
import datos.incidente.Room;
import datos.seguridad.ModuloFacadeLocal;
import datos.seguridad.Opcion;
import datos.seguridad.OpcionFacadeLocal;
import datos.seguridad.ParametroFacadeLocal;
import datos.seguridad.Rol;
import datos.seguridad.RolFacadeLocal;
import datos.seguridad.Rolopcion;
import datos.seguridad.RolopcionFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import datos.seguridad.Usuarioempresa;
import datos.seguridad.UsuarioempresaFacadeLocal;
import datos.seguridad.UsuarioempresaPK;
import datos.seguridad.Usuariorol;
import datos.seguridad.UsuariorolFacadeLocal;
import datos.seguridad.UsuariorolPK;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.io.InputStream;
import java.util.Vector;
import org.apache.commons.io.FilenameUtils;
import org.apache.commons.io.IOUtils;
public class Usuario {
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    RolopcionFacadeLocal rolOpcionFacadeLocal = conexion.lookupRolopcionFacadeLocal();
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    UsuariorolFacadeLocal usuarioRolFacadeLocal = conexion.lookupUsuariorolFacadeLocal();
    RolFacadeLocal rolFacadeLocal = conexion.lookupRolFacadeLocal();
    OpcionFacadeLocal opcionFacadeLocal = conexion.lookupOpcionFacadeLocal();
    ModuloFacadeLocal moduloFacadeLocal = conexion.lookupModuloFacadeLocal();
    PtovtaFacadeLocal ptovtaFacadeLocal  = conexion.lookupPtovtaFacadeLocal();
    ParametroFacadeLocal parametroFacadeLocal = conexion.lookupParametroFacadeLocal();
    UsuarioempresaFacadeLocal usuarioempresaFacadeLocal=conexion.lookupUsuarioempresaFacadeLocal();
    
    //Entity
    private datos.seguridad.Usuario usuario = null;
    private Usuarioempresa usuarioempresa = null;
    private UsuarioempresaPK usuarioempresaPK = null;
    private List<Usuarioempresa> usuarioempresas; 

    private String[] empresas = new String[5];  
    
    //otros
    String modo = null;
    private int UsuarioId = 0;
    private int OpcionId = 0;
    private int ModuloId = 0;
    private String filename;
    private FileItem fileItem;
    private InputStream isr;
    private byte[] busuarioImagen;
    private String cod;
    private Integer userid;
    private Integer cia;
    private String user;
    private String usuarioRol;

    public Usuario() {
    }
    //Pantalla Detalle

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            cia=(Integer) session.getAttribute("empresa");
            cod = request.getParameter("cod");
            /*
            usuarioempresas=usuarioempresaFacadeLocal.findByUsuarioId(Integer.parseInt(cod));
            int i = 0; 
            for (Usuarioempresa empresa : usuarioempresas) { 
             empresas[i]= ""+empresa.getUsuarioempresaPK().getEmpresaId();
             i++;
            }
            */
            if (cod == null) {
                usuario = new datos.seguridad.Usuario();
                modo = "Nuevo";
            } else {
                usuario = usuarioFacadeLocal.find(new Integer(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //String[] usuarioEmpresa = new String[5];  
            //cia=(Integer) session.getAttribute("empresa");
            String usuarioNombres = null;
            String usuarioApellidoPaterno = null;
            String usuarioApellidoMaterno = null;
            String usuarioEmail = null;
            String usuarioUsuario = null;
            String usuarioClave = null;
            String usuarioEstadoId = null;
            String usuarioEquipoZonalId = null;
            String usuarioRolId = null;
            String usuarioBorraImagen = null;
            String usuarioPtovta = null;
            Integer usuarioCentro = 0;
            Integer usuarioRoom = 0;
            Integer usuarioFloor = 0;
            Integer usuarioNivel= 0;

            long sizeInBytes = 0;
            boolean isMultipart = ServletFileUpload.isMultipartContent(request);
            if (isMultipart) {
                // Create a factory for disk-based file items
                FileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                 // Set overall request size constraint
                upload.setSizeMax(10000000);           
                List<FileItem> items = upload.parseRequest(request);
                //items.remove(7); // se duplica cmb_usuario_empresa
                Vector<String> result = new Vector<String>();
                for (FileItem item : items) {
                    String name = item.getFieldName();
                    ////System.out.println(name);
                    if (item.isFormField()) {
                        if (name.equals("txt_usuario_nombres")) {
                            usuarioNombres = item.getString();
                        } else if (name.equals("txt_usuario_apellido_paterno")) {
                            usuarioApellidoPaterno = item.getString();
                        } else if (name.equals("txt_usuario_apellido_materno")) {
                            usuarioApellidoMaterno = item.getString();
                        } else if (name.equals("txt_usuario_email")) {
                            usuarioEmail = item.getString();
                        } else if (name.equals("txt_usuario_usuario")) {
                            usuarioUsuario = item.getString();
                        } else if (name.equals("txt_usuario_clave")) {
                            usuarioClave = item.getString();
                        } else if (name.equals("cmb_usuario_rol")) {
                            usuarioRolId = item.getString();
                        } else if (name.equals("cmb_usuario_estadoId")) {
                            usuarioEstadoId = item.getString();
                        } else if (name.equals("cmb_centro") && !item.getString().equals("")) {
                            usuario.setCentrocentroId(new Centro(Integer.parseInt(item.getString())));
                        } else if (name.equals("cmb_room")  && !item.getString().equals("")) {
                            usuario.setRoomroomId(new Room(Integer.parseInt(item.getString())));
                        } else if (name.equals("cmb_floor") && !item.getString().equals("")) {
                            usuario.setFloorfloorId(new Floor(Integer.parseInt(item.getString())));
                        } else if (name.equals("cmb_usuario_empresa")) {
                            result.addElement(item.getString()); // multiselect
                        } else if (name.equals("txt_usuario_nivel")) {
                            usuarioNivel= Integer.parseInt(item.getString());
                        }
                    } else {
                        if (name.equals("fil_usuario_imagen")) {
                            sizeInBytes = item.getSize();
                            if (sizeInBytes > 0) {
                                String filename = FilenameUtils.getName(item.getName());
                                InputStream isr = item.getInputStream();                            
                                byte[] busuarioImagen = IOUtils.toByteArray(isr);
                                usuario.setImagen(busuarioImagen);                        
                                usuario.setNombreImagen(filename);
                            }
                        }
                    }
                }
                String[] userEmp = new String[result.size()];  
                result.copyInto(userEmp);
                //Atributos Simple
                usuario.setNombres(usuarioNombres);
                usuario.setApellidoPaterno(usuarioApellidoPaterno);
                usuario.setApellidoMaterno(usuarioApellidoMaterno);
                usuario.setEmail(usuarioEmail);
                usuario.setUsuario(usuarioUsuario);
                usuario.setClave(usuarioClave);
                usuario.setEstadoId(Integer.parseInt(usuarioEstadoId));
                usuario.setEquipoZonalId(usuarioPtovta);
                usuario.setNivel(usuarioNivel);
                if (usuario.getUsuarioId() == null || usuario.getUsuarioId() == 0) {
                    usuarioFacadeLocal.create(usuario);
                    siguientePagina = "usuarioLista.jsp?resultadoEditar=1";
                } else {
                    usuarioFacadeLocal.edit(usuario);
                    //borra los usuarioRol
                    List<Usuariorol> usuarioRoles = usuarioRolFacadeLocal.findByUsuarioId(usuario.getUsuarioId());
                    for (Usuariorol usuarioRol : usuarioRoles) {
                        usuarioRolFacadeLocal.remove(usuarioRol);
                    }
                    siguientePagina = "usuarioLista.jsp?resultadoEditar=2";
                }
                // borra los usuarioEempresa
                usuarioempresaFacadeLocal.borraUsuarios(usuario.getUsuarioId());
                //agrega los usuarioRol seleccionados
                Usuariorol usuarioRol = new Usuariorol(new UsuariorolPK(usuario.getUsuarioId(), Integer.parseInt(usuarioRolId)));
                usuarioRolFacadeLocal.create(usuarioRol);               
                // agrega los usuarioEempresa
                if(userEmp != null) {
                    for(int i = 0; i < userEmp.length; i++){
                        usuarioempresaPK = new UsuarioempresaPK(usuario.getUsuarioId(),Integer.parseInt(userEmp[i]));                    
                        usuarioempresaFacadeLocal.create(new Usuarioempresa(usuarioempresaPK));
                    }
                }                
                response.sendRedirect(siguientePagina);
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR procesaEditar " + Utiles.getExceptionMessage(ex));
        }

    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.seguridad.Usuario usuarioBorrar = usuarioFacadeLocal.find(Integer.parseInt(request.getParameter("cod")));
            if (usuarioBorrar != null && usuarioBorrar.getUsuarioId() != null && !usuarioBorrar.getUsuarioId().equals("")) {
                usuarioFacadeLocal.remove(usuarioBorrar);
                request.setAttribute("mensaje", "El usuario '" + request.getParameter("cod") + "' fue borrado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    //Getters and Setters

    public String getModo() {
        return modo;
    }

    public datos.seguridad.Usuario getUsuario() {
        return usuario;
    }

    public List getUsuarios() {
        List<datos.seguridad.Usuario> usuarios = usuarioFacadeLocal.findAllFP();
        return usuarios;
    }


    public String getRoles() {
        StringBuffer resultado = new StringBuffer();
        List<Rol> roles = rolFacadeLocal.findAll();
        for (Rol rol : roles) {
            List<Usuariorol> usuariosRoles = usuarioRolFacadeLocal.findByUsuarioId(usuario.getUsuarioId());
            String selected = usuariosRoles != null && usuariosRoles.size() > 0 && ((Usuariorol) usuariosRoles.get(0)).getUsuariorolPK().getRolId() == rol.getRolId() ? "selected" : "";
            resultado.append("<option value='" + rol.getRolId() + "' " + selected + ">" + rol.getDescripcion() + "</option>");
        }
        return resultado.toString();
    }

    public String getDescripcionRol() {
        List<Usuariorol> usuariosRoles = usuarioRolFacadeLocal.findByUsuarioId(UsuarioId);
        if (usuariosRoles != null && usuariosRoles.size() > 0) {
            Usuariorol usuarioRol = (Usuariorol) usuariosRoles.get(0);
            try {
                return rolFacadeLocal.find(usuarioRol.getUsuariorolPK().getRolId()).getDescripcion();
            } catch (Exception e) {
            }
        }
        return "";
    }

    public int getAcceso() {        
        int existe = 0;        
        List<Usuariorol> usuariosRoles = usuarioRolFacadeLocal.findByUsuarioId(UsuarioId);
        if (usuariosRoles != null && usuariosRoles.size() > 0) {
            Usuariorol usuarioRol = (Usuariorol) usuariosRoles.get(0);
            List<Rolopcion> rolOpciones = rolOpcionFacadeLocal.findByRolId(usuarioRol.getUsuariorolPK().getRolId());
            for (Rolopcion rolOpcion : rolOpciones) {
                if (rolOpcion.getRolopcionPK().getOpcionId() == OpcionId) {
                    existe = 1;
                }
            }
        }
        return existe;
    }
    public int getAccesoModulo() {
        int existe = 0;
        List<Usuariorol> usuariosRoles = usuarioRolFacadeLocal.findByUsuarioId(UsuarioId);
        if (usuariosRoles != null && usuariosRoles.size() > 0) {
            Usuariorol usuarioRol = (Usuariorol) usuariosRoles.get(0);
            List<Rolopcion> rolOpciones = rolOpcionFacadeLocal.findByRolId(usuarioRol.getUsuariorolPK().getRolId());
            for (Rolopcion rolOpcion : rolOpciones) {
                Opcion opcion = opcionFacadeLocal.find(rolOpcion.getRolopcionPK().getOpcionId());

                //if (opcion.getModuloId() == ModuloId) {
                //if (opcion.getModuloId() == ModuloId) {
                //    existe = 1;
               // }

            }
        }
        return existe;
    }
    public String getEmpresa() {
        List<Usuariorol> usuariosRoles = usuarioRolFacadeLocal.findByUsuarioId(UsuarioId);
        if (usuariosRoles != null && usuariosRoles.size() > 0) {
            Usuariorol usuarioRol = (Usuariorol) usuariosRoles.get(0);
            try {
                return rolFacadeLocal.find(usuarioRol.getUsuariorolPK().getRolId()).getDescripcion();
            } catch (Exception e) {
            }
        }
        return "";
    }

    /**
     * @return the UsuarioId
     */
    public int getUsuarioId() {
        return UsuarioId;
    }

    /**
     * @param UsuarioId the UsuarioId to set
     */
    public void setUsuarioId(int UsuarioId) {
        this.UsuarioId = UsuarioId;
    }

    /**
     * @return the OpcionId
     */
    public int getOpcionId() {
        return OpcionId;
    }

    public void setOpcionId(int OpcionId) {
        this.OpcionId = OpcionId;
    }
    public int getModuloId() {
        return ModuloId;
    }
    public void setModuloId(int ModuloId) {
        this.ModuloId = ModuloId;
    }   
    public byte[] getBimg() {
        return usuario.getImagen();
    }
    public String getUser(Integer userId ) {
        if (userId != 0) {
            user=usuarioFacadeLocal.findByUsuario(userId).getUsuario();                    
        } else {
           user=""; 
        }
        return user;
    }    

    public String getUsuarioRol(int usuarioId) {
        List<Usuariorol> usuariosRoles = usuarioRolFacadeLocal.findByUsuarioId(usuarioId);
        if (usuariosRoles != null && usuariosRoles.size() > 0) {
            Usuariorol usuarioRol = (Usuariorol) usuariosRoles.get(0);
            try {
                return rolFacadeLocal.find(usuarioRol.getUsuariorolPK().getRolId()).getDescripcion();
            } catch (Exception e) {
            }
        }
        return "";
    }

    public String[] getEmpresas() {
        return empresas;
    }
}
