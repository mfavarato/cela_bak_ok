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
public class PlanDetPK implements Serializable {

    @Basic(optional = false)
    @NotNull
    @Column(name = "planid", nullable = false)
    private int planid;
    @Basic(optional = false)
    @NotNull
    @Column(name = "ticketid", nullable = false)
    private int ticketid;

    public PlanDetPK() {
    }

    public PlanDetPK(int planid, int ticketid) {
        this.planid = planid;
        this.ticketid = ticketid;
    }

    public int getPlanid() {
        return planid;
    }

    public void setPlanid(int planid) {
        this.planid = planid;
    }

    public int getTicketid() {
        return ticketid;
    }

    public void setTicketid(int ticketid) {
        this.ticketid = ticketid;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (int) planid;
        hash += (int) ticketid;
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof PlanDetPK)) {
            return false;
        }
        PlanDetPK other = (PlanDetPK) object;
        if (this.planid != other.planid) {
            return false;
        }
        if (this.ticketid != other.ticketid) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.PlanDetPK[ planid=" + planid + ", ticketid=" + ticketid + " ]";
    }
    
}
