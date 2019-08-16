/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
import javax.persistence.EmbeddedId;
import javax.persistence.Entity;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;

/**
 *
 * @author user
 */
@Entity
@Table(name = "lotedet", catalog = "cela", schema = "")
@NamedQueries({
    @NamedQuery(name = "Lotedet.findAll", query = "SELECT l FROM Lotedet l")})
public class Lotedet implements Serializable {

    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected LotedetPK lotedetPK;
    @JoinColumn(name = "loteId", referencedColumnName = "loteId", nullable = false, insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Lotecab lotecab;

    public Lotedet() {
    }

    public Lotedet(LotedetPK lotedetPK) {
        this.lotedetPK = lotedetPK;
    }

    public Lotedet(int loteId, int ticketId) {
        this.lotedetPK = new LotedetPK(loteId, ticketId);
    }

    public LotedetPK getLotedetPK() {
        return lotedetPK;
    }

    public void setLotedetPK(LotedetPK lotedetPK) {
        this.lotedetPK = lotedetPK;
    }

    public Lotecab getLotecab() {
        return lotecab;
    }

    public void setLotecab(Lotecab lotecab) {
        this.lotecab = lotecab;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (lotedetPK != null ? lotedetPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Lotedet)) {
            return false;
        }
        Lotedet other = (Lotedet) object;
        if ((this.lotedetPK == null && other.lotedetPK != null) || (this.lotedetPK != null && !this.lotedetPK.equals(other.lotedetPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Lotedet[ lotedetPK=" + lotedetPK + " ]";
    }
    
}
