/*
* To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.general.EmpresaFacadeLocal;
import datos.general.T_TABDETFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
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

public class PdfReembolsable extends HttpServlet {
    //Conexión
    private final Conexion conexion = new Conexion();
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    String database;
    String breve = Login.getBreve().toString();
    public static String ciaName = Login.ciaName;
    private String sql = "";
    private PreparedStatement pstm = null;
    private ResultSet rset = null;     
    private Date desde;
    private Date hasta;
    private Double tot_aux ;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException
    {
      
    try
    {
        String database;
        database=ciaName;
        
        ServletOutputStream servletOutputStream = response.getOutputStream();
        String myPath =  getServletContext().getRealPath("/WEB-INF/reembolsable.jasper");
        String myPathXLS =  getServletContext().getRealPath("/WEB-INF/reembolsableXLS.jasper");
        byte[] bytes = null;
                try
                {
                    Connection conexion = null;
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
                    //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master");                    
                    String url = "jdbc:mysql://"+host.get(0).getValor()+":3306/"+database+"?characterEncoding=latin1&useConfigs=maxPerformance";
                    conexion = DriverManager.getConnection(url,"root","master");                    
                    //// parametros
                    desde = sdf.parse(request.getParameter("desde"));
                    hasta = sdf.parse(request.getParameter("hasta"));
                    sql =  "SELECT  SUM(d.precio*d.canate) AS tot_aux " 
                    + " FROM  exi_pedcab c "
                    + " INNER JOIN exi_peddet d ON c.numped = d.numped"
                    + " INNER JOIN exi_maepro m ON m.codPro = d.codmat"
                    + " WHERE d.canped IS null "
                    + " AND DATE(c.fecemi) >= '"+ sdf.format(desde)
                    +"' AND DATE(c.fecemi) <= '"+ sdf.format(hasta)+"'";
                    pstm = conexion.prepareStatement(sql);
                    rset = pstm.executeQuery();
                    rset.next();
                    tot_aux = rset.getDouble("tot_aux");
                    Map parametros = new HashMap();
                    parametros.put("desde",desde);
                    parametros.put("hasta",hasta);
                    parametros.put("tot_aux",tot_aux);
                    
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
