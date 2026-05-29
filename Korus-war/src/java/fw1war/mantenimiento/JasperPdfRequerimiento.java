/*
* To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.existencias.T_PEDCAB;
import datos.existencias.T_PEDCABFacadeLocal;
import datos.existencias.T_PEDDETFacadeLocal;
import datos.general.T_TABDETFacadeLocal;
import datos.seguridad.RolFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import datos.seguridad.Usuariorol;
import datos.seguridad.UsuariorolFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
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
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.JasperRunManager;
import net.sf.jasperreports.engine.export.ooxml.JRXlsxExporter;
import net.sf.jasperreports.engine.util.JRLoader;
import net.sf.jasperreports.export.SimpleExporterInput;
import net.sf.jasperreports.export.SimpleOutputStreamExporterOutput;
import net.sf.jasperreports.export.SimpleXlsxReportConfiguration;

public class JasperPdfRequerimiento extends HttpServlet {
    //Conexión
    private final Conexion conexion = new Conexion();
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
    T_PEDCABFacadeLocal pedcabFacadeLocal = conexion.lookupT_PEDCABFacadeLocal();
    T_PEDDETFacadeLocal peddetFacadeLocal = conexion.lookupT_PEDDETFacadeLocal();
    java.util.Locale locale=new Locale("es","PE");
    public static String ciaName = Login.ciaName;
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException
    {

        ServletOutputStream servletOutputStream = response.getOutputStream();
        String myPath =  getServletContext().getRealPath("/WEB-INF/requerimiento_new.jasper");
        String myPathXLS =  getServletContext().getRealPath("/WEB-INF/requerimiento_xls.jasper");
        byte[] bytes = null;
        //// parametros
        Integer numped=Integer.parseInt(request.getParameter("numped"));
        T_PEDCAB pedcab= pedcabFacadeLocal.find(numped);
        Map parametros = new HashMap();
        parametros.put("numped",numped);
        parametros.put("fecha",pedcab.getFecemi());
        parametros.put("descripcion",pedcab.getObsped());
        parametros.put("movilidad",pedcab.getMovilidad());
        parametros.put(JRParameter.REPORT_LOCALE, locale);
        String sw = request.getParameter("sw");        
                try
                {
                    String database = ciaName;
                    Connection conexion = null;
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
                    //conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/korus","root","master"); 
                    String url = "jdbc:mysql://"+host.get(0).getValor()+":3306/"+database+"?characterEncoding=latin1&useConfigs=maxPerformance";
                    conexion = DriverManager.getConnection(url,"root","master");                    
                    if ( sw.equals("true") ) {  
                        FileInputStream fis = new FileInputStream(myPathXLS); 
                        BufferedInputStream bufferedInputStream = new BufferedInputStream(fis);                        
                        JasperReport jasperReport = (JasperReport) JRLoader.loadObject(bufferedInputStream);
                        parametros.put(JRParameter.IS_IGNORE_PAGINATION, true);
                        ////
                        //InputStream inputStream = JRLoader.getResourceInputStream(myPathXLS);// read report as input stream 
                        //JasperReport  jasperReport = JasperCompileManager.compileReport(JRXmlLoader.load(inputStream)); // compile report
                        ///
                        JasperPrint jasperPrint = JasperFillManager.fillReport(jasperReport, parametros, conexion); // xls
                        JRXlsxExporter exporter = new JRXlsxExporter();
                        exporter.setExporterInput(new SimpleExporterInput(jasperPrint));
                        //File outputFile = new File("e://excelReporte.xlsx");
                        String outputFile = "excelReporte.xlsx";
                        exporter.setExporterOutput(new SimpleOutputStreamExporterOutput(outputFile));
                        SimpleXlsxReportConfiguration configuration = new SimpleXlsxReportConfiguration(); 
                        configuration.setDetectCellType(true);//Set configuration as you like it!!
                        configuration.setCollapseRowSpan(false);
                        configuration.setCollapseRowSpan(true);
                        configuration.setRemoveEmptySpaceBetweenRows(Boolean.TRUE);
                        configuration.setShowGridLines(Boolean.TRUE);
                        exporter.setConfiguration(configuration);
                        exporter.exportReport();
                        File f = new File("excelReporte.xlsx");
                        FileInputStream fin = new FileInputStream(f);
                        ServletOutputStream outStream = response.getOutputStream();
                        // SET THE MIME TYPE.
                        response.setContentType("application/vnd.ms-excel");
                        // set content dispostion to attachment in with file name.
                        // case the open/save dialog needs to appear.
                        response.setHeader("Content-Disposition", "attachment;filename=excelReporte.xlsx");

                        byte[] buffer = new byte[1024];
                        int n = 0;
                        while ((n = fin.read(buffer)) != -1) {
                        outStream.write(buffer, 0, n);
                        System.out.println(buffer);
                        }
                        outStream.flush();
                        fin.close();
                        outStream.close();
                    }else{
                        bytes = JasperRunManager.runReportToPdf(myPath, parametros, conexion); // pdf
                        response.setContentType("application/pdf");
                        response.setContentLength(bytes.length);                    
                        servletOutputStream.write(bytes, 0, bytes.length);
                        servletOutputStream.flush();
                        servletOutputStream.close();
                    }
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
                    Logger.getLogger(JasperPdfRequerimiento.class.getName()).log(Level.SEVERE, null, ex);
                } catch (SQLException ex) {
                    Logger.getLogger(JasperPdfRequerimiento.class.getName()).log(Level.SEVERE, null, ex);
                }
  }
}
