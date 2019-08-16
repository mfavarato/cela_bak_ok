/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
import java.util.Collection;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.validation.constraints.Size;
import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author Carla
 */
@Entity
@Table(name = "floor" )
@NamedQueries({
    @NamedQuery(name = "Floor.findAll", query = "SELECT f FROM Floor f")})
public class Floor implements Serializable {

    @OneToMany(mappedBy = "floorfloorId")
    private Collection<Ptovta> ptovtaCollection;

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "floorId", nullable = false)
    private Integer floorId;
    @Size(max = 45)
    @Column(name = "codigo", length = 45)
    public String codigo;
    @Size(max = 45)
    @Column(name = "descripcion", length = 45)
    private String descripcion;
    
    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("floorId", this.floorId);
        jsonObj.put("codigo", this.codigo);
        jsonObj.put("descripcion", this.descripcion);
        return jsonObj;
    }

    public Floor() {
    }

    public Floor(Integer floorId) {
        this.floorId = floorId;
    }

    public Integer getFloorId() {
        return floorId;
    }

    public void setFloorId(Integer floorId) {
        this.floorId = floorId;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (floorId != null ? floorId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Floor)) {
            return false;
        }
        Floor other = (Floor) object;
        if ((this.floorId == null && other.floorId != null) || (this.floorId != null && !this.floorId.equals(other.floorId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Floor[ floorId=" + floorId + " ]";
    }

    public Collection<Ptovta> getPtovtaCollection() {
        return ptovtaCollection;
    }

    public void setPtovtaCollection(Collection<Ptovta> ptovtaCollection) {
        this.ptovtaCollection = ptovtaCollection;
    }

}
