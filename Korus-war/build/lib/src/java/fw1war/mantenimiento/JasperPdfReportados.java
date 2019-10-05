/*
* To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.general.T_TABDETFacadeLocal;
import datos.incidente.EstadoFacadeLocal;
import datos.seguridad.RolFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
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
import net.sf.jasperreports.engine.JasperRunManager;

public class JasperPdfReportados extends HttpServlet {
    //Conexión
    private final Conexion conexion = new Conexion();
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
//////
    //Conexión
    private UsuariorolFacadeLocal usuariorolFacadeLocal = conexion.lookupUsuariorolFacadeLocal();
    private UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    private RolFacadeLocal rolFacadeLocal = conexion.lookupRolFacadeLocal();
    private EstadoFacadeLocal estadoFacadeLocal = conexion.lookupEstadoFacadeLocal();
    public static String ciaName = Login.ciaName;
    private Date desde;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException
    {
      
    try
    {
        String database;
        database="cela";
        ServletOutputStream servletOutputStream = response.getOutputStream();
        String myPath =  getServletContext().getRealPath("/WEB-INF/reportados.jasper");
        byte[] bytes = null;
        //// parametros
        if (request.getParameter("desde").equals("")) {
            desde= sdf.parse("2018-01-01");
        }else{
            desde = sdf.parse(request.getParameter("desde"));
        }
        Date hasta = sdf.parse(request.getParameter("hasta"));
        Integer place= Integer.parseInt(request.getParameter("cmb_centro"));
        Integer brand= Integer.parseInt(request.getParameter("cmb_floor"));
        Integer room= Integer.parseInt(request.getParameter("cmb_room"));
        Integer estado= Integer.parseInt(request.getParameter("cmb_estado"));        
        Integer categoria =  Integer.parseInt(request.getParameter("cmb_categoria"));// viene del boton siguiente
        //Integer clase = (request.getParameter("cmb_clase") == "") ? 0 : Integer.parseInt(request.getParameter("cmb_clase"));// viene del boton siguiente
        //Integer tipo = (request.getParameter("cmb_tipo") == "") ? 0 : Integer.parseInt(request.getParameter("cmb_tipo"));// viene del boton siguiente
        
        String subtitulo= estadoFacadeLocal.find(estado).getDescripcion();
        //String order = request.getParameter("chk1");
        Map parametros = new HashMap();
        parametros.put("desde",desde);
        parametros.put("hasta",hasta);
        parametros.put("place",place);
        parametros.put("room",room);
        parametros.put("brand",brand);
        parametros.put("estado",estado);
        parametros.put("categoria",categoria);
        //parametros.put("clase",clase);
        //parametros.put("tipo",tipo);
        parametros.put("empresa",Login.ciaName);
        parametros.put("subtitulo",subtitulo);
        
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
    catch (ParseException ex)
    {
            Logger.getLogger(JasperPdfInforme.class.getName()).log(Level.SEVERE, null,ex);
    }
  }
}
