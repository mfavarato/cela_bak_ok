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
@Table(name = "se_rolopcion")
@NamedQueries({
    @NamedQuery(name = "Rolopcion.findAll", query = "SELECT r FROM Rolopcion r")})
public class Rolopcion implements Serializable {
    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected RolopcionPK rolopcionPK;
    @Column(name = "CreacionFecha")
    @Temporal(TemporalType.TIMESTAMP)
    private Date creacionFecha;
    @JoinColumn(name = "RolId", referencedColumnName = "RolId", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Rol rol;
    @JoinColumn(name = "OpcionId", referencedColumnName = "OpcionId", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Opcion opcion;

    public Rolopcion() {
    }

    public Rolopcion(RolopcionPK rolopcionPK) {
        this.rolopcionPK = rolopcionPK;
    }

    public Rolopcion(int rolId, int opcionId) {
        this.rolopcionPK = new RolopcionPK(rolId, opcionId);
    }

    public RolopcionPK getRolopcionPK() {
        return rolopcionPK;
    }

    public void setRolopcionPK(RolopcionPK rolopcionPK) {
        this.rolopcionPK = rolopcionPK;
    }

    public Date getCreacionFecha() {
        return creacionFecha;
    }

    public void setCreacionFecha(Date creacionFecha) {
        this.creacionFecha = creacionFecha;
    }

    public Rol getRol() {
        return rol;
    }

    public void setRol(Rol rol) {
        this.rol = rol;
    }

    public Opcion getOpcion() {
        return opcion;
    }

    public void setOpcion(Opcion opcion) {
        this.opcion = opcion;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (rolopcionPK != null ? rolopcionPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Rolopcion)) {
            return false;
        }
        Rolopcion other = (Rolopcion) object;
        if ((this.rolopcionPK == null && other.rolopcionPK != null) || (this.rolopcionPK != null && !this.rolopcionPK.equals(other.rolopcionPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.Rolopcion[ rolopcionPK=" + rolopcionPK + " ]";
    }
    
}
