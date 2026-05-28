/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import datos.incidente.Tipserv;
import java.io.Serializable;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Size;

/**
 *
 * @author Carla
 */
@Entity
@Table(name = "ticket_actividad" )

public class TicketActividad implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "ticket_actividadId", nullable = false)
    private Integer ticketactividadId;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "canped", precision = 12)
    private Float canped;
    @Size(max = 5)
    @Column(name = "estado", length = 5)
    private String estado;
    
    @Column(name = "fecdiag")    
    @Temporal(TemporalType.DATE)
    private Date fecdiag;

    @Column(name = "fecatn")
    @Temporal(TemporalType.DATE)
    private Date fecatn;
    
    @Column(name = "fecrecep")
    @Temporal(TemporalType.DATE)
    private Date fecrecep;
            
    @Column(name = "observaciones")
    private String observaciones;
    private Double precio;
    private Integer pedido;

    public Double getPrecio() {
        return precio;
    }

    public void setPrecio(Double precio) {
        this.precio = precio;
    }
    
    //&@JoinColumn(name = "ticketid", referencedColumnName = "ticketId")
    @JoinColumn(nullable = true, columnDefinition="integer", name="ticketid")    
    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private Ticket ticketid;
    
    @JoinColumn(name = "tipServId", referencedColumnName = "tipServId")
    @ManyToOne
    private Tipserv tipServId;

    //@JoinColumn(name = "numdoc", referencedColumnName = "dni")
    //@ManyToOne
    //private Dni numdoc;

    public TicketActividad() {
    }

    public TicketActividad(Integer ticketactividadId) {
        this.ticketactividadId = ticketactividadId;
    }

    public Integer getTicketactividadId() {
        return ticketactividadId;
    }

    public void setTicketactividadId(Integer ticketactividadId) {
        this.ticketactividadId = ticketactividadId;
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
        hash += (ticketactividadId != null ? ticketactividadId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof TicketActividad)) {
            return false;
        }
        TicketActividad other = (TicketActividad) object;
        if ((this.ticketactividadId == null && other.ticketactividadId != null) || (this.ticketactividadId != null && !this.ticketactividadId.equals(other.ticketactividadId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.TicketActividad[ ticketactividadId=" + ticketactividadId + " ]";
    }

    public Ticket getTicketid() {
        return ticketid;
    }

    public void setTicketid(Ticket ticketid) {
        this.ticketid = ticketid;
    }

    public Tipserv getTipServId() {
        return tipServId;
    }

    public void setTipServId(Tipserv tipServId) {
        this.tipServId = tipServId;
    }

    public Date getFecdiag() {
        return fecdiag;
    }

    public void setFecdiag(Date fecdiag) {
        this.fecdiag = fecdiag;
    }

    public Date getFecatn() {
        return fecatn;
    }

    public void setFecatn(Date fecatn) {
        this.fecatn = fecatn;
    }

    public Integer getPedido() {
        return pedido;
    }

    public void setPedido(Integer pedido) {
        this.pedido = pedido;
    }

    public Date getFecrecep() {
        return fecrecep;
    }

    public void setFecrecep(Date fecrecep) {
        this.fecrecep = fecrecep;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

}
