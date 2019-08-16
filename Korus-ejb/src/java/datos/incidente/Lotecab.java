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
import javax.validation.constraints.Size;

/**
 *
 * @author user
 */
@Entity
@Table(name = "lotecab", catalog = "cela", schema = "")
@NamedQueries({
    @NamedQuery(name = "Lotecab.findAll", query = "SELECT l FROM Lotecab l")})
public class Lotecab implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "loteId", nullable = false)
    private Integer loteId;
    @Column(name = "fecreg")
    @Temporal(TemporalType.DATE)
    private Date fecreg;
    @Size(max = 120)
    @Column(name = "descripcion", length = 120)
    private String descripcion;
    @Column(name = "fecenv")
    @Temporal(TemporalType.DATE)
    private Date fecenv;
    @Column(name = "fecaprob")
    @Temporal(TemporalType.DATE)
    private Date fecaprob;
    @Size(max = 45)
    @Column(name = "estado", length = 45)
    private String estado;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "lotecab")
    private Collection<Lotedet> lotedetCollection;

    public Lotecab() {
    }

    public Lotecab(Integer loteId) {
        this.loteId = loteId;
    }

    public Integer getLoteId() {
        return loteId;
    }

    public void setLoteId(Integer loteId) {
        this.loteId = loteId;
    }

    public Date getFecreg() {
        return fecreg;
    }

    public void setFecreg(Date fecreg) {
        this.fecreg = fecreg;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Date getFecenv() {
        return fecenv;
    }

    public void setFecenv(Date fecenv) {
        this.fecenv = fecenv;
    }

    public Date getFecaprob() {
        return fecaprob;
    }

    public void setFecaprob(Date fecaprob) {
        this.fecaprob = fecaprob;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Collection<Lotedet> getLotedetCollection() {
        return lotedetCollection;
    }

    public void setLotedetCollection(Collection<Lotedet> lotedetCollection) {
        this.lotedetCollection = lotedetCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (loteId != null ? loteId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Lotecab)) {
            return false;
        }
        Lotecab other = (Lotecab) object;
        if ((this.loteId == null && other.loteId != null) || (this.loteId != null && !this.loteId.equals(other.loteId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Lotecab[ loteId=" + loteId + " ]";
    }
    
}
