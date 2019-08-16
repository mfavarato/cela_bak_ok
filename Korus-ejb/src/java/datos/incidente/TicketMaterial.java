/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import datos.existencias.T_MAEPRO;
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
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 *
 * @author Carla
 */
@Entity
@Table(name = "ticket_material" )
@NamedQueries({
    @NamedQuery(name = "TicketMaterial.findAll", query = "SELECT t FROM TicketMaterial t")})
public class TicketMaterial implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "ticket_materialId", nullable = false)
    private Integer ticketmaterialId;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "canped", precision = 12)
    private Float canped;
    @Size(max = 5)
    @Column(name = "estado", length = 5)
    private String estado;
    
    @JoinColumn(name = "ticketid", referencedColumnName = "ticketId")
    @ManyToOne
    private Ticket ticketid;
    
    @JoinColumn(name = "codpro", referencedColumnName = "codPro")
    @ManyToOne
    private T_MAEPRO codpro;

    public TicketMaterial() {
    }

    public TicketMaterial(Integer ticketmaterialId) {
        this.ticketmaterialId = ticketmaterialId;
    }

    public Integer getTicketmaterialId() {
        return ticketmaterialId;
    }

    public void setTicketmaterialId(Integer ticketmaterialId) {
        this.ticketmaterialId = ticketmaterialId;
    }

    public Float getCanped() {
        return canped;
    }

    public void setCanped(Float canped) {
        this.canped = canped;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (ticketmaterialId != null ? ticketmaterialId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof TicketMaterial)) {
            return false;
        }
        TicketMaterial other = (TicketMaterial) object;
        if ((this.ticketmaterialId == null && other.ticketmaterialId != null) || (this.ticketmaterialId != null && !this.ticketmaterialId.equals(other.ticketmaterialId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.TicketMaterial[ ticketmaterialId=" + ticketmaterialId + " ]";
    }

    public T_MAEPRO getCodpro() {
        return codpro;
    }

    public void setCodpro(T_MAEPRO codpro) {
        this.codpro = codpro;
    }

    public Ticket getTicketid() {
        return ticketid;
    }

    public void setTicketid(Ticket ticketid) {
        this.ticketid = ticketid;
    }
    
}
