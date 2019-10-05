/*
* To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;
import datos.existencias.T_MAEALM;
import datos.existencias.T_MAEALMFacadeLocal;
import datos.existencias.T_NOTCAB;
import datos.existencias.T_NOTCABFacadeLocal;
import datos.existencias.T_NOTDETFacadeLocal;
import datos.general.T_TABDETFacadeLocal;
import datos.incidente.Ptovta;
import datos.incidente.PtovtaFacadeLocal;
import datos.seguridad.Usuario;
import datos.seguridad.UsuarioFacadeLocal;
import datos.ventas.T_VTAPEDIDO;
import datos.ventas.T_VTAPEDIDOFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.text.DecimalFormat;
import java.text.NumberFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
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

import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.export.JRPdfExporter;
import net.sf.jasperreports.export.ExporterInput;
import net.sf.jasperreports.export.OutputStreamExporterOutput;
import net.sf.jasperreports.export.SimpleExporterInput;
import net.sf.jasperreports.export.SimpleOutputStreamExporterOutput;

public class PdfServletGuiaPrint extends HttpServlet {
    //Empresa
    String cia=Login.getCiaName();
    //Conexión
    Conexion conexion = new Conexion();
    
    //Facades
    T_VTAPEDIDOFacadeLocal vtapedidoFacadeLocal = conexion.lookupT_VTAPEDIDOFacadeLocal();        
    T_NOTCABFacadeLocal notcabFacadeLocal = conexion.lookupT_NOTCABFacadeLocal();
    T_NOTDETFacadeLocal notdetFacadeLocal = conexion.lookupT_NOTDETFacadeLocal();
    T_MAEALMFacadeLocal maealmFacadeLocal = conexion.lookupT_MAEALMFacadeLocal();
    PtovtaFacadeLocal ptovtaFacadeLocal = conexion.lookupPtovtaFacadeLocal();
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();
   //Entity
    //otros
    private SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy ");
    String cod;
    private   NumberFormat formatter;
    private T_NOTCAB notcab;
    private T_MAEALM maealm;
    private Ptovta ptovta;
    private Usuario usuario;
    private T_VTAPEDIDO pedido;
    private Iterable<T_NOTCAB> guias;
    //private Integer cia=16;

   
  protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException  {      
        try {
            String[] imprime= request.getParameter("imprime").split(",");
            List<String> guiasList = Arrays.asList(imprime);
            Connection conexion = null;
            Class.forName("com.mysql.jdbc.Driver");
            List<datos.general.T_TABDET> host= tabdetFacadeLocal.findFilas("HOST");
            conexion = DriverManager.getConnection("jdbc:mysql://"+host.get(0).getValor()+":3306/cela","root","master");
            formatter = new DecimalFormat("#,###,###");
            List<JasperPrint> jasperPrintList = new ArrayList<JasperPrint>();
            
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            ServletOutputStream servletOutputStream = response.getOutputStream();
            String myReport =  getServletContext().getRealPath("/WEB-INF/guia.jasper");                    
            byte[] bytes = null;
            guias = notcabFacadeLocal.findImprime(guiasList);
            for (datos.existencias.T_NOTCAB guia : guias) {
                    Integer pdv  = guia.getPtovtaId().getPtoVtaId();
                    String alm  = "C00";
                    String  cla  = guia.getT_NOTCABPK().getClaMov();
                    Integer num = guia.getT_NOTCABPK().getNumMov();
                    ptovta =  ptovtaFacadeLocal.find(pdv);
                    notcab = notcabFacadeLocal.find(alm, cla, num);
                    maealm =  maealmFacadeLocal.find(cia,alm);
                    usuario = usuarioFacadeLocal.findByUsuario(ptovta.getCentrocentroId().getContactoId1());
                    String fecha     = sdf.format(notcab.getFecDoc());
                    String direccion = ptovta.getCentrocentroId().getDireccion();
                    String contacto  = usuario.getNombres()+" "+usuario.getApellidoPaterno();
                    String serie     = notcab.getCodFlu();
                    String corto     = ptovta.getCorta();
                    String largo     = ptovta.getCentrocentroId().getDescripcion();
                    String local     = ptovta.getFloorfloorId().getDescripcion();
                    String room      = ptovta.getRoomroomId().getDescripcion();
                    String contactoGuia = ptovta.getContacto();
                    pedido    = vtapedidoFacadeLocal.find(notcab.getNumPed());
                    String fecha_ped   = sdf.format(pedido.getFecent());
                    //// parametros
                    Map parametros1 = new HashMap();
                    parametros1.put("fecha",fecha_ped);
                    parametros1.put("direccion",direccion);
                    parametros1.put("contacto",contacto);
                    parametros1.put("cla","NS");
                    parametros1.put("num",num);
                    parametros1.put("serie",serie);
                    parametros1.put("alm",alm);
                    parametros1.put("corto",corto);
                    parametros1.put("largo",largo);
                    parametros1.put("local",local);
                    parametros1.put("room",room);
                    parametros1.put("contactoGuia",contactoGuia);
                    parametros1.put("copia","REMITENTE");

                    Map parametros2 = new HashMap();
                    parametros2.put("fecha",fecha_ped);
                    parametros2.put("direccion",direccion);
                    parametros2.put("contacto",contacto);
                    parametros2.put("cla","NS");
                    parametros2.put("num",num);
                    parametros2.put("serie",serie);
                    parametros2.put("alm",alm);
                    parametros2.put("corto",corto);
                    parametros2.put("largo",largo);
                    parametros2.put("local",local);
                    parametros2.put("room",room);
                    parametros2.put("contactoGuia",contactoGuia);
                    parametros2.put("copia","DESTINATARIO");
                    // copias
                    JasperPrint jasperPrint1 = JasperFillManager.fillReport(myReport, parametros1, conexion);
                    jasperPrintList.add(jasperPrint1);
                    JasperPrint jasperPrint2 = JasperFillManager.fillReport(myReport, parametros2, conexion);
                    jasperPrintList.add(jasperPrint2);
            } // for
            // print report to file
            JRPdfExporter exporter = new JRPdfExporter();
            exporter.setExporterOutput(new SimpleOutputStreamExporterOutput(out));
            exporter.setExporterInput(SimpleExporterInput.getInstance(jasperPrintList));
            exporter.exportReport();
            bytes = out.toByteArray();
            //
            response.setContentType("application/pdf");
            response.setContentLength(bytes.length);
            servletOutputStream.write(bytes, 0, bytes.length);
            servletOutputStream.flush();
            servletOutputStream.close();
        } // doGet
        catch (ClassNotFoundException ex) {
            Logger.getLogger(PdfServletGuiaPrint.class.getName()).log(Level.SEVERE, null, ex);
        } catch (SQLException ex) {
            Logger.getLogger(PdfServletGuiaPrint.class.getName()).log(Level.SEVERE, null, ex);
        } catch (JRException ex) {
            Logger.getLogger(PdfServletGuiaPrint.class.getName()).log(Level.SEVERE, null, ex);
        }
            }
}
