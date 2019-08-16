/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.io.Serializable;
import java.util.Collection;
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
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Size;
import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author Carla
 */
@Entity
@Table(name = "ticket")
@NamedQueries({
    @NamedQuery(name = "Ticket.findAll", query = "SELECT t FROM Ticket t")})
    public class Ticket implements Serializable {

    @Lob
    @Column(name = "imgAntes")
    private byte[] imgAntes;
    @Lob
    @Column(name = "imgAntes1")
    private byte[] imgAntes1;
    @Lob
    @Column(name = "imgAntes2")
    private byte[] imgAntes2;
    @Lob
    @Column(name = "imgAntes3")
    private byte[] imgAntes3;
    @Lob
    @Column(name = "imgDespues")
    private byte[] imgDespues;
    @Lob
    @Column(name = "imgDespues1")
    private byte[] imgDespues1;
    @Lob
    @Column(name = "imgDespues2")
    private byte[] imgDespues2;
    @Lob
    @Column(name = "imgDespues3")
    private byte[] imgDespues3;
    @Column(name = "fecaut")
    @Temporal(TemporalType.DATE)
    private Date fecaut;
    @Column(name = "fecprog")
    @Temporal(TemporalType.DATE)
    private Date fecprog;
    @Column(name = "fecenv")
    @Temporal(TemporalType.DATE)
    private Date fecenv;
    @Column(name = "fecver")
    @Temporal(TemporalType.DATE)
    private Date fecver;
    @Lob
    @Size(max = 65535)
    @Column(name = "observaciones", length = 65535)
    private String observaciones;
    @Size(max = 45)
    @Column(name = "solicitado", length = 45)
    private String solicitado;
    @Lob
    @Size(max = 65535)
    @Column(name = "materiales", length = 65535)
    private String materiales;
    @Column(name = "flagMateriales")
    private Integer flagMateriales;
    @Column(name = "responsable")
    private Integer responsable;
    @Size(max = 4)
    @Column(name = "calendario", length = 4)
    private String calendario;
    @Size(max = 4)
    @Column(name = "turno", length = 4)
    private String turno;
    @Column(name = "mes")
    private Integer mes;
    @Lob
    @Size(max = 65535)
    @Column(name = "trabajo", length = 65535)
    private String trabajo;
    @Lob
    @Size(max = 65535)
    @Column(name = "realizado", length = 65535)
    private String realizado;
    
    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "ticketId")
    private Integer ticketId;
    @Size(max = 45)
    @Column(name = "incidenteId")
    private Integer incidenteId;
    @Column(name = "categoriaId")
    private Integer categoriaId;
    @Size(max = 45)
    @Column(name = "clase")
    private String clase;
    @Size(max = 255)
    @Column(name = "descripcion")
    private String descripcion;
    @Size(max = 45)
    @Column(name = "userId")
    private String userId;
    
    @Column(name = "fecreg")
    @Temporal(TemporalType.DATE)
    private Date fecreg;
    @Column(name = "fecIni")
    @Temporal(TemporalType.DATE)
    private Date fecIni;
    @Column(name = "fecFin")
    @Temporal(TemporalType.DATE)
    private Date fecFin;
            
    @OneToMany(mappedBy = "ticketticketId")
    private Collection<TicketEstado> ticketEstadoCollection;

    @OneToMany(mappedBy = "ticketid")
    private Collection<TicketActividad> ticketActividadCollection;

    @JoinColumn(name = "estado_estadoId", referencedColumnName = "estadoId")
    @ManyToOne(optional = false)
    public Estado estadoestadoId;
        
    @JoinColumn(name = "prioridad_prioridadId", referencedColumnName = "prioridadId")
    @ManyToOne(optional = false)
    public Prioridad prioridadprioridadId;
    
    @JoinColumn(name = "ptoVta_ptoVtaId", referencedColumnName = "ptoVtaId")
    @ManyToOne(optional = false)
    public Ptovta ptoVtaptoVtaId;
    
    @JoinColumn(name = "tipServ_tipServId", referencedColumnName = "tipServId")
    @ManyToOne(optional = false)
    private Tipserv tipServtipServId;

    public Ticket() {
    }

    public Ticket(Integer ticketId) {
        this.ticketId = ticketId;
    }

    public Integer getTicketId() {
        return ticketId;
    }

    public void setTicketId(Integer ticketId) {
        this.ticketId = ticketId;
    }

    public String getClase() {
        return clase;
    }

    public void setClase(String clase) {
        this.clase = clase;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public byte[] getImgAntes() {
        return imgAntes;
    }

    public void setImgAntes(byte[] imgAntes) {
        this.imgAntes = imgAntes;
    }

    public byte[] getImgDespues() {
        return imgDespues;
    }

    public void setImgDespues(byte[] imgDespues) {
        this.imgDespues = imgDespues;
    }

    public Date getFecreg() {
        return fecreg;
    }

    public void setFecreg(Date fecreg) {
        this.fecreg = fecreg;
    }

    public Date getFecIni() {
        return fecIni;
    }

    public void setFecIni(Date fecIni) {
        this.fecIni = fecIni;
    }

    public Date getFecFin() {
        return fecFin;
    }

    public void setFecFin(Date fecFin) {
        this.fecFin = fecFin;
    }

    public Collection<TicketEstado> getTicketEstadoCollection() {
        return ticketEstadoCollection;
    }

    public void setTicketEstadoCollection(Collection<TicketEstado> ticketEstadoCollection) {
        this.ticketEstadoCollection = ticketEstadoCollection;
    }

    public Estado getEstadoestadoId() {
        return estadoestadoId;
    }

    public void setEstadoestadoId(Estado estadoestadoId) {
        this.estadoestadoId = estadoestadoId;
    }

    public Prioridad getPrioridadprioridadId() {
        return prioridadprioridadId;
    }

    public void setPrioridadprioridadId(Prioridad prioridadprioridadId) {
        this.prioridadprioridadId = prioridadprioridadId;
    }

    public Ptovta getPtoVtaptoVtaId() {
        return ptoVtaptoVtaId;
    }

    public void setPtoVtaptoVtaId(Ptovta ptoVtaptoVtaId) {
        this.ptoVtaptoVtaId = ptoVtaptoVtaId;
    }

    public Tipserv getTipServtipServId() {
        return tipServtipServId;
    }

    public void setTipServtipServId(Tipserv tipServtipServId) {
        this.tipServtipServId = tipServtipServId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (ticketId != null ? ticketId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Ticket)) {
            return false;
        }
        Ticket other = (Ticket) object;
        if ((this.ticketId == null && other.ticketId != null) || (this.ticketId != null && !this.ticketId.equals(other.ticketId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "datos.incidente.Ticket[ ticketId=" + ticketId + " ]";
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public String getSolicitado() {
        return solicitado;
    }

    public void setSolicitado(String solicitado) {
        this.solicitado = solicitado;
    }

    public Date getFecprog() {
        return fecprog;
    }

    public void setFecprog(Date fecprog) {
        this.fecprog = fecprog;
    }

    public String getMateriales() {
        return materiales;
    }

    public void setMateriales(String materiales) {
        this.materiales = materiales;
    }

    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("fecprog",  this.fecprog);
        return jsonObj;
    }

    public Integer getResponsable() {
        return responsable;
    }

    public void setResponsable(Integer responsable) {
        this.responsable = responsable;
    }

    public String getTurno() {
        return turno;
    }

    public void setTurno(String turno) {
        this.turno = turno;
    }

    public String getCalendario() {
        return calendario;
    }

    public void setCalendario(String calendario) {
        this.calendario = calendario;
    }

    public Integer getMes() {
        return mes;
    }

    public void setMes(Integer mes) {
        this.mes = mes;
    }

    public String getTrabajo() {
        return trabajo;
    }

    public void setTrabajo(String trabajo) {
        this.trabajo = trabajo;
    }

    public Date getFecenv() {
        return fecenv;
    }

    public void setFecenv(Date fecenv) {
        this.fecenv = fecenv;
    }

    public Date getFecaut() {
        return fecaut;
    }

    public void setFecaut(Date fecaut) {
        this.fecaut = fecaut;
    }

    public Integer getCategoriaId() {
        return categoriaId;
    }

    public void setCategoriaId(Integer categoriaId) {
        this.categoriaId = categoriaId;
    }

    public Collection<TicketActividad> getTicketMaterialCollection() {
        return ticketActividadCollection;
    }

    public void setTicketMaterialCollection(Collection<TicketActividad> ticketActividadCollection) {
        this.ticketActividadCollection = ticketActividadCollection;
    }

    public String getRealizado() {
        return realizado;
    }

    public void setRealizado(String realizado) {
        this.realizado = realizado;
    }

    public byte[] getImgAntes1() {
        return imgAntes1;
    }

    public void setImgAntes1(byte[] imgAntes1) {
        this.imgAntes1 = imgAntes1;
    }

    public byte[] getImgAntes2() {
        return imgAntes2;
    }

    public void setImgAntes2(byte[] imgAntes2) {
        this.imgAntes2 = imgAntes2;
    }

    public byte[] getImgAntes3() {
        return imgAntes3;
    }

    public void setImgAntes3(byte[] imgAntes3) {
        this.imgAntes3 = imgAntes3;
    }

    public byte[] getImgDespues1() {
        return imgDespues1;
    }

    public void setImgDespues1(byte[] imgDespues1) {
        this.imgDespues1 = imgDespues1;
    }

    public byte[] getImgDespues2() {
        return imgDespues2;
    }

    public void setImgDespues2(byte[] imgDespues2) {
        this.imgDespues2 = imgDespues2;
    }

    public byte[] getImgDespues3() {
        return imgDespues3;
    }

    public void setImgDespues3(byte[] imgDespues3) {
        this.imgDespues3 = imgDespues3;
    }

    public Integer getFlagMateriales() {
        return flagMateriales;
    }

    public void setFlagMateriales(Integer flagMateriales) {
        this.flagMateriales = flagMateriales;
    }

    public Integer getIncidenteId() {
        return incidenteId;
    }

    public void setIncidenteId(Integer incidenteId) {
        this.incidenteId = incidenteId;
    }

    public Collection<TicketActividad> getTicketActividadCollection() {
        return ticketActividadCollection;
    }

    public void setTicketActividadCollection(Collection<TicketActividad> ticketActividadCollection) {
        this.ticketActividadCollection = ticketActividadCollection;
    }

    public Date getFecver() {
        return fecver;
    }

    public void setFecver(Date fecver) {
        this.fecver = fecver;
    }

}
