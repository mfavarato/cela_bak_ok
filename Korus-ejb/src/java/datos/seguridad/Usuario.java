/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import datos.general.T_TABDET;
import datos.incidente.Centro;
import datos.incidente.Floor;
import datos.incidente.Room;
import java.io.Serializable;
import java.util.Collection;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.Lob;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Size;
import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author Administrador
 */
@Entity
@Table(name = "se_usuario")
@NamedQueries({
    @NamedQuery(name = "Usuario.findAll", query = "SELECT u FROM Usuario u")})
    public class Usuario  implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "UsuarioId")
    private Integer usuarioId;
    @Size(max = 255)
    @Column(name = "ApellidoPaterno")
    private String apellidoPaterno;
    @Size(max = 255)
    @Column(name = "ApellidoMaterno")
    private String apellidoMaterno;
    @Size(max = 255)
    @Column(name = "Nombres")
    private String nombres;
    // @Pattern(regexp="[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?", message="Invalid email")//if the field contains email address consider using this annotation to enforce field validation
    @Size(max = 255)
    @Column(name = "Email")
    private String email;
    @Size(max = 255)
    @Column(name = "EquipoZonalId")
    private String equipoZonalId;
    @Column(name = "EstadoId")
    private Integer estadoId;
    @Column(name = "CreacionUsuarioId")
    private Integer creacionUsuarioId;
    @Column(name = "CreacionFecha")
    @Temporal(TemporalType.TIMESTAMP)
    private Date creacionFecha;
    @Size(max = 255)
    @Column(name = "CreacionTerminal")
    private String creacionTerminal;
    @Column(name = "ModificacionUsuarioId")
    private Integer modificacionUsuarioId;
    @Column(name = "ModificacionFecha")
    @Temporal(TemporalType.TIMESTAMP)
    private Date modificacionFecha;
    @Size(max = 255)
    @Column(name = "ModificacionTerminal")
    private String modificacionTerminal;
    @Size(max = 255)
    @Column(name = "Usuario")
    private String usuario;
    @Size(max = 255)
    @Column(name = "Clave")
    private String clave;
    @Size(max = 255)
    @Column(name = "NombreImagen")
    private String nombreImagen;
    @Lob
    @Basic(fetch = FetchType.LAZY)
    @Column(name="Imagen")    
    private byte[] imagen;
    private int nivel;
    
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "usuario")
    private Collection<Usuariorol> usuariorolCollection;
    
    @JoinColumn(name = "centro_centroId", referencedColumnName = "centroId")
    @ManyToOne
    private Centro centrocentroId;
    @JoinColumn(name = "floor_floorId", referencedColumnName = "floorId")
    @ManyToOne
    private Floor floorfloorId;
    @JoinColumn(name = "room_roomId", referencedColumnName = "roomId")
    @ManyToOne
    private Room roomroomId;    
    @JoinColumn(name = "tabdet_empresaId", referencedColumnName = "id")
    @ManyToOne
    private T_TABDET empresaId;
    private Integer empresa;

    public Usuario() {
    }

    public Usuario(Integer usuarioId) {
        this.usuarioId = usuarioId;
    }

    public Integer getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(Integer usuarioId) {
        this.usuarioId = usuarioId;
    }

    public String getApellidoPaterno() {
        return apellidoPaterno;
    }

    public void setApellidoPaterno(String apellidoPaterno) {
        this.apellidoPaterno = apellidoPaterno;
    }

    public String getApellidoMaterno() {
        return apellidoMaterno;
    }

    public void setApellidoMaterno(String apellidoMaterno) {
        this.apellidoMaterno = apellidoMaterno;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getEquipoZonalId() {
        return equipoZonalId;
    }

    public void setEquipoZonalId(String equipoZonalId) {
        this.equipoZonalId = equipoZonalId;
    }

    public Integer getEstadoId() {
        return estadoId;
    }

    public void setEstadoId(Integer estadoId) {
        this.estadoId = estadoId;
    }

    public Integer getCreacionUsuarioId() {
        return creacionUsuarioId;
    }

    public void setCreacionUsuarioId(Integer creacionUsuarioId) {
        this.creacionUsuarioId = creacionUsuarioId;
    }

    public Date getCreacionFecha() {
        return creacionFecha;
    }

    public void setCreacionFecha(Date creacionFecha) {
        this.creacionFecha = creacionFecha;
    }

    public String getCreacionTerminal() {
        return creacionTerminal;
    }

    public void setCreacionTerminal(String creacionTerminal) {
        this.creacionTerminal = creacionTerminal;
    }

    public Integer getModificacionUsuarioId() {
        return modificacionUsuarioId;
    }

    public void setModificacionUsuarioId(Integer modificacionUsuarioId) {
        this.modificacionUsuarioId = modificacionUsuarioId;
    }

    public Date getModificacionFecha() {
        return modificacionFecha;
    }

    public void setModificacionFecha(Date modificacionFecha) {
        this.modificacionFecha = modificacionFecha;
    }

    public String getModificacionTerminal() {
        return modificacionTerminal;
    }

    public void setModificacionTerminal(String modificacionTerminal) {
        this.modificacionTerminal = modificacionTerminal;
    }

    public String getUsuario() {
        return usuario;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getClave() {
        return clave;
    }

    public void setClave(String clave) {
        this.clave = clave;
    }

    public String getNombreImagen() {
        return nombreImagen;
    }

    public void setNombreImagen(String nombreImagen) {
        this.nombreImagen = nombreImagen;
    }

    public Collection<Usuariorol> getUsuariorolCollection() {
        return usuariorolCollection;
    }

    public void setUsuariorolCollection(Collection<Usuariorol> usuariorolCollection) {
        this.usuariorolCollection = usuariorolCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (usuarioId != null ? usuarioId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Usuario)) {
            return false;
        }
        Usuario other = (Usuario) object;
        if ((this.usuarioId == null && other.usuarioId != null) || (this.usuarioId != null && !this.usuarioId.equals(other.usuarioId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.Usuario[ usuarioId=" + usuarioId + " ]";
    }
     public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("UsuarioId", this.usuarioId);
        jsonObj.put("Usuario", this.usuario);
        jsonObj.put("ApellidoP", this.apellidoPaterno);
        jsonObj.put("ApellidoM", this.apellidoMaterno);
        jsonObj.put("Nombres", this.nombres);
        return jsonObj;
    }

    public byte[] getImagen() {
        return imagen;
    }

    public void setImagen(byte[] imagen) {
        this.imagen = imagen;
    }

    public Centro getCentrocentroId() {
        return centrocentroId;
    }

    public void setCentrocentroId(Centro centrocentroId) {
        this.centrocentroId = centrocentroId;
    }

    public Floor getFloorfloorId() {
        return floorfloorId;
    }

    public void setFloorfloorId(Floor floorfloorId) {
        this.floorfloorId = floorfloorId;
    }

    public Room getRoomroomId() {
        return roomroomId;
    }

    public void setRoomroomId(Room roomroomId) {
        this.roomroomId = roomroomId;
    }

    public T_TABDET getEmpresaId() {
        return empresaId;
    }

    public void setEmpresaId(T_TABDET empresaId) {
        this.empresaId = empresaId;
    }

    public Integer getEmpresa() {
        return empresa;
    }

    public void setEmpresa(Integer empresa) {
        this.empresa = empresa;
    }

    public int getNivel() {
        return nivel;
    }

    public void setNivel(int nivel) {
        this.nivel = nivel;
    }
   
}
