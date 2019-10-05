package fw1war.mantenimiento;

import datos.general.T_TABDETFacadeLocal;
import datos.incidente.Floor;
import datos.incidente.FloorFacadeLocal;
import datos.seguridad.RolFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import datos.seguridad.Usuariorol;
import datos.seguridad.UsuariorolFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.persistence.EntityManager;

import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import net.sf.jasperreports.engine.JREmptyDataSource;
import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JRParameter;
import net.sf.jasperreports.engine.JasperRunManager;

public class JasperPdfValorizacion extends HttpServlet {
    //Conexión
    java.util.Locale locale=new Locale("es","PE");
    private final Conexion conexion = new Conexion();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    private UsuariorolFacadeLocal usuariorolFacadeLocal = conexion.lookupUsuariorolFacadeLocal();
    private UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    private RolFacadeLocal rolFacadeLocal = conexion.lookupRolFacadeLocal();
    private FloorFacadeLocal floorFacadeLocal = conexion.lookupFloorFacadeLocal();
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
     public static String ciaName = Login.ciaName;

  protected void doGet(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException
  {
        String database;
        if ( ciaName.equals("cela"))   {
            database="cela";
        }else{
            database="loreal";
        }
      ServletOutputStream servletOutputStream = response.getOutputStream();
      String myPath =  getServletContext().getRealPath("/WEB-INF/valorizacion.jasper");
      byte[] bytes = null;
      //// parametros
      
      Integer floorId=Integer.parseInt(request.getParameter("txt_floor"));
      String mes =request.getParameter("txt_mes");
      Integer periodo = Integer.parseInt(mes);
      String ano =request.getParameter("txt_ano");
      datos.seguridad.Usuario usuario =usuarioFacadeLocal.findByFloorId(floorId);
      Floor floor = floorFacadeLocal.find(floorId);
      String responsable= usuario.getNombres()+" "+usuario.getApellidoPaterno();
      String brand = floor.getCodigo();
      String firma = floor.getDescripcion();
      Map parametros = new HashMap();
      parametros.put("periodo",periodo);
      parametros.put("mes",mes);
      parametros.put("año",ano);
      parametros.put("floorId",floorId);
      parametros.put("responsable",responsable);
      parametros.put("brand",brand);
      parametros.put("firma",firma);
      parametros.put(JRParameter.REPORT_LOCALE, locale);
      try
      {
            Connection conexion = null;
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/"+database,"root","master");                    
            bytes = JasperRunManager.runReportToPdf(myPath, parametros, conexion);
          
          response.setContentType("application/pdf");
          response.setContentLength(bytes.length);
          
          servletOutputStream.write(bytes, 0, bytes.length);
          servletOutputStream.flush();
          servletOutputStream.close();
      }
      catch (JRException e)
      {
          // display stack trace in the browser
          StringWriter stringWriter = new StringWriter();
          PrintWriter printWriter = new PrintWriter(stringWriter);
          e.printStackTrace(printWriter);
          response.setContentType("text/plain");
          response.getOutputStream().print(stringWriter.toString());
      }   catch (ClassNotFoundException ex) {
          Logger.getLogger(JasperPdfInforme.class.getName()).log(Level.SEVERE, null, ex);
      } catch (SQLException ex) {
          Logger.getLogger(JasperPdfInforme.class.getName()).log(Level.SEVERE, null, ex);
      }
  }
}
