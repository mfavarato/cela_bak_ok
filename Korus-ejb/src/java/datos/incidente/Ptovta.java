/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import datos.general.T_TABDET;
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
@Table(name = "ptovta" )
public class Ptovta implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "ptoVtaId", nullable = false)
    private Integer ptoVtaId;
    @Size(max = 45)
    @Column(name = "descripcion", length = 45)
    private String descripcion;
    @Size(max = 45)
    @Column(name = "corta", length = 45)
    private String corta;
    @Column(name = "contactoId1")
    private Integer contactoId1;
    @Column(name = "contactoId2")
    private Integer contactoId2;
    @Column(name = "contactoId3")
    private Integer contactoId3;
    @Size(max = 245)
    @Column(name = "codigoQR", length = 245)
    private String codigoQR;
    private String contacto;
    private String prioridad;
    private String varios;
    private Float longitud;
    private Float latitud;
    private String claseId;
    private String contrato;
    private String garantia;
    
    @JoinColumn(name = "centro_centroId", referencedColumnName = "centroId")
    @ManyToOne
    private Centro centrocentroId;
    @JoinColumn(name = "floor_floorId", referencedColumnName = "floorId")
    @ManyToOne
    private Floor floorfloorId;
    @JoinColumn(name = "room_roomId", referencedColumnName = "roomId")
    @ManyToOne
    private Room roomroomId;
    @JoinColumn(name = "tipoId", referencedColumnName = "id")
    @ManyToOne
    private T_TABDET tipoId;
    
    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("roomId", this.roomroomId.getRoomId());
        jsonObj.put("room", this.roomroomId.getDescripcion());
        jsonObj.put("floorId", this.floorfloorId.getFloorId());
        jsonObj.put("floor", this.floorfloorId.getDescripcion());
        jsonObj.put("corta", this.corta);
        jsonObj.put("ptoVtaId", this.ptoVtaId);
        return jsonObj;
    }
    

    public Ptovta() {
    }

    public Ptovta(Integer ptoVtaId) {
        this.ptoVtaId = ptoVtaId;
    }

    public Integer getPtoVtaId() {
        return ptoVtaId;
    }

    public void setPtoVtaId(Integer ptoVtaId) {
        this.ptoVtaId = ptoVtaId;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getCorta() {
        return corta;
    }

    public void setCorta(String corta) {
        this.corta = corta;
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

    public String getCodigoQR() {
        return codigoQR;
    }

    public void setCodigoQR(String codigoQR) {
        this.codigoQR = codigoQR;
    }

    public Centro getCentrocentroId() {
        return centrocentroId;
    }

    public void setCentrocentroId(Centro centrocentroId) {
        this.centrocentroId = centrocentroId;
    }

    public Floor getFloorfloorId() {
        return floorfloorId;
    }

    public void setFloorfloorId(Floor floorfloorId) {
        this.floorfloorId = floorfloorId;
    }

    public Room getRoomroomId() {
        return roomroomId;
    }

    public void setRoomroomId(Room roomroomId) {
        this.roomroomId = roomroomId;
    }

    public T_TABDET getTipoId() {
        return tipoId;
    }

    public void setTipoId(T_TABDET tipoId) {
        this.tipoId = tipoId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (ptoVtaId != null ? ptoVtaId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Ptovta)) {
            return false;
        }
        Ptovta other = (Ptovta) object;
        if ((this.ptoVtaId == null && other.ptoVtaId != null) || (this.ptoVtaId != null && !this.ptoVtaId.equals(other.ptoVtaId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Ptovta[ ptoVtaId=" + ptoVtaId + " ]";
    }

    public String getContacto() {
        return contacto;
    }

    public void setContacto(String contacto) {
        this.contacto = contacto;
    }

    public String getVarios() {
        return varios;
    }

    public void setVarios(String varios) {
        this.varios = varios;
    }

    public Float getLongitud() {
        return longitud;
    }

    public void setLongitud(Float longitud) {
        this.longitud = longitud;
    }

    public Float getLatitud() {
        return latitud;
    }

    public void setLatitud(Float latitud) {
        this.latitud = latitud;
    }

    public String getPrioridad() {
        return prioridad;
    }

    public void setPrioridad(String prioridad) {
        this.prioridad = prioridad;
    }

    public String getContrato() {
        return contrato;
    }

    public void setContrato(String contrato) {
        this.contrato = contrato;
    }

    public String getGarantia() {
        return garantia;
    }

    public void setGarantia(String garantia) {
        this.garantia = garantia;
    }

    public String getClaseId() {
        return claseId;
    }

    public void setClaseId(String claseId) {
        this.claseId = claseId;
    }

    
}
