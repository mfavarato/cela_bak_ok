/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.Lob;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.NotNull;
import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author user
 */
@Entity
@Table(name = "imagenes")
@NamedQueries({
    @NamedQuery(name = "Imagenes.findAll", query = "SELECT i FROM Imagenes i")})
public class Imagenes implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @NotNull
    @Column(name = "imagenid", nullable = false)
    private Integer imagenid;
    @Lob
    @Column(name = "imagen")
    private byte[] imagen;
    private Integer tipo;
    private Integer numped;
    private String base64; 
    private String descripcion; 
    @Temporal(TemporalType.DATE)
    private Date fecha;
    private Integer defa;

    
    @JoinColumn(name = "ticketid", referencedColumnName = "ticketId")
    @ManyToOne
    private Ticket ticketid;

    public Imagenes() {
    }

    public Imagenes(Integer imagenid) {
        this.imagenid = imagenid;
    }

    public Integer getImagenid() {
        return imagenid;
    }

    public void setImagenid(Integer imagenid) {
        this.imagenid = imagenid;
    }

    public byte[] getImagen() {
        return imagen;
    }

    public void setImagen(byte[] imagen) {
        this.imagen = imagen;
    }

    public Ticket getTicketid() {
        return ticketid;
    }

    public void setTicketid(Ticket ticketid) {
        this.ticketid = ticketid;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (imagenid != null ? imagenid.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Imagenes)) {
            return false;
        }
        Imagenes other = (Imagenes) object;
        if ((this.imagenid == null && other.imagenid != null) || (this.imagenid != null && !this.imagenid.equals(other.imagenid))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Imagenes[ imagenid=" + imagenid + " ]";
    }
     public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("Imagen", this.imagen);
        return jsonObj;
    }

    public Integer getTipo() {
        return tipo;
    }

    public void setTipo(Integer tipo) {
        this.tipo = tipo;
    }

    public String getBase64() {
        return base64;
    }

    public void setBase64(String base64) {
        this.base64 = base64;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Date getFecha() {
        return fecha;
    }

    public void setFecha(Date fecha) {
        this.fecha = fecha;
    }

    public Integer getDefa() {
        return defa;
    }

    public void setDefa(Integer defa) {
        this.defa = defa;
    }

    public Integer getNumped() {
        return numped;
    }

    public void setNumped(Integer numped) {
        this.numped = numped;
    }
    
}
