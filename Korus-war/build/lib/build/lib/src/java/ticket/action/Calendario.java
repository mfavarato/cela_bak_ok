/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package ticket.action;

import datos.general.T_TABDET;
import datos.general.T_TABDETFacadeLocal;
import datos.incidente.Centro;
import datos.incidente.CentroFacadeLocal;
import datos.incidente.FloorFacadeLocal;
import datos.incidente.RoomFacadeLocal;
import datos.incidente.TicketFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author wiljo
 */
public class Calendario {
    private String[] dias  = {"Lunes","Martes","Mièrcoles","Jueves","Viernes","Sábado","Domingo"};
    private String[] meses  = {"ene","feb","mar","abr","may","jun","jul","ago","set","oct","nov","dic"};
    //Conexión
    private Conexion conexion = new Conexion();
    //Facades
    T_TABDETFacadeLocal  t_tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    TicketFacadeLocal ticketFacadeLocal  = conexion.lookupTicketFacadeLocal();    
    CentroFacadeLocal centroFacadeLocal = conexion.lookupCentroFacadeLocal();  
    FloorFacadeLocal  floorFacadeLocal  = conexion.lookupFloorFacadeLocal();    
    RoomFacadeLocal   roomFacadeLocal   = conexion.lookupRoomFacadeLocal();    
    //otros
    private String modo = null;    
    private SimpleDateFormat sdf = new SimpleDateFormat("dd-MM");
    private Integer mes = null;    
    private Integer dow = null;    
    private Integer udm = null;   
    private Integer [] holly ; // feriados
    ArrayList<Integer> feriados = new ArrayList<Integer>();
    public static String ciaName = Login.ciaName;    
    
    public  Calendario() {
    }         
    
    
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        
        try {
            String cod = request.getParameter("cod");
            mes = Integer.parseInt(cod); 
        } catch (Exception ex) {
            Calendar fecha = Calendar.getInstance();
            fecha.setTime(new Date());
            mes = fecha.get(Calendar.MONTH)+1;
        }         
        List<T_TABDET> dfs = t_tabdetFacadeLocal.findFeriados("FERIADOS",meses[mes-1]);
        for (T_TABDET df : dfs) {
            feriados.add(Integer.parseInt(df.getValor()));
        }       
        // feriados del mes
        //Integer [] feriados  = {28,29};

        Calendar calendar=new GregorianCalendar(2018,mes-1, 1);
        dow = calendar.get(Calendar.DAY_OF_WEEK);
        udm = calendar.getActualMaximum(Calendar.DAY_OF_MONTH);
    }
    public String getCalendario() {
        StringBuffer resultado = new StringBuffer();
        resultado.append("<center><table cellspacing='0' width='820' >");
                resultado.append("<tr>");
                String dia;
                String color=null;
                // titulos
        resultado.append("<td width='14'>");                //
        for (int d = 0; d < 7; d++) {  
                    resultado.append("<th class='dias' align='center' width='36'  height='18' >"+dias[d]+" </th>");
                }
                // cuerpo
                for (int i = 0; i < 6; i++) {  //6 semanas
                resultado.append("<tr>");
                //resultado.append("<th  rowspan='19'></th>"); // cada turno 3 pude tener 6 x 3=18 +1 =19cabecera
                resultado.append("<th  rowspan='37'></th>"); // cada turno 3 pude tener 12 x 3=36 +1 =37cabecera
                        for (int j = 0; j < 7; j++) {  // dia del mes
                        int id= 7*i+j+1 ;    // id en calendario
                            if ( (id-dow+2) > 0 && (id-dow+2)<= udm ) {                                
                                if (feriados.contains(id-dow+2) || j==6 ){ //domingo y feriados
                                      dia= ""+(id-dow+2); //feriado
                                      color="<font color='#FF0000'>";
                                } else {
                                      dia= ""+(id-dow+2);                                    
                                      color="";
                                }                                
                            } else {
                                dia= "";
                                color="";
                            }
                            resultado.append("<th align='center'>"+color+dia +"</th>");
                        }
                        /////
                        resultado.append("<tr>"); //turno 1.1
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde1' id='"+ id +".1.1' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.2
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.2' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.3
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.3' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.4
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.4' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.5
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.5' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.6
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.6' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.7
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.7' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.8
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.8' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.9
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.9' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.10
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.10' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.11
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".1.11' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 1.12
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde3' id='"+ id +".1.12' height='1' width='120' ></td>");
                        }
                        /////
                        resultado.append("<tr>"); //turno 2.1
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde1' id='"+ id +".2.1' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.2
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.2' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.3
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.3' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.4
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.4' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.5
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.5' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.6
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.6' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.7
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.7' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.8
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.8' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.9
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.9' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.10
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.10' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.11
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".2.11' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 2.12
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde3' id='"+ id +".2.12' height='1' width='120' ></td>");
                        }
                        /////
                        resultado.append("<tr>"); //turno 3.1
                        for (int j = 0; j < 7; j++) {
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde1' id='"+ id +".3.1' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.2
                        for (int j = 0; j < 7; j++) {
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.2' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.3
                        for (int j = 0; j < 7; j++) {
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.3' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.4
                        for (int j = 0; j < 7; j++) {
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.4' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.5
                        for (int j = 0; j < 7; j++) {
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.5' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.6
                        for (int j = 0; j < 7; j++) {
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.6' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.7
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.7' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.8
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.8' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.9
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.9' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.10
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.10' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.11
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde2' id='"+ id +".3.11' height='1' width='120' ></td>");
                        }
                        resultado.append("<tr>"); //turno 3.12
                        for (int j = 0; j < 7; j++) { 
                            int id= 7*i+j+1 ;    // id en calendario
                            resultado.append("<td  nowrap align='center' class='borde3' id='"+ id +".3.12' height='1' width='120' ></td>");
                        }
                        /////
                }
        resultado.append("</table>");
        //System.out.println(resultado.toString());
        return resultado.toString();
    }
    public Integer getMes() {
        return mes;
    }

    public void setMes(Integer mes) {
        this.mes = mes;
    }
    
    public List<datos.incidente.Ticket> getTicketMes() {
        List<datos.incidente.Ticket> ticketMes = ticketFacadeLocal.findTicketMes(mes); //(estado = 200,400,500,900)
        return ticketMes;
    }
    public String getTicketsTurno(String id) {
        List<datos.incidente.Ticket> ticketsTurno = ticketFacadeLocal.findTicketsTurno(mes,id);
        StringBuffer incidente = new StringBuffer();
        for (datos.incidente.Ticket ticket : ticketsTurno) {
            incidente.append(""+ticket.getTicketId()+"-"+ticket.getPtoVtaptoVtaId().getCorta()+"  ");
        }       
        return incidente.toString();
    }
    public String getCentro(int ticketId) {
         Centro centro= centroFacadeLocal.find(ticketId);
        return centro.getDescripcion();
    }    
}
