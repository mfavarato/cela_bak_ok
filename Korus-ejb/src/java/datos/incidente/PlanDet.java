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
@Table(name = "plan_det", catalog = "cela", schema = "")
@NamedQueries({
    @NamedQuery(name = "PlanDet.findAll", query = "SELECT p FROM PlanDet p")})
public class PlanDet implements Serializable {

    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected PlanDetPK planDetPK;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "importe", precision = 12)
    private Float importe;
    @Column(name = "estado")
    private Integer estado;
    @JoinColumn(name = "planid", referencedColumnName = "planid", nullable = false, insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private PlanCab planCab;

    public PlanDet() {
    }

    public PlanDet(PlanDetPK planDetPK) {
        this.planDetPK = planDetPK;
    }

    public PlanDet(int planid, int ticketid) {
        this.planDetPK = new PlanDetPK(planid, ticketid);
    }

    public PlanDetPK getPlanDetPK() {
        return planDetPK;
    }

    public void setPlanDetPK(PlanDetPK planDetPK) {
        this.planDetPK = planDetPK;
    }

    public Float getImporte() {
        return importe;
    }

    public void setImporte(Float importe) {
        this.importe = importe;
    }

    public Integer getEstado() {
        return estado;
    }

    public void setEstado(Integer estado) {
        this.estado = estado;
    }

    public PlanCab getPlanCab() {
        return planCab;
    }

    public void setPlanCab(PlanCab planCab) {
        this.planCab = planCab;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (planDetPK != null ? planDetPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof PlanDet)) {
            return false;
        }
        PlanDet other = (PlanDet) object;
        if ((this.planDetPK == null && other.planDetPK != null) || (this.planDetPK != null && !this.planDetPK.equals(other.planDetPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.PlanDet[ planDetPK=" + planDetPK + " ]";
    }
    
}
