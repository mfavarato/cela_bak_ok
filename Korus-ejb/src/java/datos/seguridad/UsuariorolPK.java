/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.io.Serializable;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Embeddable;
import javax.validation.constraints.NotNull;

/**
 *
 * @author Administrador
 */
@Embeddable
public class UsuariorolPK implements Serializable {
    @Basic(optional = false)
    @NotNull
    @Column(name = "UsuarioId")
    private int usuarioId;
    @Basic(optional = false)
    @NotNull
    @Column(name = "RolId")
    private int rolId;

    public UsuariorolPK() {
    }


    public UsuariorolPK(int usuarioId, int rolId) {
        this.usuarioId = usuarioId;
        this.rolId = rolId;
    }

    public int getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(int usuarioId) {
        this.usuarioId = usuarioId;
    }

    public int getRolId() {
        return rolId;
    }

    public void setRolId(int rolId) {
        this.rolId = rolId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (int) usuarioId;
        hash += (int) rolId;
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof UsuariorolPK)) {
            return false;
        }
        UsuariorolPK other = (UsuariorolPK) object;
        if (this.usuarioId != other.usuarioId) {
            return false;
        }
        if (this.rolId != other.rolId) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.UsuariorolPK[ usuarioId=" + usuarioId + ", rolId=" + rolId + " ]";
    }
    
}
