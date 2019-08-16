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
import javax.persistence.Lob;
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
@Table(name = "room" )
@NamedQueries({
    @NamedQuery(name = "Room.findAll", query = "SELECT r FROM Room r")})
public class Room implements Serializable {

    @OneToMany(mappedBy = "roomroomId")
    private Collection<Ptovta> ptovtaCollection;

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "roomId", nullable = false)
    private Integer roomId;
    @Size(max = 45)
    @Column(name = "codigo", length = 45)
    public String codigo;
    @Size(max = 45)
    @Column(name = "descripcion", length = 45)
    private String descripcion;
    private String direccion;
    private Integer idubigeo;
    private String referencia;
    
    @Lob
    private byte[] adjunto1;
    @Lob
    private byte[] adjunto2;
    @Lob
    private byte[] adjunto3;
    @Lob
    private byte[] adjunto4;
    
    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("roomId",     this.roomId);
        jsonObj.put("codigo", this.codigo);
        jsonObj.put("descripcion", this.descripcion);
        return jsonObj;
    }
    
    public Room() {
    }

    public Room(Integer roomId) {
        this.roomId = roomId;
    }

    public Integer getRoomId() {
        return roomId;
    }

    public void setRoomId(Integer roomId) {
        this.roomId = roomId;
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
        hash += (roomId != null ? roomId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Room)) {
            return false;
        }
        Room other = (Room) object;
        if ((this.roomId == null && other.roomId != null) || (this.roomId != null && !this.roomId.equals(other.roomId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Room[ roomId=" + roomId + " ]";
    }

    public Collection<Ptovta> getPtovtaCollection() {
        return ptovtaCollection;
    }

    public void setPtovtaCollection(Collection<Ptovta> ptovtaCollection) {
        this.ptovtaCollection = ptovtaCollection;
    }

    public byte[] getAdjunto1() {
        return adjunto1;
    }

    public void setAdjunto1(byte[] adjunto1) {
        this.adjunto1 = adjunto1;
    }

    public byte[] getAdjunto2() {
        return adjunto2;
    }

    public void setAdjunto2(byte[] adjunto2) {
        this.adjunto2 = adjunto2;
    }

    public byte[] getAdjunto3() {
        return adjunto3;
    }

    public void setAdjunto3(byte[] adjunto3) {
        this.adjunto3 = adjunto3;
    }

    public byte[] getAdjunto4() {
        return adjunto4;
    }

    public void setAdjunto4(byte[] adjunto4) {
        this.adjunto4 = adjunto4;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public Integer getIdubigeo() {
        return idubigeo;
    }

    public void setIdubigeo(Integer idubigeo) {
        this.idubigeo = idubigeo;
    }

    public String getReferencia() {
        return referencia;
    }

    public void setReferencia(String referencia) {
        this.referencia = referencia;
    }
    
}
