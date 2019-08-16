/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
import javax.persistence.Column;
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
@Table(name = "tipserv_material", catalog = "cela", schema = "")
@NamedQueries({
    @NamedQuery(name = "TipservMaterial.findAll", query = "SELECT t FROM TipservMaterial t")})
public class TipservMaterial implements Serializable {

    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected TipservMaterialPK tipservMaterialPK;
    @Column(name = "cantidad")
    private Integer cantidad;

    public TipservMaterial() {
    }

    public TipservMaterial(TipservMaterialPK tipservMaterialPK) {
        this.tipservMaterialPK = tipservMaterialPK;
    }

    public TipservMaterial(int tipservId, String codprod) {
        this.tipservMaterialPK = new TipservMaterialPK(tipservId, codprod);
    }

    public TipservMaterialPK getTipservMaterialPK() {
        return tipservMaterialPK;
    }

    public void setTipservMaterialPK(TipservMaterialPK tipservMaterialPK) {
        this.tipservMaterialPK = tipservMaterialPK;
    }

    public Integer getCantidad() {
        return cantidad;
    }

    public void setCantidad(Integer cantidad) {
        this.cantidad = cantidad;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (tipservMaterialPK != null ? tipservMaterialPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof TipservMaterial)) {
            return false;
        }
        TipservMaterial other = (TipservMaterial) object;
        if ((this.tipservMaterialPK == null && other.tipservMaterialPK != null) || (this.tipservMaterialPK != null && !this.tipservMaterialPK.equals(other.tipservMaterialPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.TipservMaterial[ tipservMaterialPK=" + tipservMaterialPK + " ]";
    }
    
}
