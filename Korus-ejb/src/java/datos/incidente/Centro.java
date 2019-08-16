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
@Table(name = "centro", schema="cela" )
@NamedQueries({
    @NamedQuery(name = "Centro.findAll", query = "SELECT c FROM Centro c")})
public class Centro implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "centroId", nullable = false)
    private Integer centroId;
    @Size(max = 45)
    @Column(name = "codigo", length = 45)
    private String codigo;
    @Size(max = 45)
    @Column(name = "descripcion")
    private String descripcion;
    @Size(max = 45)
    @Column(name = "direccion")
    private String direccion;
    @Column(name = "contactoId1")
    private Integer contactoId1;
    @Column(name = "contactoId2")
    private Integer contactoId2;
    @Column(name = "contactoId3")
    private Integer contactoId3;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "latitud", precision = 12)
    private Float latitud;
    @Column(name = "longitud", precision = 12)
    private Float longitud;
   public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("centroId", this.centroId);
        jsonObj.put("codigo", this.codigo);
        jsonObj.put("descripcion", this.descripcion);
        return jsonObj;
    }    
 
    public Centro() {
    }

    public Centro(Integer centroId) {
        this.centroId = centroId;
    }

    public Integer getCentroId() {
        return centroId;
    }

    public void setCentroId(Integer centroId) {
        this.centroId = centroId;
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

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public Integer getContactoId1() {
        return contactoId1;
    }

    public void setContactoId1(Integer contactoId1) {
        this.contactoId1 = contactoId1;
    }

    public Integer getContactoId2() {
        return contactoId2;
    }

    public void setContactoId2(Integer contactoId2) {
        this.contactoId2 = contactoId2;
    }

    public Integer getContactoId3() {
        return contactoId3;
    }

    public void setContactoId3(Integer contactoId3) {
        this.contactoId3 = contactoId3;
    }

    public Float getLatitud() {
        return latitud;
    }

    public void setLatitud(Float latitud) {
        this.latitud = latitud;
    }

    public Float getLongitud() {
        return longitud;
    }

    public void setLongitud(Float longitud) {
        this.longitud = longitud;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (centroId != null ? centroId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Centro)) {
            return false;
        }
        Centro other = (Centro) object;
        if ((this.centroId == null && other.centroId != null) || (this.centroId != null && !this.centroId.equals(other.centroId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Centro[ centroId=" + centroId + " ]";
    }
    
}
