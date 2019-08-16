/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Embeddable;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 *
 * @author user
 */
@Embeddable
public class TipservMaterialPK implements Serializable {

    @Basic(optional = false)
    @NotNull
    @Column(name = "tipservId", nullable = false)
    private int tipservId;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 15)
    @Column(name = "codprod", nullable = false, length = 15)
    private String codprod;

    public TipservMaterialPK() {
    }

    public TipservMaterialPK(int tipservId, String codprod) {
        this.tipservId = tipservId;
        this.codprod = codprod;
    }

    public int getTipservId() {
        return tipservId;
    }

    public void setTipservId(int tipservId) {
        this.tipservId = tipservId;
    }

    public String getCodprod() {
        return codprod;
    }

    public void setCodprod(String codprod) {
        this.codprod = codprod;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (int) tipservId;
        hash += (codprod != null ? codprod.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof TipservMaterialPK)) {
            return false;
        }
        TipservMaterialPK other = (TipservMaterialPK) object;
        if (this.tipservId != other.tipservId) {
            return false;
        }
        if ((this.codprod == null && other.codprod != null) || (this.codprod != null && !this.codprod.equals(other.codprod))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.TipservMaterialPK[ tipservId=" + tipservId + ", codprod=" + codprod + " ]";
    }
    
}
