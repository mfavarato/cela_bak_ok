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
import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author Administrador
 */
@Entity
@Table(name = "gen_tipmov")
@NamedQueries({
    @NamedQuery(name = "T_TIPMOV.findAll", query = "SELECT t FROM T_TIPMOV t")})
public class T_TIPMOV implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 15)
    @Column(name = "tipMov", nullable = false, length = 15)
    private String tipMov;
    @Size(max = 45)
    @Column(name = "nomTipMov", length = 45)
    private String nomTipMov;
    @Size(max = 5)
    @Column(name = "claMov", length = 5)
    private String claMov;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "tipMov")
    private Collection<T_NOTCAB> tNOTCABCollection;
    
    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("tipMov", this.tipMov);
        jsonObj.put("claMov", this.claMov);
        jsonObj.put("nomTipMov", this.getNomTipMov());
        return jsonObj;
    }
    

    public T_TIPMOV() {
    }

    public T_TIPMOV(String tipMov) {
        this.tipMov = tipMov;
    }

    public String getTipMov() {
        return tipMov;
    }

    public void setTipMov(String tipMov) {
        this.tipMov = tipMov;
    }

    public String getNomTipMov() {
        return nomTipMov;
    }

    public void setNomTipMov(String nomTipMov) {
        this.nomTipMov = nomTipMov;
    }

    public String getClaMov() {
        return claMov;
    }

    public void setClaMov(String claMov) {
        this.claMov = claMov;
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
        hash += (tipMov != null ? tipMov.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof T_TIPMOV)) {
            return false;
        }
        T_TIPMOV other = (T_TIPMOV) object;
        if ((this.tipMov == null && other.tipMov != null) || (this.tipMov != null && !this.tipMov.equals(other.tipMov))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.existencias.T_TIPMOV[ tipMov=" + tipMov + " ]";
    }
    
}
