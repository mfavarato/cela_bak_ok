/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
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
import javax.persistence.Table;
import javax.validation.constraints.Size;
import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author Carla
 */
@Entity
@Table(name = "tipserv")
@NamedQueries({
    @NamedQuery(name = "Tipserv.findAll", query = "SELECT t FROM Tipserv t")})
public class Tipserv implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "tipServId", nullable = false)
    private Integer tipServId;
    @Size(max = 45)
    @Column(name = "descripcion", length = 45)
    private String descripcion;
    @Size(max = 45)
    @Column(name = "prioridadId", length = 45)
    private Integer prioridadId;
    private Float precio;
    private Float diagnostico;
    
    
    
    @JoinColumn(name = "claseId", referencedColumnName = "claseId")
    @ManyToOne
    private Clase claseId;
    
    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("tipServId",  this.tipServId);
        jsonObj.put("claseId", this.claseId);
        jsonObj.put("descripcion", this.descripcion);
        return jsonObj;
    }
    
    public Tipserv() {
    }

    public Tipserv(Integer tipServId) {
        this.tipServId = tipServId;
    }

    public Integer getTipServId() {
        return tipServId;
    }

    public void setTipServId(Integer tipServId) {
        this.tipServId = tipServId;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Clase getClaseId() {
        return claseId;
    }

    public void setClaseId(Clase claseId) {
        this.claseId = claseId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (tipServId != null ? tipServId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Tipserv)) {
            return false;
        }
        Tipserv other = (Tipserv) object;
        if ((this.tipServId == null && other.tipServId != null) || (this.tipServId != null && !this.tipServId.equals(other.tipServId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Tipserv[ tipServId=" + tipServId + " ]";
    }

    public Integer getPrioridadId() {
        return prioridadId;
    }

    public void setPrioridadId(Integer prioridadId) {
        this.prioridadId = prioridadId;
    }

    public Float getPrecio() {
        return precio;
    }

    public void setPrecio(Float precio) {
        this.precio = precio;
    }

    public Float getDiagnostico() {
        return diagnostico;
    }

    public void setDiagnostico(Float diagnostico) {
        this.diagnostico = diagnostico;
    }
    
}
