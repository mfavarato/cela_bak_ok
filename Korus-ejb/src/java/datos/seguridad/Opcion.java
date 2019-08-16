/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.seguridad;

import java.io.Serializable;
import java.util.Collection;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.Lob;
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
 * @author Administrador
 */
@Entity
@Table(name = "se_opcion")
//@NamedQueries({@NamedQuery(name = "Opcion.findAll", query = "SELECT o FROM Opcion o")})

public class Opcion implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "OpcionId")
    private Integer opcionId;
    
    @Size(max = 255)
    @Column(name = "Descripcion")
    private String descripcion;
    
    @Size(max = 255)
    @Column(name = "url")
    private String url;
    
    @Size(max = 255)
    @Column(name = "icono")
    private String icono;

    @Lob
    @Basic(fetch = FetchType.LAZY)
    @Column(name="Imagen")    
    private byte[] imagen;
    
    
    @JoinColumn(name = "ModuloId", referencedColumnName = "ModuloId")
    @ManyToOne(optional = false)
    private Modulo modulo;
    
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "opcion")
    private Collection<Rolopcion> rolopcionCollection;
    private Integer itemId;
    private Integer secuencia;
    private Integer estado;

    

    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("OpcionId", this.opcionId);
        jsonObj.put("ModuloId", this.modulo);
        jsonObj.put("Descripcion", this.getDescripcion());
        return jsonObj;
    }
    
    
    public Opcion() {
    }

    public Opcion(Integer opcionId) {
        this.opcionId = opcionId;
    }

    public Integer getOpcionId() {
        return opcionId;
    }

    public void setOpcionId(Integer opcionId) {
        this.opcionId = opcionId;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Modulo getModulo() {
        return modulo;
    }

    public void setModulo(Modulo modulo) {
        this.modulo = modulo;
    }

    public Collection<Rolopcion> getRolopcionCollection() {
        return rolopcionCollection;
    }

    public void setRolopcionCollection(Collection<Rolopcion> rolopcionCollection) {
        this.rolopcionCollection = rolopcionCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (opcionId != null ? opcionId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Opcion)) {
            return false;
        }
        Opcion other = (Opcion) object;
        if ((this.opcionId == null && other.opcionId != null) || (this.opcionId != null && !this.opcionId.equals(other.opcionId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.seguridad.Opcion[ opcionId=" + opcionId + " ]";
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getIcono() {
        return icono;
    }

    public void setIcono(String icono) {
        this.icono = icono;
    }

    public Integer getItemId() {
        return itemId;
    }

    public void setItemId(Integer itemId) {
        this.itemId = itemId;
    }

    public byte[] getImagen() {
        return imagen;
    }

    public void setImagen(byte[] imagen) {
        this.imagen = imagen;
    }

    public Integer getSecuencia() {
        return secuencia;
    }

    public void setSecuencia(Integer secuencia) {
        this.secuencia = secuencia;
    }

    public Integer getEstado() {
        return estado;
    }

    public void setEstado(Integer estado) {
        this.estado = estado;
    }
    
}
