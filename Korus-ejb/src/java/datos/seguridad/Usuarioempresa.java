/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

import java.io.Serializable;
import javax.persistence.EmbeddedId;
import javax.persistence.Entity;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;

/**
 *
 * @author user
 */
@Entity
@Table(name = "se_usuarioempresa", catalog = "cela", schema = "")
@NamedQueries({
    @NamedQuery(name = "Usuarioempresa.findAll", query = "SELECT u FROM Usuarioempresa u")})
public class Usuarioempresa implements Serializable {

    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected UsuarioempresaPK usuarioempresaPK;

    public Usuarioempresa() {
    }

    public Usuarioempresa(UsuarioempresaPK usuarioempresaPK) {
        this.usuarioempresaPK = usuarioempresaPK;
    }

    public Usuarioempresa(int usuarioId, int empresaId) {
        this.usuarioempresaPK = new UsuarioempresaPK(usuarioId, empresaId);
    }

    public UsuarioempresaPK getUsuarioempresaPK() {
        return usuarioempresaPK;
    }

    public void setUsuarioempresaPK(UsuarioempresaPK usuarioempresaPK) {
        this.usuarioempresaPK = usuarioempresaPK;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (usuarioempresaPK != null ? usuarioempresaPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Usuarioempresa)) {
            return false;
        }
        Usuarioempresa other = (Usuarioempresa) object;
        if ((this.usuarioempresaPK == null && other.usuarioempresaPK != null) || (this.usuarioempresaPK != null && !this.usuarioempresaPK.equals(other.usuarioempresaPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.Usuarioempresa[ usuarioempresaPK=" + usuarioempresaPK + " ]";
    }
    
}
