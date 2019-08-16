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

/**
 *
 * @author user
 */
@Embeddable
public class LotedetPK implements Serializable {

    @Basic(optional = false)
    @NotNull
    @Column(name = "loteId", nullable = false)
    private int loteId;
    @Basic(optional = false)
    @NotNull
    @Column(name = "ticketId", nullable = false)
    private int ticketId;

    public LotedetPK() {
    }

    public LotedetPK(int loteId, int ticketId) {
        this.loteId = loteId;
        this.ticketId = ticketId;
    }

    public int getLoteId() {
        return loteId;
    }

    public void setLoteId(int loteId) {
        this.loteId = loteId;
    }

    public int getTicketId() {
        return ticketId;
    }

    public void setTicketId(int ticketId) {
        this.ticketId = ticketId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (int) loteId;
        hash += (int) ticketId;
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof LotedetPK)) {
            return false;
        }
        LotedetPK other = (LotedetPK) object;
        if (this.loteId != other.loteId) {
            return false;
        }
        if (this.ticketId != other.ticketId) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.LotedetPK[ loteId=" + loteId + ", ticketId=" + ticketId + " ]";
    }
    
}
