/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.graficos;
import datos.general.T_TABDETFacadeLocal;
import datos.incidente.CategoriaFacadeLocal;
import datos.incidente.CentroFacadeLocal;
import datos.incidente.ClaseFacadeLocal;
import datos.incidente.Estado;
import datos.incidente.EstadoFacadeLocal;
import datos.incidente.FloorFacadeLocal;
import datos.incidente.RoomFacadeLocal;
import datos.incidente.Ticket;
import datos.incidente.TicketFacadeLocal;
import datos.incidente.TipservFacadeLocal;
import datos.seguridad.Usuario;
import datos.seguridad.UsuarioFacadeLocal;
import fw1war.seguridad.Login;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Map;
import fw1war.utiles.Conexion;
import java.text.SimpleDateFormat;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map.Entry;
import java.util.Set;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
/**
 *
 * @author Jimmy
 */
public class ConteoCasos {
    //Conexión
    private final Conexion conexion = new Conexion();
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    CategoriaFacadeLocal categoriaFacadeLocal = conexion.lookupCategoriaFacadeLocal();
    EstadoFacadeLocal estadoFacadeLocal = conexion.lookupEstadoFacadeLocal();
    CentroFacadeLocal centroFacadeLocal = conexion.lookupCentroFacadeLocal();
    RoomFacadeLocal roomFacadeLocal = conexion.lookupRoomFacadeLocal();
    FloorFacadeLocal floorFacadeLocal = conexion.lookupFloorFacadeLocal();
    ClaseFacadeLocal claseFacadeLocal = conexion.lookupClaseFacadeLocal();
    TipservFacadeLocal tipservFacadeLocal = conexion.lookupTipservFacadeLocal();
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    TicketFacadeLocal ticketFacadeLocal  = conexion.lookupTicketFacadeLocal();    
    
    private StringBuffer html  = new StringBuffer();
    private StringBuffer html1 = new StringBuffer();
    private StringBuffer html2 = new StringBuffer();
    private StringBuffer html3 = new StringBuffer();

    Map<String,Integer> aSort = new LinkedHashMap<String, Integer>();

    //private Map tabla1 = null;
    Map<String, Integer> tabla1 = new HashMap<>();
    Map<String, Integer> tabla2 = new HashMap<>();
    Map<String, Integer> tabla3 = new HashMap<>();
    Map<String, Integer> tabla4 = new HashMap<>();
    Map<String, Integer> tabla5 = new HashMap<>();
    Map<String, Integer> tabla6 = new HashMap<>();

    private String sql1 = "";
    private String sql2 = "";
    private String sql3 = "";
    private String sql4 = "";
    private String sql5 = "";
    private String sql6 = "";
    private String sql7 = "";

    private Integer total1 = 0;
    private Integer total2 = 0;
    private Integer total3 = 0;
    private Integer total4 = 0;
    private Integer total5 = 0;
    private Integer total6 = 0;
    
    private String  data1  = null;
    private String  data2  = null;
    private String  data3  = null;
    private String  data4  = null;
    private String  data5  = null;
    private String  data6  = null;
    private String  data7  = null;

    private  PreparedStatement pstm1 = null;
    private  PreparedStatement pstm2 = null;
    private  PreparedStatement pstm3 = null;
    private  PreparedStatement pstm4 = null;
    private  PreparedStatement pstm5 = null;
    private  PreparedStatement pstm6 = null;
    private  PreparedStatement pstm7 = null;
    
    private  ResultSet rset1 = null;        
    private  ResultSet rset2 = null;        
    private  ResultSet rset3 = null;        
    private  ResultSet rset4 = null;
    private  ResultSet rset5 = null;
    private  ResultSet rset6 = null;
    private  ResultSet rset7 = null;
    
    private int registrado;
    private int programado;
    private int pendiente_materiales;
    private int pendiente_aprobacion;
    private int aprobado;
    private int finalizado;
    private String cod;
    private Date desde;
    private Date hasta;
    
    private SimpleDateFormat sdfdesde = new SimpleDateFormat("yyyy-MM-dd");
    private SimpleDateFormat sdfhasta = new SimpleDateFormat("yyyy-MM-dd");
    private String del;
    private String al;
  
    private List<Ticket> consultas;
    private String filtro=null;
    private String filtro0=null;
    private String filtro1=null;
    private String filtro2=null;
    private String filtro3=null;
    private String filtro4=null;
    private String filtro5=null;
    private String filtro6=null;
    private String filtro7=null;
    String database;
    private List<Ticket> estados;
    private List<Ticket> centros;
    private List<Ticket> rooms;
    private List<Ticket> floors;
    private List<Ticket> categorias;
    private List<Ticket> clases;
    private List<Ticket> tipos;
    private String estado;
    private String subcaption =null;
    private String subcaption1=null;
    private String subcaption2=null;
    private String subcaption3=null;
    private String subcaption4=null;
    private String subcaption5=null;
    private String subcaption6=null;
    private String subcaption7=null;
    String fec_estado="fecreg";
    public static String ciaName = Login.ciaName;
    private Integer limite;
    
    public ConteoCasos() {
    }
    
    
    public void cargaDatos(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
                
                limite = Integer.parseInt(session.getAttribute("limite").toString());
                if ( Login.ciaName.equals("loreal"))   {
                    database="loreal";
                }else if ( Login.ciaName.equals("cela")){
                    database="cela";
                }else{
                    database="korus";
                }
            filtro0 =  request.getParameter("radio");            
            filtro1 =  request.getParameter("cmb_estado");
            filtro2 =  request.getParameter("cmb_centro");
            filtro3 =  request.getParameter("cmb_room");
            filtro4 =  request.getParameter("cmb_floor");
            filtro5 =  request.getParameter("cmb_categoria");
            filtro6 =  request.getParameter("cmb_clase");
            filtro7 =  request.getParameter("cmb_tipo");
                    
            String f1 = (filtro1.equals("0")) ? "" :  " AND t.estado_estadoId="+filtro1 ;  // estado
            String f2 = (filtro2.equals("0")) ? "" :  " AND p.centro_centroId="+filtro2 ; //centro
            String f3 = (filtro3.equals("0")) ? "" :  " AND p.room_roomId="+filtro3  ; // room
            String f4 = (filtro4.equals("0")) ? "" :  " AND p.floor_floorId="+filtro4 ;// Floor
            String f5 = (filtro5.equals("0")) ? "" :  " AND t.categoriaId="+filtro5 ; // categoria
            String f6 = (filtro6.equals("0")) ? "" :  " AND t.clase="+filtro6 ; // clase
            String f7 = (filtro7.equals("0")) ? "" :  " AND t.tipServ_tipServId="+filtro7 ; // tipo
            filtro= f1+f2+f3+f4+f5+f6+f7;
            
            Integer sc1=Integer.parseInt(request.getParameter("cmb_estado"));
            subcaption1 = (sc1.equals(0)) ? "" :  "Estado:"+ estadoFacadeLocal.find(sc1).getDescripcion(); // estado
            Integer sc2=Integer.parseInt(request.getParameter("cmb_centro"));
            subcaption2 = (sc2.equals(0)) ? "" :  "Centro:"+ centroFacadeLocal.find(sc2).getDescripcion();  // centro
            Integer sc3=Integer.parseInt(request.getParameter("cmb_room"));
            subcaption3 = (sc3.equals(0)) ? "" : "Room:"+  roomFacadeLocal.find(sc3).getDescripcion(); //room
            Integer sc4=Integer.parseInt(request.getParameter("cmb_floor"));
            subcaption4 =(sc4.equals(0)) ? "" : "Brand:"+   floorFacadeLocal.find(sc4).getDescripcion(); // floor
            Integer sc5=Integer.parseInt(request.getParameter("cmb_categoria"));
            subcaption5 =(sc5.equals(0)) ? "" : "Categoria:"+   categoriaFacadeLocal.find(sc5).getDescripcion(); // categoria
            Integer sc6=Integer.parseInt(request.getParameter("cmb_clase"));
            subcaption6 =(sc6.equals(0)) ? "" : "Clase:"+   claseFacadeLocal.find(sc6).getDescripcion(); // clase
            Integer sc7=Integer.parseInt(request.getParameter("cmb_tipo"));
            subcaption7 =(sc7.equals(0)) ? "" : "Tipo:"+   tipservFacadeLocal.find(sc7).getDescripcion(); // tipo
            subcaption = subcaption1+"    "+subcaption2+"    "+subcaption3+"    "+subcaption4+"    "+subcaption5+"    "+subcaption6+"    "+subcaption7;
            switch (sc1) {
                    case 200:
                        fec_estado="t.fecprog";
                    break;
                    case 300:
                        fec_estado="t.fecprog";
                    break;
                    case 400:
                        fec_estado="t.fecprog";
                    break;
                    case 500:
                        fec_estado="t.fecprog";
                    break;
                    case 900:
                        fec_estado="t.fecfin";
                    break;
            }

            del = request.getParameter("desde");
            al  = request.getParameter("hasta");
            desde = sdfdesde.parse(del);
            estado=request.getParameter("estado");
            
            if (al== "") {
                //al = " dia de hoy";
                hasta = new Date();
            }else{
                hasta = sdfhasta.parse(al);
            }
            
        } catch (Exception ex) {
            request.setAttribute("mensaje", "Error" );
        }
    }
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
                if ( ciaName.equals("loreal"))   {
                    database="loreal";
                }else if ( ciaName.equals("cela")){
                    database="cela";
                }else{
                    database="korus";
                }

            filtro1 =  request.getParameter("filtro1");
            filtro2 =  request.getParameter("filtro2");
            filtro3 =  request.getParameter("filtro3");
            filtro4 =  request.getParameter("filtro4");
            filtro5 =  request.getParameter("filtro5");
            filtro6 =  request.getParameter("filtro6");
            del = request.getParameter("desde");
            al  = request.getParameter("hasta");
            desde = sdfdesde.parse(del);
            if (al== "") {
                //al = " dia de hoy";
                hasta = new Date();
            }else{
                hasta = sdfhasta.parse(al);
            }
            
        } catch (Exception ex) {
            request.setAttribute("mensaje", "Error" );
        }
    }
    public void cargaConsulta(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
                if ( ciaName.equals("loreal"))   {
                    database="loreal";
                }else if ( ciaName.equals("cela")){
                    database="cela";
                }else{
                    database="korus";
                }
            
            filtro1 =  request.getParameter("filtro1");
            filtro2 =  request.getParameter("filtro2");
            filtro3 =  request.getParameter("filtro3");
            filtro4 =  request.getParameter("filtro4");
            filtro5 =  request.getParameter("filtro5");
            filtro6 =  request.getParameter("filtro6");

            del = request.getParameter("del");
            al  = request.getParameter("al");
            desde = sdfdesde.parse(del);
            if (al=="") {
                hasta = new Date();
            }else{
                hasta = sdfhasta.parse(al);
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "Error" );
        }
    }
    /**
     * @return the sql
     */
    public String dibujo1(){ // categoria        
        Connection conexion = null;    
        try {
            //conexion
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    
            sql1 =  "SELECT  c.descripcion as Categoria , count(*) as Numero"
                    + " FROM ticket t"
                    + " JOIN categoria c on t.categoriaId=c.categoriaId"
                    + " WHERE DATE(t.fecreg) >= '"+ sdfdesde.format(desde) +"'  AND DATE(t.fecreg) <= '" + sdfhasta.format(hasta)
                    + "  GROUP BY t.categoriaId ";            
            pstm1 = conexion.prepareStatement(sql1);
            rset1 = pstm1.executeQuery();
            // Fusion Chart            
            data1 =  "<graph chartTopMargin='2' baseFontSize='10' basefontcolor='#07366C'  showNames='1' startingangle='125' showBorder='1'  > " ;
            while (rset1.next()) {
                data1 += "<set name='" + rset1.getString("Categoria") + "' value='" +  rset1.getInt("Numero") +" ' />" ;
                tabla1.put(rset1.getString("Categoria"), rset1.getInt("Numero"));
                total1 = total1 + rset1.getInt("Numero");
            }                                                                                       
            data1 += "</graph>";
            tabla1 = sortMapByValues(tabla1);
            tabla1.put("",total1);
            
        } catch (Exception ex) {
             System.out.println(ex);
        } finally {
            try {
                if (rset1 != null) {
                    rset1.close();
                }
                if (pstm1 != null) {
                    pstm1.close();
                }
                if (conexion != null) {
                 //   conexion.close();
                 }
            } catch (Exception e) {
            }
        }
    return data1;
    }
    public String dibujo2(){        // Estado
        Connection conexion = null;                        
        try {
            //conexion
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    

            sql2= "select e.descripcion as Estado, t.estado_estadoId as estadoId , count(*) as Numero "
                    + " FROM ticket t"
                    + " join estado e on t.estado_estadoId = e.estadoId"
                    + " WHERE DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE(t.fecreg) <= '" + sdfhasta.format(hasta)
                    + "' group by e.estadoId " ;            
            pstm2 = conexion.prepareStatement(sql2);
            rset2 = pstm2.executeQuery();
            // Fusion Chart
            data2 =  "<graph chartTopMargin='2' baseFontSize='10' basefontcolor='#07366C'   showNames='1' showBorder='1' > " ;
            while (rset2.next()) {
              //data2 += "<set name='" + rset2.getString("Estado") + "' value='" +  rset2.getInt("Numero") +"    ' />" ;
                data2 += "<set name='" + rset2.getString("Estado") + "' value='" +  rset2.getInt("Numero") +"' link='estado_place.jsp?estadoId="+ rset2.getString("estadoId")+ "' />" ;
                //ta1 += "<set name='" + rset1.getString("grupo") + "'  value='" +  rset1.getInt("subtotal")      +"' link='newchart-xml-grupo"+ rset1.getString("idGrupo")+ "' />" ;
                tabla2.put(rset2.getString("Estado"), rset2.getInt("Numero"));
                total2 = total2 + rset2.getInt("Numero");
            }                                                                                       
            data2 += "</graph>";
            tabla2 = sortMapByValues(tabla2);
            tabla2.put("",total2);
        } catch (Exception ex) {
             System.out.println(ex);
        } finally {
            try {
                if (rset2 != null) {
                    rset2.close();
                }
                if (pstm2 != null) {
                    pstm2.close();
                }
                if (conexion != null) {
                 //   conexion.close();
                }
            } catch (Exception e) {
            }
        }
    return data2;
    }
    public String dibujo3(){        
        Connection conexion = null;                
        try {
            //conexion
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    
            
            sql3 = "select c.descripcion as Place, count(*) as Numero "
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId"
                    + " join centro c on p.centro_centroId = c.centroId"
                    + " WHERE DATE(t.fecreg) >= '"+ sdfdesde.format(desde) +"'  AND DATE(t.fecreg) <= '" + sdfhasta.format(hasta)
                    + "' group by c.centroId "  ;
            pstm3 = conexion.prepareStatement(sql3);
            rset3 = pstm3.executeQuery();
            // Fusion Chart
            data3 =  "<graph subcaption='' chartTopMargin='5' baseFontSize='10' basefontcolor='#07366C'   showNames='1' numberPrfix='S/.'  showBorder='1' > " ;
            while (rset3.next()) {
                 data3 += "<set name='" + rset3.getString("Place") + "' value='" +  rset3.getInt("Numero") +"' />" ;
                tabla3.put(rset3.getString("Place"), rset3.getInt("Numero"));
                total3 = total3 + rset3.getInt("Numero");
            }                                                                                       
            data3 += "</graph>";
            tabla3 = sortMapByValues(tabla3);
            tabla3.put("",total3);
        } catch (Exception ex) {
             System.out.println(ex);
        } finally {
            try {
                if (rset3 != null) {
                    rset3.close();
                }
                if (pstm3 != null) {
                    pstm3.close();
                }
                if (conexion != null) {
                 //   conexion.close();
                 }
            } catch (Exception e) {
            }
        }
    return data3;
    }
    public String dibujo4(){        
        Connection conexion = null;                
        try {
            //conexion
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    

            sql4 = "select r.descripcion as Room, count(*) as Numero "
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId "
                    + " join room r   on p.room_roomId = r.roomId "
                    + " WHERE DATE(t.fecreg) >= '"+ sdfdesde.format(desde) +"'  AND DATE(t.fecreg) <= '" + sdfhasta.format(hasta)
                    + "' group by r.roomId ";            
            pstm4 = conexion.prepareStatement(sql4);
            rset4 = pstm4.executeQuery();
            // Fusion Chart
            data4 =  "<graph subcaption=''  chartTopMargin='5' baseFontSize='10'  basefontcolor='#07366C'  showNames='1' numberPrfix='S/.'  showBorder='1' > " ;
            while (rset4.next()) {
                data4 += "<set name='" + rset4.getString("Room")  + "' value='" +  rset4.getInt("Numero") +"' />" ;
                tabla4.put(rset4.getString("Room"), rset4.getInt("Numero"));
                total4 = total4 + rset4.getInt("Numero");
            }                                                                                       
            data4 += "</graph>";
            tabla4 = sortMapByValues(tabla4);
            tabla4.put("",total4);
        } catch (Exception ex) {
             System.out.println(ex);
        } finally {
            try {
                if (rset4 != null) {
                    rset4.close();
                }
                if (pstm4 != null) {
                    pstm4.close();
                }
                if (conexion != null) {
                 //   conexion.close();
                 }
            } catch (Exception e) {
            }
        }
    return data4;
    }
    public String dibujo5(){        
        Connection conexion = null;                
        try {
            //conexion
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    

            sql5 = "select f.descripcion as Brand, count(*) as Numero "
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId"
                    + " join floor f on p.floor_floorId = f.floorId "
                    + " WHERE DATE(t.fecreg) >= '"+ sdfdesde.format(desde) +"'  AND DATE(t.fecreg) <= '" + sdfhasta.format(hasta)
                    + "' group by f.floorId "  ;
            pstm5 = conexion.prepareStatement(sql5);
            rset5 = pstm5.executeQuery();
            // Fusion Chart
            data5 =  "<graph subcaption='' chartTopMargin='5' baseFontSize='10' basefontcolor='#07366C'  showNames='1' numberPrfix='S/.'  showBorder='1' > " ;
            while (rset5.next()) {
                data5 += "<set name='" + rset5.getString("Brand") + "' value='" +  rset5.getInt("Numero") +"' />" ;
                tabla5.put(rset5.getString("Brand"), rset5.getInt("Numero"));
                total5 = total5 + rset5.getInt("Numero");
          }                                                                                       
            data5 += "</graph>";
            tabla5 = sortMapByValues(tabla5);
            tabla5.put("",total5);
        } catch (Exception ex) {
             System.out.println(ex);
        } finally {
            try {
                if (rset5 != null) {
                    rset5.close();
                }
                if (pstm5 != null) {
                    pstm5.close();
                }
                if (conexion != null) {
                 //   conexion.close();
                 }
            } catch (Exception e) {
            }
        }
    return data5;
    }
    public String dibujo6(){        
        Connection conexion = null;                
        try {
            //conexion
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    
            sql6 =  "SELECT  u.UsuarioId as usuarioId, u.usuario as Responsable , count(*) as Numero"
                    + " FROM ticket t"
                    + " JOIN se_usuario u on t.responsable=u.UsuarioId "
                    + " WHERE DATE(t.fecreg) >= '"+ sdfdesde.format(desde) +"'  AND DATE(t.fecreg) <= '" + sdfhasta.format(hasta)
                    + "' GROUP BY u.UsuarioId";            
            pstm6 = conexion.prepareStatement(sql6);
            rset6 = pstm6.executeQuery();
            // Fusion Chart
            
            data6 =  "<graph subcaption=''  chartTopMargin='5' baseFontSize='10'  basefontcolor='#07366C'  showNames='1' numberPrfix='S/.'  showBorder='1' > " ;
            while (rset6.next()) {
                data6 += "<set name='" + rset6.getString("Responsable") + "' value='" +  rset6.getInt("Numero") +" ' />" ;
                tabla6.put(rset6.getString("Responsable"), rset6.getInt("Numero"));
                total6 = total6 + rset6.getInt("Numero");
            }                                                                                       
            data6 += "</graph>";
            tabla6 = sortMapByValues(tabla6);
            tabla6.put("",total6);
        } catch (Exception ex) {
             System.out.println(ex);
        } finally {
            try {
                if (rset6 != null) {
                    rset6.close();
                }
                if (pstm6 != null) {
                    pstm6.close();
                }
                if (conexion != null) {
                 //   conexion.close();
                 }
            } catch (Exception e) {
            }
        }
    return data6;
    }      
    public String dibujo7(){        
        Connection conexion = null;                
        try {
            //conexion
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    
            switch (filtro0) {
                    case "Estado":
            sql7= "select e.descripcion as Estado, t.estado_estadoId as estadoId , count(*) as Numero "
                    + " FROM ticket t "
                    + " join estado e on t.estado_estadoId = e.estadoId "
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId "
                    + " WHERE t.estado_estadoId != 999 AND DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE("
                    + fec_estado
                    + ") <= '" + sdfhasta.format(hasta)
                    + "' "+filtro          
                    + " group by e.estadoId " ;            
                    pstm7 = conexion.prepareStatement(sql7);
                    rset7 = pstm7.executeQuery();            
                    // Fusion Chart
                    
                    data7 =  "<graph caption='Estado' subcaption='"+subcaption+"' showLegend='1' legendPosition='down' baseFontSize='12'  basefontcolor='#07366C'  showNames='1'  showLabels='0' numberPrfix='S/.'  showBorder='1'  showpercentvalues='1' > " ;
                    while (rset7.next()) {
                        data7 += "<set name='" + rset7.getString("Estado") + "' value='" +  rset7.getInt("Numero") + "' />" ;
                    }                                                                                       
                    data7 += "</graph>";
                    break;
                    case "Centro":
            sql7 = "select c.descripcion as Place, count(*) as Numero "
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId"
                    + " join korus.centro c on p.centro_centroId = c.centroId"
                    + " WHERE t.estado_estadoId != 999 AND DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE("
                    + fec_estado
                    + ") <= '" + sdfhasta.format(hasta)
                    + "' "+filtro          
                    + " group by c.centroId "  ;
                    pstm7 = conexion.prepareStatement(sql7);
                    rset7 = pstm7.executeQuery();            
                    // Fusion Chart
                    data7 =  "<graph caption='Place' subcaption='"+subcaption+"'   showLegend='1' legendPosition='down' baseFontSize='12'  basefontcolor='#07366C'   showNames='1'  showLabels='0'  numberPrfix='S/.'  showBorder='1'   showpercentvalues='1'  > " ;
                    while (rset7.next()) {
                        data7 += "<set name='" + rset7.getString("Place") + "' value='" +  rset7.getInt("Numero")+"' />" ;
                    }                                                                                       
                    data7 += "</graph>";
                    break;
                    case "Room":
            sql7 = "select r.descripcion as Room, count(*) as Numero "
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId "
                    + " join room r   on p.room_roomId = r.roomId "
                    + " WHERE t.estado_estadoId != 999 AND DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE("
                    + fec_estado
                    + ") <= '" + sdfhasta.format(hasta)
                    + "' "+filtro          
                    + " group by r.roomId ";            
                    pstm7 = conexion.prepareStatement(sql7);
                    rset7 = pstm7.executeQuery();            
                    // Fusion Chart
                    data7 =  "<graph caption='Room'  subcaption='"+subcaption+"'  showLegend='1' legendPosition='down' baseFontSize='12'  basefontcolor='#07366C'   showNames='1'  showLabels='0'  numberPrfix='S/.'  showBorder='1'   showpercentvalues='1' > " ;
                    while (rset7.next()) {
                        data7 += "<set name='" + rset7.getString("Room") + "' value='" +  rset7.getInt("Numero") +"' />" ;
                    }                                                                                       
                    data7 += "</graph>";
                    break;
                    case "Floor":                    
            sql7 = "select f.descripcion as Brand, count(*) as Numero "
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId"
                    + " join floor f on p.floor_floorId = f.floorId "
                    + " WHERE t.estado_estadoId != 999 AND DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE("
                    + fec_estado
                    + ") <= '" + sdfhasta.format(hasta)
                    + "' "+filtro         
                    + " group by f.floorId "  ;
                    pstm7 = conexion.prepareStatement(sql7);
                    rset7 = pstm7.executeQuery();            
                    // Fusion Chart
                    data7 =  "<graph caption='Brand'  subcaption='"+subcaption+"'  showLegend='1' legendPosition='down' baseFontSize='12'  basefontcolor='#07366C'   showNames='1'  showLabels='0' numberPrfix='S/.'  showBorder='1'   showpercentvalues='1' > " ;
                    while (rset7.next()) {
                        data7 += "<set name='" + rset7.getString("Brand") + "' value='" +  rset7.getInt("Numero") +"' />" ;
                    }                                                                                       
                    data7 += "</graph>";
                    break;
                    case "Categoria":                    
            sql7 =  "SELECT  c.descripcion as Categoria , count(*) as Numero"
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId"
                    + " JOIN categoria c on t.categoriaId=c.categoriaId"
                    + " WHERE t.estado_estadoId != 999 AND DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE("
                    + fec_estado
                    + ") <= '" + sdfhasta.format(hasta)
                    + "' "+filtro          
                    + "  GROUP BY t.categoriaId ";            
                    pstm7 = conexion.prepareStatement(sql7);
                    rset7 = pstm7.executeQuery();            
                    // Fusion Chart
                    data7 =  "<graph caption='Categoría'  subcaption='"+subcaption+"'  showLegend='1' legendPosition='down' baseFontSize='12'  basefontcolor='#07366C'   showNames='1'  showLabels='0'  numberPrfix='S/.'  showBorder='1'   showpercentvalues='1' > " ;
                    while (rset7.next()) {
                        data7 += "<set name='" + rset7.getString("Categoria") + "' value='" +  rset7.getInt("Numero") +"' />" ;
                    }                                                                                       
                    data7 += "</graph>";
                    break;
                    case "Clase":                    
            sql7 =  "SELECT  c.descripcion as Clase , count(*) as Numero"
                    + " FROM ticket t"
                    + " join ptovta  p on t.ptoVta_ptoVtaId = p.ptoVtaId"
                    + " JOIN tipserv s on t.tipServ_tipServId=s.tipServId"
                    + " JOIN clase   c on s.claseId=c.claseId"
                    + " WHERE t.estado_estadoId != 999 AND DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE("
                    + fec_estado
                    + ") <= '" + sdfhasta.format(hasta)
                    + "' "+filtro          
                    + " GROUP BY s.claseId ";            
                    pstm7 = conexion.prepareStatement(sql7);
                    rset7 = pstm7.executeQuery();            
                    // Fusion Chart
                    data7 =  "<graph caption='Clase'  subcaption='"+subcaption+"'  showLegend='1' legendPosition='down' baseFontSize='12'   basefontcolor='#07366C'   showNames='1'  showLabels='0'  numberPrfix='S/.'  showBorder='1'   showpercentvalues='1' > " ;
                    while (rset7.next()) {
                        data7 += "<set name='" + rset7.getString("Clase") + "' value='" +  rset7.getInt("Numero") +"' />" ;
                    }                                                                                       
                    data7 += "</graph>";
                    break;
                    case "Tipserv": 
            sql7 =  "SELECT  s.descripcion as Tipo , count(*) as Numero"
                    + " FROM ticket t"
                    + " join ptovta p on t.ptoVta_ptoVtaId = p.ptoVtaId"
                    + " JOIN tipserv s on t.tipServ_tipServId=s.tipServId"
                    + " WHERE t.estado_estadoId != 999 AND DATE("
                    + fec_estado
                    + ") >= '"+ sdfdesde.format(desde) +"'  AND DATE("
                    + fec_estado
                    + ") <= '" + sdfhasta.format(hasta)
                    + "' "+filtro          
                    + " GROUP BY s.tipServId ";            
                    pstm7 = conexion.prepareStatement(sql7);
                    rset7 = pstm7.executeQuery();            
                    // Fusion Chart
                    data7 =  "<graph caption='Tipo'  subcaption='"+subcaption+"'  showLegend='1' legendPosition='down' baseFontSize='12'  basefontcolor='#07366C'   showNames='1'  showLabels='0'  numberPrfix='S/.'  showBorder='1'   showpercentvalues='1' > " ;
                    while (rset7.next()) {
                        data7 += "<set name='" + rset7.getString("Tipo") + "' value='" +  rset7.getInt("Numero") +"' />" ;
                    }                                                                                       
                    data7 += "</graph>";
                    break;
            }            
        } catch (Exception ex) {
             System.out.println(ex);
        } finally {
            try {
                if (rset7 != null) {
                    rset7.close();
                }
                if (pstm7 != null) {
                    pstm7.close();
                }
                if (conexion != null) {
                 //   conexion.close();
                 }
            } catch (Exception e) {
            }
        }
    return data7;
    }    
    
    public Map<String, Integer> sortMapByValues(Map<String, Integer> aMap) {        
        Set<Entry<String,Integer>> mapEntries = aMap.entrySet();
        // used linked list to sort, because insertion of elements in linked list is faster than an array list. 
        List<Entry<String,Integer>> aList = new LinkedList<Entry<String,Integer>>(mapEntries);
        // sorting the List
        Collections.sort(aList, new Comparator<Entry<String,Integer>>() {
            @Override
            public int compare(Entry<String, Integer> ele1,
                    Entry<String, Integer> ele2) {
                
                return ele2.getValue().compareTo(ele1.getValue());
            }
        });        
        // Storing the list into Linked HashMap to preserve the order of insertion. 
        Map<String,Integer> aMap2 = new LinkedHashMap<String, Integer>();
        for(Entry<String,Integer> entry: aList) {
            aMap2.put(entry.getKey(), entry.getValue());
        }        
    return aMap2;
    }
    public List<datos.incidente.Ticket> getConsulta() {
    String filtro=null ;
        if (filtro1 != null) {
             filtro= "t.tipServtipServId.claseId.categoriaID.descripcion='"+filtro1+"'" ; // categoria
        }else if (filtro2 != null) {
             filtro= "t.estadoestadoId.descripcion='"+filtro2+"'" ; // estado
        }else if (filtro3 != null) {
             filtro= "t.ptoVtaptoVtaId.centrocentroId.descripcion='"+filtro3+"'" ;//place
        }else if (filtro4 != null) {
             filtro= "t.ptoVtaptoVtaId.roomroomId.descripcion='"+filtro4+"'" ; // room
        }else if (filtro5 != null) {
             filtro= "t.ptoVtaptoVtaId.floorfloorId.descripcion='"+filtro5+"'" ;// Brand
        }else if (filtro6 != null) {
             filtro= "t.responsable='"+filtro6+"'" ;
        }
        consultas = ticketFacadeLocal.consulta(desde, hasta, filtro, limite);
        return consultas;
    }
    
    
    
    
    public String getDel() {
        return del;
    }

    public String getAl() {
        return al;
    }

    public Map getTabla1() {
        return tabla1;
    }
    public Map getTabla2() {
        return tabla2;
    }
    public Map getTabla3() {
        return tabla3;
    }
    public Map getTabla4() {
        return tabla4;
    }
    public Map getTabla5() {
        return tabla5;
    }
    public Map getTabla6() {
        return tabla6;
    }

    public Integer getTotal1() {
        return total1;
    }

    public Integer getTotal2() {
        return total2;
    }

    public Integer getTotal3() {
        return total3;
    }

    public Integer getTotal4() {
        return total4;
    }

    public Integer getTotal5() {
        return total5;
    }

    public Integer getTotal6() {
        return total6;
    }
    public Integer getUserId(String user) {
        Usuario usuario = usuarioFacadeLocal.findByUser(user);
        return usuario.getUsuarioId();
    }

    public List<Ticket> getEstados() {
        return estados;
    }

    public void setEstados(List<Ticket> estados) {
        this.estados = estados;
    }

    public List<Ticket> getCentros() {
        return centros;
    }

    public void setCentros(List<Ticket> centros) {
        this.centros = centros;
    }

    public List<Ticket> getCategorias() {
        return categorias;
    }

    public void setCategorias(List<Ticket> categorias) {
        this.categorias = categorias;
    }

    public List<Ticket> getClases() {
        return clases;
    }

    public void setClases(List<Ticket> clases) {
        this.clases = clases;
    }

    public List<Ticket> getTipos() {
        return tipos;
    }

    public void setTipos(List<Ticket> tipos) {
        this.tipos = tipos;
    }

    public String getFiltro0() {
        return filtro0;
    }

    public void setFiltro0(String filtro0) {
        this.filtro0 = filtro0;
    }

    public String getFiltro1() {
        return filtro1;
    }

    public void setFiltro1(String filtro1) {
        this.filtro1 = filtro1;
    }

    public String getFiltro2() {
        return filtro2;
    }

    public void setFiltro2(String filtro2) {
        this.filtro2 = filtro2;
    }

    public String getFiltro3() {
        return filtro3;
    }

    public void setFiltro3(String filtro3) {
        this.filtro3 = filtro3;
    }

    public String getFiltro4() {
        return filtro4;
    }

    public void setFiltro4(String filtro4) {
        this.filtro4 = filtro4;
    }

    public String getFiltro5() {
        return filtro5;
    }

    public void setFiltro5(String filtro5) {
        this.filtro5 = filtro5;
    }

    public String getFiltro6() {
        return filtro6;
    }

    public void setFiltro6(String filtro6) {
        this.filtro6 = filtro6;
    }

    public String getFiltro7() {
        return filtro7;
    }

    public void setFiltro7(String filtro7) {
        this.filtro7 = filtro7;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Date getDesde() {
        return desde;
    }

    public void setDesde(Date desde) {
        this.desde = desde;
    }

    public Date getHasta() {
        return hasta;
    }

    public void setHasta(Date hasta) {
        this.hasta = hasta;
    }
}
