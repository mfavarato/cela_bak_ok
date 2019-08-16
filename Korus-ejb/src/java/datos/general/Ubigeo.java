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
 * @author user
 */
@Entity
@Table(name = "ubigeo")

public class Ubigeo implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @NotNull
    @Column(name = "idubigeo", nullable = false)
    private Integer idubigeo;
    @Size(max = 45)
    @Column(name = "departamento", length = 45)
    private String departamento;
    @Size(max = 45)
    @Column(name = "provincia", length = 45)
    private String provincia;
    @Size(max = 45)
    @Column(name = "distrito", length = 45)
    private String distrito;
    @Size(max = 120)
    @Column(name = "nombre", length = 120)
    private String nombre;

    public Ubigeo() {
    }

    public Ubigeo(Integer idubigeo) {
        this.idubigeo = idubigeo;
    }

    public Integer getIdubigeo() {
        return idubigeo;
    }

    public void setIdubigeo(Integer idubigeo) {
        this.idubigeo = idubigeo;
    }

    public String getDepartamento() {
        return departamento;
    }

    public void setDepartamento(String departamento) {
        this.departamento = departamento;
    }

    public String getProvincia() {
        return provincia;
    }

    public void setProvincia(String provincia) {
        this.provincia = provincia;
    }

    public String getDistrito() {
        return distrito;
    }

    public void setDistrito(String distrito) {
        this.distrito = distrito;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (idubigeo != null ? idubigeo.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Ubigeo)) {
            return false;
        }
        Ubigeo other = (Ubigeo) object;
        if ((this.idubigeo == null && other.idubigeo != null) || (this.idubigeo != null && !this.idubigeo.equals(other.idubigeo))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.general.Ubigeo[ idubigeo=" + idubigeo + " ]";
    }
    
}
