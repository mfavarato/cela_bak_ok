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
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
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
@Table(name = "clase")
@NamedQueries({
    @NamedQuery(name = "Clase.findAll", query = "SELECT c FROM Clase c")})
public class Clase implements Serializable {

    @OneToMany(mappedBy = "claseId")
    private Collection<Tipserv> tipservCollection;

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "claseId", nullable = false)
    private Integer claseId;
    @Size(max = 45)
    @Column(name = "descripcion", length = 45)
    private String descripcion;
    @JoinColumn(name = "categoriaID", referencedColumnName = "categoriaId")
    @ManyToOne
    private Categoria categoriaID;
    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("claseId",     this.claseId);
        jsonObj.put("categoriaId", this.categoriaID);
        jsonObj.put("descripcion", this.descripcion);
        return jsonObj;
    }

    public Clase() {
    }

    public Clase(Integer claseId) {
        this.claseId = claseId;
    }

    public Integer getClaseId() {
        return claseId;
    }

    public void setClaseId(Integer claseId) {
        this.claseId = claseId;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Categoria getCategoriaID() {
        return categoriaID;
    }

    public void setCategoriaID(Categoria categoriaID) {
        this.categoriaID = categoriaID;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (claseId != null ? claseId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Clase)) {
            return false;
        }
        Clase other = (Clase) object;
        if ((this.claseId == null && other.claseId != null) || (this.claseId != null && !this.claseId.equals(other.claseId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Clase[ claseId=" + claseId + " ]";
    }

    public Collection<Tipserv> getTipservCollection() {
        return tipservCollection;
    }

    public void setTipservCollection(Collection<Tipserv> tipservCollection) {
        this.tipservCollection = tipservCollection;
    }
    
}
