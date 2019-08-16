/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.general;

import java.io.Serializable;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 *
 * @author Administrador
 */
@Entity
@Table(name = "gen_tabsec" )
@NamedQueries({
    @NamedQuery(name = "T_TABSEC.findAll", query = "SELECT t FROM T_TABSEC t")})
public class T_TABSEC implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 10)
    @Column(name = "codSec", nullable = false, length = 10)
    private String codSec;
    @Size(max = 10)
    @Column(name = "codEsp", length = 10)
    private String codEsp;
    @Column(name = "numSec")
    private Integer numSec;

    public T_TABSEC() {
    }

    public T_TABSEC(String codSec) {
        this.codSec = codSec;
    }

    public String getCodSec() {
        return codSec;
    }

    public void setCodSec(String codSec) {
        this.codSec = codSec;
    }

    public String getCodEsp() {
        return codEsp;
    }

    public void setCodEsp(String codEsp) {
        this.codEsp = codEsp;
    }

    public Integer getNumSec() {
        return numSec;
    }

    public void setNumSec(Integer numSec) {
        this.numSec = numSec;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (codSec != null ? codSec.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof T_TABSEC)) {
            return false;
        }
        T_TABSEC other = (T_TABSEC) object;
        if ((this.codSec == null && other.codSec != null) || (this.codSec != null && !this.codSec.equals(other.codSec))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.existencias.T_TABSEC[ codSec=" + codSec + " ]";
    }
    
}
