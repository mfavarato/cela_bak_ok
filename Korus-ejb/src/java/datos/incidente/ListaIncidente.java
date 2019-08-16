/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
/**
 *
 * @author user
 */
@Stateless
public class ListaIncidente implements ListaIncidenteLocal {
    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;
    protected EntityManager getEntityManager() {
        return em;
    }    
    public List<Object[]> listaReportados() { //  reportados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.fecIni, "                                    //[3]
              + "t.ticketId, "                                  //[4]
              + "c.descripcion, " //tipo  de incidencia         //[5]   
              + "i.descripcion, " // incidencia                 //[6]
              + "t.descripcion, "                               //[7]
              + "t.userId,"                                     //[8]
              + "t.estadoestadoId.descripcion,"                 //[9]
              + "t.fecprog, "                                   //[10]
              + "p.prioridad "                                  //[11]
              + " from Ticket t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE t.estadoestadoId.estadoId=100 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaDiagnosticados() { //  diagnosticados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.fecIni, "                                    //[3]
              + "t.ticketId, "                                  //[4]
              + "c.descripcion, " //tipo  de incidencia         //[5]   
              + "i.descripcion, " // incidencia                 //[6]
              + "t.descripcion, "                               //[7]
              + "t.userId,"                                     //[8]
              + "t.estadoestadoId.descripcion"                  //[9]
              + " from Ticket t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE  size(t.ticketActividadCollection)>0  AND  t.estadoestadoId.estadoId=<900  " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaAtendidos() { //  ATENDIDOS
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.fecIni, "                                    //[3]
              + "t.ticketId, "                                  //[4]
              + "c.descripcion, " //tipo  de incidencia         //[5]   
              + "i.descripcion, " // incidencia                 //[6]
              + "t.descripcion, "                               //[7]
              + "t.userId,"                                     //[8]
              + "t.estadoestadoId.descripcion,"                  //[9]
              + "a.estado"                                      //[10] atendido
              + " from TicketActividad a "
              + " LEFT JOIN a.ticketid t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE a.estado=1  AND t.estadoestadoId.estadoId < 900   " //atendido
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaProgramar() { //  reportados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, "  //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "      //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "    //[2]
              + "t.fecIni, "                                     //[3]
              + "t.ticketId, "                                   //[4]
              + "c.descripcion, " //categoria                    //[5]
              + "s.descripcion, " // clase                       //[6] 
              + "v.descripcion, " // tipo                        //[7]
              + "t.descripcion, "                                //[8]
              + "t.userId,"                                      //[9]
              + "t.estadoestadoId.descripcion"                   //[0]
              + " from Ticket t "                                 
              + " LEFT JOIN t.ptoVtaptoVtaId p "                 
              + " LEFT JOIN t.tipServtipServId v "               
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId "
              + " LEFT JOIN Clase s ON s.claseId=t.clase "
              + " WHERE (t.estadoestadoId.estadoId=100 OR t.estadoestadoId.estadoId=300) and v.prioridadId < 10 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaConsultar() { //  reportados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, "  //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "      //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "    //[2]
              + "t.ticketId, "                                   //[3]
              + "i.descripcion, "                                //[4]
              + "v.descripcion, "                                //[5]
              + "t.fecIni, "                                     //[6]
              + "t.fecaut, "                                     //[7]
              + "t.fecFin, "                                     //[8] 
              + "t.estadoestadoId.descripcion,"                  //[9]  
              + "t.userId"                                      //[0]
              + " from Ticket t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN t.tipServtipServId v " 
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              + " WHERE t.estadoestadoId.estadoId < 999 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaFinalizar() { //  reportados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.fecIni, "                                    //[3]
              + "t.ticketId, "                                  //[4]
              + "c.descripcion, " //categoria                   //[5]
              + "s.descripcion, " // clase                      //[6]
              + "i.descripcion, " //incidencia                  //[7]
              + "t.descripcion, "                               //[8]
              + "t.userId,"                                     //[9]
              + "t.estadoestadoId.descripcion,"                 //[10]
              + "t.fecprog "                                    //[11]
              + " from Ticket t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN t.tipServtipServId v " 
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId "
              + " LEFT JOIN Clase s ON s.claseId=t.clase "
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              + " WHERE t.estadoestadoId.estadoId<900 and t.fecprog is not null  " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaAnular() { //  reportados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, "  //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "      //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "    //[2]
              + "t.ticketId, "                                   //[3]
              + "i.descripcion, "                                //[4]
              + "v.descripcion, "                                //[5]
              + "t.fecIni, "                                     //[6]
              + "t.fecaut, "                                     //[7]
              + "t.fecFin, "                                     //[8] 
              + "t.estadoestadoId.descripcion,"                  //[9]  
              + "t.userId"                                      //[0]
              + " from Ticket t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN t.tipServtipServId v " 
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              //+ " WHERE t.estadoestadoId.estadoId < 999 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }
    public List<Object[]> listaAtenderAndroid(Integer ptovtaid ) { //  
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.fecIni, "                                    //[3]
              + "t.ticketId, "                                  //[4]
              + "c.descripcion, " //tipo  de incidencia         //[5]   
              + "i.descripcion, " // incidencia                 //[6]
              + "t.descripcion, "                               //[7]
              + "t.userId,"                                     //[8]
              + "t.estadoestadoId.descripcion,"                  //[9]
              + "a.estado"                                      //[10] atendido
              + " from TicketActividad a "
              + " LEFT JOIN a.ticketid t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE t.estadoestadoId.estadoId < 900 AND a.estado != 1 AND t.ptoVtaptoVtaId.ptoVtaId=:id1 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        q.setParameter("id1", ptovtaid);        
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaAtender() { //  
        String query = "select distinct "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.fecIni, "                                    //[3]
              + "t.ticketId, "                                  //[4]
              + "c.descripcion, " //tipo  de incidencia         //[5]   
              + "i.descripcion, " // incidencia                 //[6]
              + "t.descripcion, "                               //[7]
              + "t.userId,"                                     //[8]
              + "t.estadoestadoId.descripcion,"                  //[9]
              + "a.estado"                                      //[10] atendido
              + " from TicketActividad a "
              + " LEFT JOIN a.tipServId s "
              + " LEFT JOIN a.ticketid t "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria  c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE t.estadoestadoId.estadoId < 900 AND (a.estado != 1 OR t.fecFin is null )  " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> exportarXLS() { //  
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.ticketId, "                                  //[3]
              + "t.fecIni, "                                    //[4]
              + "t.fecprog, " // atencion                       //[5]
              + "t.fecFin, "                                    //[6]
              + "c.descripcion, " //tipo  de incidencia         //[7]   
              + "i.descripcion, " // incidencia                 //[8]
              + "t.descripcion, " // NOTAS                      //[9]
              + "s.descripcion, " // actividad                  //[10] servicio
              + "t.userId, "                                    //[11]
              + "t.estadoestadoId.descripcion, "                //[12]
              + "a.estado, "                                    //[13] atendido
              + "t.ptoVtaptoVtaId.prioridad "                   //[14]                 
              + " FROM Ticket t "
              + " JOIN TicketActividad a ON t.ticketId = a.ticketid.ticketId "
              + " LEFT JOIN a.tipServId s "
              + " LEFT JOIN t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE t.estadoestadoId.estadoId < 999 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = em.createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
}
