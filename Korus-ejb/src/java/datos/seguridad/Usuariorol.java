/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.Column;
import javax.persistence.EmbeddedId;
import javax.persistence.Entity;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

/**
 *
 * @author Administrador
 */
@Entity
@Table(name = "se_usuariorol")
@NamedQueries({
    @NamedQuery(name = "Usuariorol.findAll", query = "SELECT u FROM Usuariorol u")})
public class Usuariorol implements Serializable {
    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected UsuariorolPK usuariorolPK;
    @Column(name = "CreacionFecha")
    @Temporal(TemporalType.TIMESTAMP)
    private Date creacionFecha;
    @JoinColumn(name = "UsuarioId", referencedColumnName = "UsuarioId", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Usuario usuario;
    @JoinColumn(name = "RolId", referencedColumnName = "RolId", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Rol rol;

    public Usuariorol() {
    }

    public Usuariorol(UsuariorolPK usuariorolPK) {
        this.usuariorolPK = usuariorolPK;
    }

    public Usuariorol(int usuarioId, int rolId) {
        this.usuariorolPK = new UsuariorolPK(usuarioId, rolId);
    }

    public UsuariorolPK getUsuariorolPK() {
        return usuariorolPK;
    }

    public void setUsuariorolPK(UsuariorolPK usuariorolPK) {
        this.usuariorolPK = usuariorolPK;
    }

    public Date getCreacionFecha() {
        return creacionFecha;
    }

    public void setCreacionFecha(Date creacionFecha) {
        this.creacionFecha = creacionFecha;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }

    public Rol getRol() {
        return rol;
    }

    public void setRol(Rol rol) {
        this.rol = rol;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (usuariorolPK != null ? usuariorolPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Usuariorol)) {
            return false;
        }
        Usuariorol other = (Usuariorol) object;
        if ((this.usuariorolPK == null && other.usuariorolPK != null) || (this.usuariorolPK != null && !this.usuariorolPK.equals(other.usuariorolPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.Usuariorol[ usuariorolPK=" + usuariorolPK + " ]";
    }
    
}
