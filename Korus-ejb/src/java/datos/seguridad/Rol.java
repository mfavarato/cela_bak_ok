/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.io.Serializable;
import java.util.Collection;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Size;

/**
 *
 * @author Administrador
 */
@Entity
@Table(name = "se_rol")
@NamedQueries({
    @NamedQuery(name = "Rol.findAll", query = "SELECT r FROM Rol r")})
public class Rol implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "RolId")
    private Integer rolId;
    @Size(max = 255)
    @Column(name = "Descripcion")
    private String descripcion;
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
    
    
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "rol")
    private Collection<Usuariorol> usuariorolCollection;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "rol")
    private Collection<Rolopcion> rolopcionCollection;

    public Rol() {
    }

    public Rol(Integer rolId) {
        this.rolId = rolId;
    }

    public Integer getRolId() {
        return rolId;
    }

    public void setRolId(Integer rolId) {
        this.rolId = rolId;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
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

    public Collection<Usuariorol> getUsuariorolCollection() {
        return usuariorolCollection;
    }

    public void setUsuariorolCollection(Collection<Usuariorol> usuariorolCollection) {
        this.usuariorolCollection = usuariorolCollection;
    }

    public Collection<Rolopcion> getRolopcionCollection() {
        return rolopcionCollection;
    }

    public void setRolopcionCollection(Collection<Rolopcion> rolopcionCollection) {
        this.rolopcionCollection = rolopcionCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (rolId != null ? rolId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Rol)) {
            return false;
        }
        Rol other = (Rol) object;
        if ((this.rolId == null && other.rolId != null) || (this.rolId != null && !this.rolId.equals(other.rolId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.Rol[ rolId=" + rolId + " ]";
    }
}
