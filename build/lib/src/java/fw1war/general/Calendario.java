/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.general;

import datos.existencias.T_NECESIDADFacadeLocal;
import datos.existencias.T_MAEALMFacadeLocal;
import datos.existencias.T_MAEPROFacadeLocal;
import datos.existencias.T_NECESIDAD;
import datos.existencias.T_NOTCAB;
import datos.existencias.T_NOTCABFacadeLocal;
import datos.existencias.T_NOTCABPK;
import datos.existencias.T_NOTDET;
import datos.existencias.T_NOTDETFacadeLocal;
import datos.existencias.T_NOTDETPK;
import datos.general.T_PERIODOFacadeLocal;
import datos.general.T_TABSEC;
import datos.general.T_TABSECFacadeLocal;
import datos.general.T_TIPMOV;
import datos.incidente.Ptovta;
import datos.incidente.PtovtaFacadeLocal;
import datos.ventas.T_VTAPEDIDO;
import datos.ventas.T_VTAPEDIDOFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author wiljo
 */
public class Calendario {
    //Empresa
    String cia=Login.getCiaName();    
    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_NECESIDADFacadeLocal t_necesidadFacadeLocal = conexion.lookupT_NECESIDADFacadeLocal();
    T_PERIODOFacadeLocal   t_periodoFacadeLocal = conexion.lookupT_PERIODOFacadeLocal();
    T_MAEPROFacadeLocal    t_maeproFacadeLocal = conexion.lookupT_MAEPROFacadeLocal();
    T_MAEALMFacadeLocal    t_maealmFacadeLocal =  conexion.lookupT_MAEALMFacadeLocal();
    T_NOTCABFacadeLocal    t_notcabFacadeLocal =  conexion.lookupT_NOTCABFacadeLocal();
    T_NOTDETFacadeLocal    t_notdetFacadeLocal =  conexion.lookupT_NOTDETFacadeLocal();
    T_TABSECFacadeLocal    t_tabsecFacadeLocal = conexion.lookupT_TABSECFacadeLocal();
    T_VTAPEDIDOFacadeLocal t_vtapedidocFacadeLocal = conexion.lookupT_VTAPEDIDOFacadeLocal();
    PtovtaFacadeLocal      ptovtaFacadeLocal= conexion.lookupPtovtaFacadeLocal();
    
    //Entity
    private datos.existencias.T_NECESIDAD necesidad ;
    private List<datos.existencias.T_NECESIDAD> necesidades; 
    private datos.existencias.T_NECESIDAD tienda; 
    private List<datos.existencias.T_NECESIDAD> tiendas; 
    
    private datos.general.T_PERIODO t_periodo ;
    private List<datos.general.T_PERIODO> t_periodos; 
    private List<datos.existencias.T_MAEPRO> productos; 
    private List<datos.existencias.T_MAEALM> almacenes; 
    private String pedido;
    private String control;
    private Integer marca;
    //private ArrayList<String> marcas = new ArrayList<String>(Arrays.asList("MAC", "CLINIQUE", "ESTEE"));

    //otros
    private String guia = null;    
    private SimpleDateFormat sdf = new SimpleDateFormat("dd-MM");
    private T_TABSEC tabsec;
    private T_VTAPEDIDO vtapedido;
    private List<Ptovta> ptovtas;
    public static String ciaName = Login.ciaName;

    public Calendario()   {  
    }
    
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            pedido  = request.getParameter("pedido");
            control = request.getParameter("control");
            marca   = Integer.parseInt(request.getParameter("marca")); // posision en la cadena "1100"
        } catch (Exception ex) {
            request.setAttribute("mensaje", "Error cargaEditar" );
        }
    }
    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {

        try {
        //pedido = request.getParameter("pedido");
        //almacenes=t_maealmFacadeLocal.findAll();
        ptovtas=ptovtaFacadeLocal.findAll();
        productos=t_maeproFacadeLocal.findAll();
            //borra todo el pedido
            necesidades = t_necesidadFacadeLocal.findByPedido(pedido);
            for (datos.existencias.T_NECESIDAD necesidad : necesidades) {      
                t_necesidadFacadeLocal.remove(necesidad);
            }
            
            
            //inserta registros
            Double sum = 0.0;
            for (datos.existencias.T_MAEPRO producto : productos) {
                ///
                    for (Ptovta ptovta : ptovtas) { 
                        String key = request.getParameter(""+ptovta.getPtoVtaId()+ producto.getCodPro()+"");
                        if (key != null ) {
                        if (!key.isEmpty() ) {
                            Double cantidad =  Double.parseDouble(request.getParameter(ptovta.getPtoVtaId()+ producto.getCodPro()));
                            if (cantidad != 0.0) {
                                sum = sum + cantidad;
                                necesidad = new datos.existencias.T_NECESIDAD();
                                necesidad.setPedido(pedido);
                                //necesidad.setAlmacen(almacen);
                                necesidad.setIdptovta(ptovta);
                                necesidad.setArticulo(producto);
                                necesidad.setCantidad(cantidad);
                                necesidad.setEstado(1);
                                t_necesidadFacadeLocal.create(necesidad);
                            }
                        }
                        }
                    }
            }

            if (sum !=  Double.parseDouble(control) ) {
                request.setAttribute("mensaje", "Verifique total de control" ); 
            }else{ // GENERA GUIAS 
                
                vtapedido = t_vtapedidocFacadeLocal.find(Integer.parseInt(pedido));
                if (!vtapedido.getRef3().equals("PROCESADO") ) {            
                    //generaGuias(pedido, request.getParameter("marca"));
                    generaGuias(pedido, "1", vtapedido.getFecent()); // numero de serie
                    vtapedido.setRef3("PROCESADO");
                    t_vtapedidocFacadeLocal.edit(vtapedido);                
                    request.setAttribute("mensaje", "Guia generada correctamente" ); 
                }else{ 
                    request.setAttribute("mensaje", "No se han generado Guias porque el pedido ya esta PROCESADO" ); 
                }
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR11: " + Utiles.getExceptionMessage(ex));
        }
    }
    
    public String getCalendario() {

        StringBuffer resultado = new StringBuffer();
        resultado.append("<table border='1' >");
            resultado.append("<tr>");
                ptovtas=ptovtaFacadeLocal.findByFloor(marca);
                double [ ] colArray = new double [40];             
                int nCol =0 ;
                resultado.append("<td width=1px></td>");                    
                for (datos.incidente.Ptovta ptovta : ptovtas) {                
                        resultado.append("<td class='cols' align='center' width='10' >"+ptovta.getCorta()+"</td>");                    
                        colArray[nCol] = 0.0;
                        nCol ++ ;   
                }                
                resultado.append("<td class='cols'  align='center'>SubTotal</td>");
                resultado.append("<tr>");
                Double total = 0.0;
                productos=t_maeproFacadeLocal.findByNotClase("MAT");
                for (datos.existencias.T_MAEPRO producto : productos) {                
                        resultado.append("<td  class='headcol' width='20'>"+ producto.getNomPro()+"</td>");
                        ptovtas=ptovtaFacadeLocal.findByFloor(marca);
                        Double subtotal= 0.0; // suma producto de todos los almacenes
                        int col =0 ;
                        for (datos.incidente.Ptovta ptovta : ptovtas) {                
                            String cantidad= t_necesidadFacadeLocal.findByPedidoAmacenProducto(pedido, ptovta.getPtoVtaId(), producto.getCodPro());
                            resultado.append("<td class='filas'> <input  type='text' class='mytext' value='"+cantidad+"'  name='"+ptovta.getPtoVtaId()+ producto.getCodPro()+ "'  id='"+ptovta.getPtoVtaId()+ producto.getCodPro()+"'></td> ");
                            if (cantidad.isEmpty()) {  
                                cantidad="0";
                            }                            
                            subtotal = subtotal + Double.parseDouble(cantidad);                        
                            colArray[col] = colArray[col] + Double.parseDouble(cantidad);
                            col ++ ;   
                        }
                //total = total+subtotal;        
                resultado.append("<td class='filas'>"+subtotal+"</td> ");                        
                resultado.append("</tr>");
                //}
                }
                resultado.append("</tr>");        
                //resultado.append("<td>");  
                //resultado.append("<td>");  
                resultado.append("<td width=1px></td>");                    
                for(int i=0; i< nCol; i++){
                    resultado.append("<td class='filas'>"+colArray[i]+"</td> ");                                
                    total = total + colArray[i];
                }                
                resultado.append("<td class='filas'>"+total+"</td> ");                        
                
        resultado.append("</table>");
        return resultado.toString();
    }
    
    public  void generaGuias(String pedido,  String marca, Date fecEnt ){
                // genera GUIA
                String serie =  String.format("%03d",Integer.parseInt(marca) );
                tabsec = t_tabsecFacadeLocal.find(marca); //correlativo por marca
                int corr = tabsec.getNumSec();
                tiendas     = t_necesidadFacadeLocal.findPtoVta(pedido); // tiendas
                for (T_NECESIDAD tienda  : tiendas) { 
                    // cabecera
                    corr++ ;
                    T_NOTCAB guiaCab = new T_NOTCAB();
                    //String codAlm = tienda.almacen.getCodAlm();
                    String codAlm = "C00" ;// centro de operaciones
                    String clase = "NS"; // clase de movimiento nota de alida
                    Integer ptovta = tienda.getIdptovta().getPtoVtaId();
                    guiaCab.setEstadoId("1"); // activo
                    guiaCab.setFecDoc(fecEnt);
                    guiaCab.setTipMov (new T_TIPMOV("S90")); // entrega a terceros
                    guiaCab.setCodFlu(serie);
                    guiaCab.setNumPed(Integer.parseInt(pedido));
                    guiaCab.setPtovtaId(tienda.getIdptovta());
                    guiaCab.setT_NOTCABPK(new T_NOTCABPK(codAlm, clase, corr ));
                    t_notcabFacadeLocal.create(guiaCab); // graba cabecera
                    // detalle
                    int sec=1;
                    necesidades = t_necesidadFacadeLocal.findByPedidoArticulo(pedido,ptovta); // articulos x ptovta
                    for (datos.existencias.T_NECESIDAD necesidad : necesidades) { 
                    if ( necesidad.getCantidad()!= 0 ) {
                        T_NOTDET guiaDet = new T_NOTDET();
                        guiaDet.setT_NOTDETPK(new T_NOTDETPK(codAlm, clase , corr, sec ));
                        guiaDet.setCodPro(necesidad.articulo.getCodPro());
                        guiaDet.setCanEnt(necesidad.getCantidad());
                        guiaDet.setCanEntCons(necesidad.getCantidad());
                        t_notdetFacadeLocal.create(guiaDet);
                        sec++ ;
                    } //endif
                    } //endfor
                tabsec.setNumSec(corr);
                t_tabsecFacadeLocal.edit(tabsec); // ACTUALIZA CORRELATIVO POR MARCA
                }
            // fin
    }
    
    public void procesaExcel(HttpServletRequest request, HttpServletResponse response, HttpSession session) {

        try {
        //pedido = request.getParameter("pedido");
        almacenes=t_maealmFacadeLocal.findAll(cia);
        productos=t_maeproFacadeLocal.findAll();
            //borra todo el pedido
            necesidades = t_necesidadFacadeLocal.findByPedido(pedido);
            for (datos.existencias.T_NECESIDAD necesidad : necesidades) {      
                t_necesidadFacadeLocal.remove(necesidad);
            }
            //inserta registros
            Double sum = 0.0;
            for (datos.existencias.T_MAEPRO producto : productos) {
                ///
                    for (datos.existencias.T_MAEALM almacen : almacenes) { 
                        String key = request.getParameter(""+almacen.getCodAlm()+ producto.getCodPro()+"");
                        if (key != null) {
                            Double cantidad =  Double.parseDouble(request.getParameter(almacen.getCodAlm()+ producto.getCodPro()));
                            if (cantidad != 0.0) {
                                sum = sum + cantidad;
                                necesidad = new datos.existencias.T_NECESIDAD();
                                necesidad.setPedido(pedido);
                                necesidad.setAlmacen(almacen);
                                necesidad.setArticulo(producto);
                                necesidad.setCantidad(cantidad);
                                necesidad.setEstado(1);
                                t_necesidadFacadeLocal.create(necesidad);
                            }
                        }
                    }
            }

            if (sum !=  Double.parseDouble(control) ) {
                request.setAttribute("mensaje", "Verifique total de control" ); 
            }else{ // GENERA GUIAS 
                vtapedido = t_vtapedidocFacadeLocal.find(Integer.parseInt(pedido));
                if (!vtapedido.getRef3().equals("PROCESADO") ) {            
                    generaGuias(pedido, request.getParameter("marca"),vtapedido.getFecent());
                    vtapedido.setRef3("PROCESADO");
                    t_vtapedidocFacadeLocal.edit(vtapedido);                
                    request.setAttribute("mensaje", "Guia generada correctamente" ); 
                }else{ 
                    request.setAttribute("mensaje", "No se han generado Guias porque el pedido ya esta PROCESADO" ); 
                }
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR1: " + Utiles.getExceptionMessage(ex));
        }
    }

    public String getPedido() {
        return pedido;
    }

    public void setPedido(String pedido) {
        this.pedido = pedido;
    }

}
