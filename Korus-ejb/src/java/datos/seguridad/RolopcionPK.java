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
public class RolopcionPK implements Serializable {
    @Basic(optional = false)
    @NotNull
    @Column(name = "RolId")
    private int rolId;
    @Basic(optional = false)
    @NotNull
    @Column(name = "OpcionId")
    private int opcionId;

    public RolopcionPK() {
    }

    public RolopcionPK(int rolId, int opcionId) {
        this.rolId = rolId;
        this.opcionId = opcionId;
    }

    public int getRolId() {
        return rolId;
    }

    public void setRolId(int rolId) {
        this.rolId = rolId;
    }

    public int getOpcionId() {
        return opcionId;
    }

    public void setOpcionId(int opcionId) {
        this.opcionId = opcionId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (int) rolId;
        hash += (int) opcionId;
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof RolopcionPK)) {
            return false;
        }
        RolopcionPK other = (RolopcionPK) object;
        if (this.rolId != other.rolId) {
            return false;
        }
        if (this.opcionId != other.opcionId) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.RolopcionPK[ rolId=" + rolId + ", opcionId=" + opcionId + " ]";
    }
    
}
