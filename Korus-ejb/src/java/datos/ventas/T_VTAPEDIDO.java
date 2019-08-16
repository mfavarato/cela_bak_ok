/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.ventas;

import datos.existencias.T_MAEPRO;
import datos.incidente.Floor;
import java.io.Serializable;
import java.util.Date;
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
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Size;

/**
 *
 * @author wiljo
 */
@Entity
@Table(name = "vta_pedido" )
@NamedQueries({
    @NamedQuery(name = "T_VTAPEDIDO.findAll", query = "SELECT t FROM T_VTAPEDIDO t")})
public class T_VTAPEDIDO implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "idvta_pedido", nullable = false)
    private Integer idvtaPedido;
    @Column(name = "fecped")
    @Temporal(TemporalType.DATE)
    private Date fecped;
    @Column(name = "fecent")
    @Temporal(TemporalType.DATE)
    private Date fecent;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "cantidad", precision = 12)
    private Float cantidad;
    @Size(max = 45)
    @Column(name = "estado", length = 45)
    private String estado;
    @Size(max = 45)
    @Column(name = "ref1", length = 45)
    private String ref1;
    @Size(max = 45)
    @Column(name = "ref2", length = 45)
    private String ref2;
    @Size(max = 45)
    @Column(name = "ref3", length = 45)
    private String ref3;
   
    @JoinColumn(name = "idmarca", referencedColumnName = "floorId")
    @ManyToOne
    private Floor idmarca;

    @JoinColumn(name = "idproducto", referencedColumnName = "codPro")
    @ManyToOne
    private T_MAEPRO idproducto;

    public T_VTAPEDIDO() {
    }

    public T_VTAPEDIDO(Integer idvtaPedido) {
        this.idvtaPedido = idvtaPedido;
    }

    public Integer getIdvtaPedido() {
        return idvtaPedido;
    }

    public void setIdvtaPedido(Integer idvtaPedido) {
        this.idvtaPedido = idvtaPedido;
    }

    public Date getFecped() {
        return fecped;
    }

    public void setFecped(Date fecped) {
        this.fecped = fecped;
    }

    public Float getCantidad() {
        return cantidad;
    }

    public void setCantidad(Float cantidad) {
        this.cantidad = cantidad;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getRef1() {
        return ref1;
    }

    public void setRef1(String ref1) {
        this.ref1 = ref1;
    }

    public String getRef2() {
        return ref2;
    }

    public void setRef2(String ref2) {
        this.ref2 = ref2;
    }

    public String getRef3() {
        return ref3;
    }

    public void setRef3(String ref3) {
        this.ref3 = ref3;
    }

    public T_MAEPRO getIdproducto() {
        return idproducto;
    }

    public void setIdproducto(T_MAEPRO idproducto) {
        this.idproducto = idproducto;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (idvtaPedido != null ? idvtaPedido.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof T_VTAPEDIDO)) {
            return false;
        }
        T_VTAPEDIDO other = (T_VTAPEDIDO) object;
        if ((this.idvtaPedido == null && other.idvtaPedido != null) || (this.idvtaPedido != null && !this.idvtaPedido.equals(other.idvtaPedido))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.ventas.T_VTAPEDIDO[ idvtaPedido=" + idvtaPedido + " ]";
    }

    public Date getFecent() {
        return fecent;
    }

    public void setFecent(Date fecent) {
        this.fecent = fecent;
    }

    public Floor getIdmarca() {
        return idmarca;
    }

    public void setIdmarca(Floor idmarca) {
        this.idmarca = idmarca;
    }
    
}
