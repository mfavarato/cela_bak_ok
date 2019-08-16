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
import javax.persistence.Id;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 *
 * @author Carla
 */
@Entity
@Table(name = "contacto" )
@NamedQueries({
    @NamedQuery(name = "Contacto.findAll", query = "SELECT c FROM Contacto c")})
public class Contacto implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @NotNull
    @Column(name = "contactoId", nullable = false)
    private Integer contactoId;
    @Size(max = 45)
    @Column(name = "paterno", length = 45)
    private String paterno;
    @Size(max = 45)
    @Column(name = "materno", length = 45)
    private String materno;
    @Size(max = 45)
    @Column(name = "nombres", length = 45)
    private String nombres;
    @Size(max = 45)
    @Column(name = "empresa", length = 45)
    private String empresa;
    @Size(max = 45)
    @Column(name = "cargo", length = 45)
    private String cargo;
    @Size(max = 45)
    @Column(name = "telefono1", length = 45)
    private String telefono1;
    @Size(max = 45)
    @Column(name = "telefono2", length = 45)
    private String telefono2;
    @Size(max = 45)
    @Column(name = "email1", length = 45)
    private String email1;
    @Size(max = 45)
    @Column(name = "email2", length = 45)
    private String email2;

    public Contacto() {
    }

    public Contacto(Integer contactoId) {
        this.contactoId = contactoId;
    }

    public Integer getContactoId() {
        return contactoId;
    }

    public void setContactoId(Integer contactoId) {
        this.contactoId = contactoId;
    }

    public String getPaterno() {
        return paterno;
    }

    public void setPaterno(String paterno) {
        this.paterno = paterno;
    }

    public String getMaterno() {
        return materno;
    }

    public void setMaterno(String materno) {
        this.materno = materno;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getEmpresa() {
        return empresa;
    }

    public void setEmpresa(String empresa) {
        this.empresa = empresa;
    }

    public String getCargo() {
        return cargo;
    }

    public void setCargo(String cargo) {
        this.cargo = cargo;
    }

    public String getTelefono1() {
        return telefono1;
    }

    public void setTelefono1(String telefono1) {
        this.telefono1 = telefono1;
    }

    public String getTelefono2() {
        return telefono2;
    }

    public void setTelefono2(String telefono2) {
        this.telefono2 = telefono2;
    }

    public String getEmail1() {
        return email1;
    }

    public void setEmail1(String email1) {
        this.email1 = email1;
    }

    public String getEmail2() {
        return email2;
    }

    public void setEmail2(String email2) {
        this.email2 = email2;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (contactoId != null ? contactoId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Contacto)) {
            return false;
        }
        Contacto other = (Contacto) object;
        if ((this.contactoId == null && other.contactoId != null) || (this.contactoId != null && !this.contactoId.equals(other.contactoId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Contacto[ contactoId=" + contactoId + " ]";
    }
    
}
