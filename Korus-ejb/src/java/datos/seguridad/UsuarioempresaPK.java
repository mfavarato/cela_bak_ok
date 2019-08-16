/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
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
 * @author user
 */
@Embeddable
public class UsuarioempresaPK implements Serializable {

    @Basic(optional = false)
    @NotNull
    @Column(name = "usuarioId", nullable = false)
    private int usuarioId;
    @Basic(optional = false)
    @NotNull
    @Column(name = "empresaId", nullable = false)
    private int empresaId;

    public UsuarioempresaPK() {
    }

    public UsuarioempresaPK(int usuarioId, int empresaId) {
        this.usuarioId = usuarioId;
        this.empresaId = empresaId;
    }

    public int getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(int usuarioId) {
        this.usuarioId = usuarioId;
    }

    public int getEmpresaId() {
        return empresaId;
    }

    public void setEmpresaId(int empresaId) {
        this.empresaId = empresaId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (int) usuarioId;
        hash += (int) empresaId;
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof UsuarioempresaPK)) {
            return false;
        }
        UsuarioempresaPK other = (UsuarioempresaPK) object;
        if (this.usuarioId != other.usuarioId) {
            return false;
        }
        if (this.empresaId != other.empresaId) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.UsuarioempresaPK[ usuarioId=" + usuarioId + ", empresaId=" + empresaId + " ]";
    }
    
}
