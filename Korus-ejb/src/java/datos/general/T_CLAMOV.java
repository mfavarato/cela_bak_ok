/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import datos.existencias.T_NOTCAB;
import java.io.Serializable;
import java.util.Collection;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 *
 * @author Administrador
 */
@Entity
@Table(name = "gen_clamov")
@NamedQueries({
    @NamedQuery(name = "T_CLAMOV.findAll", query = "SELECT t FROM T_CLAMOV t")})
public class T_CLAMOV implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 15)
    @Column(name = "claMov", nullable = false, length = 15)
    private String claMov;
    @Size(max = 45)
    @Column(name = "nomClaMov", length = 45)
    private String nomClaMov;
    @Size(max = 15)
    @Column(name = "tipClaMov", length = 15)
    private String tipClaMov;
    @Column(name = "corClaMov")
    private Integer corClaMov;
    
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "tClamov")
    private Collection<T_NOTCAB> tNOTCABCollection;

    public T_CLAMOV() {
    }

    public T_CLAMOV(String claMov) {
        this.claMov = claMov;
    }

    public String getClaMov() {
        return claMov;
    }

    public void setClaMov(String claMov) {
        this.claMov = claMov;
    }

    public String getNomClaMov() {
        return nomClaMov;
    }

    public void setNomClaMov(String nomClaMov) {
        this.nomClaMov = nomClaMov;
    }

    public String getTipClaMov() {
        return tipClaMov;
    }

    public void setTipClaMov(String tipClaMov) {
        this.tipClaMov = tipClaMov;
    }

    public Collection<T_NOTCAB> getTNOTCABCollection() {
        return tNOTCABCollection;
    }

    public void setTNOTCABCollection(Collection<T_NOTCAB> tNOTCABCollection) {
        this.tNOTCABCollection = tNOTCABCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (claMov != null ? claMov.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof T_CLAMOV)) {
            return false;
        }
        T_CLAMOV other = (T_CLAMOV) object;
        if ((this.claMov == null && other.claMov != null) || (this.claMov != null && !this.claMov.equals(other.claMov))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.existencias.T_CLAMOV[ claMov=" + claMov + " ]";
    }

    public Integer getCorClaMov() {
        return corClaMov;
    }

    public void setCorClaMov(Integer corClaMov) {
        this.corClaMov = corClaMov;
    }
    
}
