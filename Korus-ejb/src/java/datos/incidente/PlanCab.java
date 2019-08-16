/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
import java.util.Collection;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

/**
 *
 * @author user
 */
@Entity
@Table(name = "plan_cab", catalog = "cela", schema = "")
@NamedQueries({
    @NamedQuery(name = "PlanCab.findAll", query = "SELECT p FROM PlanCab p")})
public class PlanCab implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "planid", nullable = false)
    private Integer planid;
    @Column(name = "desde")
    @Temporal(TemporalType.DATE)
    private Date desde;
    @Column(name = "hasta")
    @Temporal(TemporalType.DATE)
    private Date hasta;
    @Column(name = "fecreg")
    @Temporal(TemporalType.DATE)
    private Date fecreg;
    @Column(name = "estado")
    private Integer estado;
    @Column(name = "fecaut")
    @Temporal(TemporalType.DATE)
    private Date fecaut;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "importe", precision = 12)
    private Float importe;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "planCab")
    private Collection<PlanDet> planDetCollection;

    public PlanCab() {
    }

    public PlanCab(Integer planid) {
        this.planid = planid;
    }

    public Integer getPlanid() {
        return planid;
    }

    public void setPlanid(Integer planid) {
        this.planid = planid;
    }

    public Date getDesde() {
        return desde;
    }

    public void setDesde(Date desde) {
        this.desde = desde;
    }

    public Date getHasta() {
        return hasta;
    }

    public void setHasta(Date hasta) {
        this.hasta = hasta;
    }

    public Date getFecreg() {
        return fecreg;
    }

    public void setFecreg(Date fecreg) {
        this.fecreg = fecreg;
    }

    public Integer getEstado() {
        return estado;
    }

    public void setEstado(Integer estado) {
        this.estado = estado;
    }

    public Date getFecaut() {
        return fecaut;
    }

    public void setFecaut(Date fecaut) {
        this.fecaut = fecaut;
    }

    public Float getImporte() {
        return importe;
    }

    public void setImporte(Float importe) {
        this.importe = importe;
    }

    public Collection<PlanDet> getPlanDetCollection() {
        return planDetCollection;
    }

    public void setPlanDetCollection(Collection<PlanDet> planDetCollection) {
        this.planDetCollection = planDetCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (planid != null ? planid.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof PlanCab)) {
            return false;
        }
        PlanCab other = (PlanCab) object;
        if ((this.planid == null && other.planid != null) || (this.planid != null && !this.planid.equals(other.planid))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.PlanCab[ planid=" + planid + " ]";
    }
    
}
