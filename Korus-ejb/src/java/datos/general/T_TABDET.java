/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.general;

import datos.incidente.Ptovta;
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

/**
 *
 * @author Carla
 */
@Entity
@Table(name = "gen_tabdet" )
@NamedQueries({
    @NamedQuery(name = "T_TABDET.findAll", query = "SELECT t FROM T_TABDET t")})
public class T_TABDET implements Serializable {

    @OneToMany(mappedBy = "tipoId")
    private Collection<Ptovta> ptovtaCollection;

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "id", nullable = false)
    private Integer id;
    @Size(max = 15)
    @Column(name = "codtab", length = 15)
    private String codtab;
    @Size(max = 15)
    @Column(name = "codespe", length = 15)
    private String codespe;
    @Size(max = 120)
    @Column(name = "valor", length = 120)
    private String valor;
    @Size(max = 620)
    @Column(name = "funcion", length = 620)
    private String funcion;
    @Column(name = "estado")
    private Integer estado;

    public T_TABDET() {
    }

    public T_TABDET(Integer id) {
        this.id = id;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getCodtab() {
        return codtab;
    }

    public void setCodtab(String codtab) {
        this.codtab = codtab;
    }

    public String getCodespe() {
        return codespe;
    }

    public void setCodespe(String codespe) {
        this.codespe = codespe;
    }

    public String getValor() {
        return valor;
    }

    public void setValor(String valor) {
        this.valor = valor;
    }

    public String getFuncion() {
        return funcion;
    }

    public void setFuncion(String funcion) {
        this.funcion = funcion;
    }

    public Integer getEstado() {
        return estado;
    }

    public void setEstado(Integer estado) {
        this.estado = estado;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (id != null ? id.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof T_TABDET)) {
            return false;
        }
        T_TABDET other = (T_TABDET) object;
        if ((this.id == null && other.id != null) || (this.id != null && !this.id.equals(other.id))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.general.T_TABDET[ id=" + id + " ]";
    }

    public Collection<Ptovta> getPtovtaCollection() {
        return ptovtaCollection;
    }

    public void setPtovtaCollection(Collection<Ptovta> ptovtaCollection) {
        this.ptovtaCollection = ptovtaCollection;
    }
    
}
