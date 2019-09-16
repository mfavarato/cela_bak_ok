/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.existencias;

import datos.existencias.T_MAEALM;
import datos.existencias.T_MAEALMFacadeLocal;
import datos.existencias.T_MAEPRO;
import datos.existencias.T_MAEPROFacadeLocal;
import datos.existencias.T_MOVEXIFacadeLocal;
import datos.existencias.T_NOTCAB;
import datos.existencias.T_NOTCABFacadeLocal;
import datos.existencias.T_NOTCABPK;
import datos.existencias.T_NOTDET;
import datos.existencias.T_NOTDETFacadeLocal;
import datos.existencias.T_NOTDETPK;
import datos.general.T_CLAMOV;
import datos.general.T_CLAMOVFacadeLocal;
import datos.general.T_TABSEC;
import datos.general.T_TABSECFacadeLocal;
import datos.general.T_TIPMOV;

import datos.general.T_TIPMOVFacadeLocal;
import datos.ventas.T_VTAPEDIDO;
import datos.ventas.T_VTAPEDIDOFacadeLocal;
import fw1war.seguridad.Login;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.Formatter;
import java.util.List;

public class NotaAlmacen {
    //Empresa
    String cia=Login.getCiaName();
    Formatter fmt = new Formatter();
    Conexion conexion = new Conexion();
    //Facades para conexion    
    T_TIPMOVFacadeLocal t_tipmovFacadeLocal = conexion.lookupT_TIPMOVFacadeLocal();
    T_MAEALMFacadeLocal t_maealmFacadeLocal = conexion.lookupT_MAEALMFacadeLocal();
    T_MOVEXIFacadeLocal t_movexiFacadeLocal = conexion.lookupT_MOVEXIFacadeLocal();
    T_NOTCABFacadeLocal t_notcabFacadeLocal = conexion.lookupT_NOTCABFacadeLocal();
    T_NOTDETFacadeLocal t_notdetFacadeLocal = conexion.lookupT_NOTDETFacadeLocal();
    T_TABSECFacadeLocal t_tabsecFacadeLocal = conexion.lookupT_TABSECFacadeLocal();
    T_CLAMOVFacadeLocal t_clamovFacadeLocal = conexion.lookupT_CLAMOVFacadeLocal();
    T_MAEPROFacadeLocal t_maeproFacadeLocal = conexion.lookupT_MAEPROFacadeLocal();
    T_VTAPEDIDOFacadeLocal vtapedidoFacadeLocal = conexion.lookupT_VTAPEDIDOFacadeLocal();    
    
    //Entity
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    private String modo;    
    private T_MAEPRO nomPro;
    private T_NOTCAB notaCab;
    private T_NOTDET notaDet;
    private T_NOTCABPK notaCabPK;
    private T_MAEALM almacen;   
    private T_TIPMOV tipMov;
    private T_CLAMOV claMov;
    private List<T_NOTDET> notaDets;

    //private T_TABSEC secuencia;
    private String alm;
    private String cla;
    private String num;
    private String sec;
    private String siguientePagina;
    private T_TABSEC tabsec;
    private Integer new_num ;
    private Integer serie ;

    public NotaAlmacen() {
    }
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
    //Parametros
    num = request.getParameter("num");
    alm = request.getParameter("alm");
    cla = request.getParameter("cla");
    try {
        if (num == null) {
            notaCab = new T_NOTCAB();
            modo = "Nuevo";
        } else {                
            notaCab = t_notcabFacadeLocal.find(alm,cla,Integer.parseInt(num));
            modo = "Editar";
        }
    } catch (Exception ex) {
        request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
    }
}
    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String fec = request.getParameter("dat_fecha");
            String ped = request.getParameter("num_pedido");
            String tip = request.getParameter("cmb_tipo");
                //Atributos Simple                
                notaCab.setEstadoId("1"); // activo
                notaCab.setFecDoc(sdf.parse(request.getParameter("dat_fecha")));
                notaCab.setTipMov (new T_TIPMOV(request.getParameter("cmb_tipo")));
                //Atributos  llave primaia                
                if (notaCab.getT_NOTCABPK() == null ) {
                    alm = request.getParameter("cmb_almacen");
                    cla = request.getParameter("cmb_clase");
                    //* correlativo por marca                    
                    almacen = t_maealmFacadeLocal.find(cia,alm);                        
                    tabsec = t_tabsecFacadeLocal.findBycodlOC(almacen.getCodLoc()); //correlativo por marca
                    new_num =  tabsec.getNumSec();
                    serie   =  Integer.parseInt(tabsec.getCodSec());
                    new_num ++ ;
                    tabsec.setNumSec(new_num);
                    t_tabsecFacadeLocal.edit(tabsec); // ACTUALIZA CORRELATIVO POR MARCA
                    //
                    notaCab.setCodFlu(String.format("%03d", serie));
                    notaCab.setT_NOTCABPK(new T_NOTCABPK(alm, cla, new_num ));
                    t_notcabFacadeLocal.create(notaCab);
                } else {
                    t_notcabFacadeLocal.edit(notaCab);
                }
            siguientePagina = "editaNotaDetalle.jsp?alm="+alm+"&cla="+cla+"&num="+new_num;
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible asignar el correlativo, revise la tabla exi_maealm" );
        }
    }
    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            datos.existencias.T_NOTCAB notaCabBorrar = t_notcabFacadeLocal.find(alm,cla,Integer.parseInt(num));
            if (notaCabBorrar != null && notaCabBorrar.getT_NOTCABPK() != null && !notaCabBorrar.getT_NOTCABPK().equals("")) {
                t_notcabFacadeLocal.remove(notaCabBorrar);
                request.setAttribute("mensaje", "La nota " + request.getParameter("cod") + "' fue borrado");
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }    
    public void procesaAnular(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            notaDets = t_notdetFacadeLocal.findAll(alm,cla,Integer.parseInt(num));
            for (T_NOTDET notaDet: notaDets) {
                notaDet.setDocRef("ANULADO");
                t_notdetFacadeLocal.edit(notaDet);
            }
            
            datos.existencias.T_NOTCAB notaCabBorrar = t_notcabFacadeLocal.find(alm,cla,Integer.parseInt(num));
            if (notaCabBorrar != null && notaCabBorrar.getT_NOTCABPK() != null && !notaCabBorrar.getT_NOTCABPK().equals("")) {
                notaCabBorrar.setEstadoId("0"); // anulada
                t_notcabFacadeLocal.edit(notaCabBorrar);
                request.setAttribute("mensaje", "La nota fue anulada");
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }    
    public void cargaEditarDetalle(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        //Parametros                
        num = request.getParameter("num");
        alm = request.getParameter("alm");
        cla = request.getParameter("cla");
        sec = request.getParameter("sec");
        try {
            if (sec == null) {
                notaDet = new T_NOTDET();
                modo = "Nuevo";
            } else {                
                notaDet = t_notdetFacadeLocal.findDet(alm,cla,Integer.parseInt(num),Integer.parseInt(sec));
                modo = "Editar";
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    public void procesaEditarDetalle(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {            
            String codpro = request.getParameter("cmb_producto");
            Double cosuni  = Double.parseDouble(request.getParameter("det_costo"));
            Float fcosuni  = Float.parseFloat(request.getParameter("det_costo"));
            if (!request.getParameter("det_cantidad").equals("")  ) {
                Double canent  = Double.parseDouble(request.getParameter("det_cantidad"));
            } else {
                Double canent  = 0.0;
            }
            Double canEntCons  = Double.parseDouble(request.getParameter("det_cantidad_cons"));
            //no se borran ni modifican registros                
            notaDet.setCodPro(codpro);
            //notaDet.setCanEnt(canent);
            notaDet.setCanEntCons(canEntCons);
            notaDet.setCosUni(cosuni);
            // graba costo unitario en maestro de productos
            //T_MAEPRO t_maepro = t_maeproFacadeLocal.find(codpro);
            //t_maepro.setCosuni(fcosuni);
            //t_maeproFacadeLocal.edit(t_maepro);
            
            if (modo == "Nuevo" ) {
                int cor  = t_notdetFacadeLocal.correlativo(alm, cla, Integer.parseInt(num));
                notaDet.setT_NOTDETPK(new T_NOTDETPK(alm, cla , Integer.parseInt(num), cor+1));
                t_notdetFacadeLocal.create(notaDet);
                //siguientePagina = "listaAlmacen.jsp?resultadoEditar=2";
            } else {
                t_notdetFacadeLocal.edit(notaDet);
                //siguientePagina = "listaAlmacen.jsp?resultadoEditar=2";
            }
            response.sendRedirect("editaNotaAlmacen.jsp?alm="+alm+"&cla="+cla+"&num="+num);
        } catch (Exception ex) {
            request.setAttribute("mensaje", ex );
        }
    }
    public void procesaBorrarDetalle(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {            
            //T_NOTDET notaDetBorrar = t_notdetFacadeLocal.findDet(alm, cla, Integer.parseInt(num), Integer.parseInt(sec) );
            if (notaDet != null ) {
                //notaDet.setModificacionUsuario("9");
                //t_notdetFacadeLocal.edit(notaDet);
                t_notdetFacadeLocal.remove(notaDet);
                response.sendRedirect("editaNotaAlmacen.jsp?alm="+alm+"&cla="+cla+"&num="+num);
            }
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR al eliminar detalle " + Utiles.getExceptionMessage(ex));
        }
    }
//Getters and Setters
    
    public String getModo() {
        return modo;
    }
    public List getNotas() {
        List<datos.existencias.T_NOTCAB> notas = t_notcabFacadeLocal.findAll();
        return notas;
    }
    public T_NOTCAB getNotaCab() {
        return notaCab;
    }
    public void setNotaCab(T_NOTCAB notaCab) {
        this.notaCab = notaCab;
    }
    public T_NOTCABPK getNotaCabPK() {
        return notaCabPK;
    }
    public void setNotaCabPK(T_NOTCABPK notaCabPK) {
        this.notaCabPK = notaCabPK;
    }
    public T_TIPMOV getTipMov() {
        return tipMov;
    }
    public void setTipMov(T_TIPMOV tipMov) {
        this.tipMov = tipMov;
    }
    public List getTipos() {
        List<datos.general.T_TIPMOV> tipos = t_tipmovFacadeLocal.findAll();
        return tipos;
    }
    public List getAlmacenes() {
        List<datos.existencias.T_MAEALM> almacenes = t_maealmFacadeLocal.findAll(cia);
        return almacenes;
    }
    public T_CLAMOV getClaMov() {
        return claMov;
    }
    public void setClaMov(T_CLAMOV claMov) {
        this.claMov = claMov;
    }
    public String getNombreAlmacen(String codAlm) {
        T_MAEALM  t_almacen = t_maealmFacadeLocal.find(cia,codAlm);
        return t_almacen.getNomAlm();
    }    
    public String getNombreClase(String codCla) {
        T_CLAMOV  t_clase = t_clamovFacadeLocal.find(codCla);
        return t_clase.getNomClaMov();
    }
    public String getNumNota(String codAlm, Integer num) {
        String numero = null ;
        numero = codAlm+fmt.format("%06d",num) ;
        return numero;
    }
    public String getNombreTipo(String codTip) {
            if (codTip == "") {
                return codTip;
            } else {                
                T_TIPMOV  t_tipo = t_tipmovFacadeLocal.find(codTip);
                return t_tipo.getNomTipMov();
            }
    }
    public String getFloor(Integer numPed) {
        T_VTAPEDIDO pedido = vtapedidoFacadeLocal.find(numPed);
        String descripcion  = pedido.getIdmarca().getDescripcion() ;
        return descripcion;
    }
    
    public void setNotaDets(List<T_NOTDET> notaDets) {
        this.notaDets = notaDets;
    }
    public T_NOTDET getNotaDet() {
        return notaDet;
    }
    public void setNotaDet(T_NOTDET notaDet) {
        this.notaDet = notaDet;
    }
    public List getNotaDets() {
        if (num == null) {
            notaDets = null;
        } else {                
           notaDets = t_notdetFacadeLocal.findAll(alm, cla, Integer.parseInt(num));
        }
        return notaDets;
    }

    public String getAlm() {
        return alm;
    }

    public void setAlm(String alm) {
        this.alm = alm;
    }

    public String getCla() {
        return cla;
    }

    public void setCla(String cla) {
        this.cla = cla;
    }

    public String getNum() {
        return num;
    }

    public void setNum(String num) {
        this.num = num;
    }

    public String getSec() {
        return sec;
    }

    public void setSec(String sec) {
        this.sec = sec;
    }
    
}
