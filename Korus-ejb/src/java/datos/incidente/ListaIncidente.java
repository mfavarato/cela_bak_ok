/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.annotation.Resource;
import javax.ejb.SessionContext;
import javax.ejb.Stateless;
import javax.inject.Inject;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpSession;
/**
 *
 * @author user
 */
@Stateless
public class ListaIncidente implements ListaIncidenteLocal {
    
    @Resource
    private SessionContext sessionContext;
    
    @Inject
    private HttpSession httpSession;   

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em1;
    @PersistenceContext(unitName = "puma-ejbPU")
    private EntityManager em2;

    protected EntityManager getEntityManager() {
        if (httpSession.getAttribute("pu").equals("cela-ejbPU")) {
            return em1;
        } else {
            return em2;
        }    
    }    
    
    public List<Object[]> listaReportados() { //  reportados
        String query = "select "
              + " t.ptoVtaptoVtaId.centrocentroId.descripcion, "         //[0]
              + " t.ptoVtaptoVtaId.roomroomId.descripcion, "             //[1]
              + " t.ptoVtaptoVtaId.floorfloorId.descripcion, "           //[2]
              + " t.fecIni, "      // registro                           //[3]
              + " t.ticketId, "                                          //[4]
              + " i.descripcion, " // incidencia                         //[5]
              + " t.descripcion, " // OBSERVACION                        //[6]
              //+ " a.tipServId.descripcion, " // ACTIVIDAD                //[7]
              + " t.fecprog "      // programada                         //[7]
              + " from Ticket t "
              //+ " LEFT JOIN t.ticketActividadCollection a " 
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              + " WHERE t.estadoestadoId.estadoId =100 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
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
              + " LEFT JOIN FETCH t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE  size(t.ticketActividadCollection)>0  AND  t.estadoestadoId.estadoId=<900  " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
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
              + " LEFT JOIN  FETCH a.ticketid t "
              + " LEFT JOIN  FETCH t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE a.estado=1  AND t.estadoestadoId.estadoId < 900   " //atendido
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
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
              + " LEFT JOIN FETCH  t.ptoVtaptoVtaId p "                 
              + " LEFT JOIN FETCH  t.tipServtipServId v "               
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId "
              + " LEFT JOIN Clase s ON s.claseId=t.clase "
              + " WHERE (t.estadoestadoId.estadoId=100 OR t.estadoestadoId.estadoId=300) and v.prioridadId < 10 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaConsultar() { //  reportados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, "  //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "      //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "    //[2]
              + "t.ticketId, "                                   //[3]
              + "i.descripcion, " // incidencia                  //[4]
              + "t.descripcion, " // OBSERVACION                 //[5]
              + "a.tipServId.descripcion, " // ACTIVIDAD         //[6]
              + "t.fecIni, "                                     //[7]
              + "t.fecaut, "                                     //[8]
              + "t.fecFin, "                                      //[9] 
              + "t.estadoestadoId.descripcion "                  //[10]  
              + " from Ticket t "
              + " LEFT JOIN FETCH  t.ticketActividadCollection a " 
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              + " WHERE t.estadoestadoId.estadoId < 999 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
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
              + "i.descripcion, " // incidencia                 //[5]
              + "t.descripcion, " // OBSERVACION                //[6]
              + "a.tipServId.descripcion, " // ACTIVIDAD         //[7]
              + "t.estadoestadoId.descripcion,"                 //[8]
              + "t.fecprog "                                    //[9]
              + " from Ticket t "
              + " LEFT JOIN FETCH  t.ptoVtaptoVtaId p "
              + " LEFT JOIN FETCH  t.ticketActividadCollection a " 
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId "
              + " LEFT JOIN Clase s ON s.claseId=t.clase "
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              + " WHERE t.estadoestadoId.estadoId<900 and t.fecprog is not null  " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }        
    public List<Object[]> listaAnular() { //  reportados
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, "  //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "      //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "    //[2]
              + "t.ticketId, "                                   //[3]
              + "i.descripcion, " // incidencia                  //[4]
              + "t.descripcion, " // OBSERVACION                 //[5]
              + "t.fecIni, "                                     //[6]
              + "t.fecaut, "                                     //[7]
              + "t.fecFin, "                                      //[8] 
              + "t.estadoestadoId.descripcion "                  //[9]   
              + " from Ticket t "
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              //+ " WHERE t.estadoestadoId.estadoId < 999 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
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
              + " LEFT JOIN FETCH  a.ticketid t "
              + " LEFT JOIN FETCH  t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE t.estadoestadoId.estadoId < 900 AND a.estado != 1 AND t.ptoVtaptoVtaId.ptoVtaId=:id1 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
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
              + "i.descripcion, " // incidencia                 //[5]
              + "t.descripcion, " // OBSERVACION                //[6]
              + "a.tipServId.descripcion, " // ACTIVIDAD        //[7]
              + "t.estadoestadoId.descripcion,"                 //[8]
              + "t.fecprog, "                                   //[9]
              + "a.estado "                                     //[10] atendido
              + " from Ticket t "
              + " LEFT JOIN FETCH t.ptoVtaptoVtaId p "
              + " LEFT JOIN FETCH t.ticketActividadCollection a " 
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId "
              + " LEFT JOIN Clase s ON s.claseId=t.clase "
              + " LEFT JOIN Incidencia i  ON i.incidenciaId=t.incidenteId "
              + " WHERE t.estadoestadoId.estadoId < 900 AND (a.estado != 1 OR t.fecFin is null )  " 
              + " ORDER BY t.ticketId DESC" ;
                
        Query q = getEntityManager().createQuery(query);  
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
              + " LEFT JOIN FETCH  a.tipServId s "
              + " LEFT JOIN FETCH  t.ptoVtaptoVtaId p "
              + " LEFT JOIN Categoria c ON c.categoriaId=t.categoriaId " // tipo de Incidencia
              + " LEFT JOIN Incidencia i ON i.incidenciaId=t.incidenteId " // Incidencia
              + " WHERE t.estadoestadoId.estadoId < 999 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }
    public List<Object[]> exportarMaterialXLS() { //  
        String query = "select "
              + "t.ptoVtaptoVtaId.centrocentroId.descripcion, " //[0]
              + "t.ptoVtaptoVtaId.roomroomId.descripcion, "     //[1]
              + "t.ptoVtaptoVtaId.floorfloorId.descripcion, "   //[2]
              + "t.ticketId, "                                  //[3]
              + "s.descripcion, " // actividad                  //[4] 
              + "q.nomPro, "                                    //[5]
              + "a.canped, "                                    //[6] 
              + "q.cosuni, "                                    //[7]
              + "a.estado "                                     //[8] atendido
              + " FROM TicketActividad a "
              + " LEFT OUTER JOIN TipservMaterial m ON m.tipservMaterialPK.tipservId = a.tipServId"                 
              + " JOIN T_MAEPRO        q ON m.codprod = q.codPro "
              + " LEFT JOIN a.tipServId s "
              + " LEFT JOIN a.ticketid t "
              + " WHERE t.estadoestadoId.estadoId < 999 " 
              + " ORDER BY t.ticketId DESC" ;
        Query q = getEntityManager().createQuery(query);  
        List<Object[]> resultList = q.getResultList();
        return resultList;
    }           
}
