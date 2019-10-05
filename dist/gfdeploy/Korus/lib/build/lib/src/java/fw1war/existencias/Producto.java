/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.existencias;

/**
 *
 * @author Administrador
 */

import datos.existencias.T_MAEPRO;
import datos.existencias.T_MAEPROFacadeLocal;
import datos.existencias.T_TIPPRO;
import datos.existencias.T_TIPPROFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.Formatter;
import java.util.List;
import javax.persistence.NoResultException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


/**
 *
 * @author Mario
 */
public class Producto {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    T_MAEPROFacadeLocal t_maeproFacadeLocal = conexion.lookupT_MAEPROFacadeLocal();
    T_TIPPROFacadeLocal t_tipproFacadeLocal = conexion.lookupT_TIPPROFacadeLocal();
    //Entity
    private datos.existencias.T_MAEPRO t_maepro ;
    Formatter fmt = new Formatter();
    //otros
    String modo = null;
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");
    private T_TIPPRO tippro;
    private T_TIPPRO t_tippro;
    List<T_MAEPRO> insumos;
    public static String ciaName = Login.ciaName;   
    /**
     *
     */
    public Producto() {
    }

    /**
     *
     * @param request
     * @param response
     * @param session
     */
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                t_maepro = new datos.existencias.T_MAEPRO();
                modo = "Nuevo";
            } else {
                t_maepro = t_maeproFacadeLocal.find(cod);
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el registro" );
        }
    }

    /**
     *
     * @param request
     * @param response
     * @param session
     */
    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            tippro = new T_TIPPRO(request.getParameter("txt_producto_tipo"));
            t_tippro = t_tipproFacadeLocal.find(request.getParameter("txt_producto_tipo"));
            String abr= t_tippro.getAbrTipPro();
            //Atributos Simple
            String x1 = request.getParameter("txt_producto_trans1") != null ? "1":"0" ;
            String x2 = request.getParameter("txt_producto_trans2") != null ? "1":"0" ;
            String x3 = request.getParameter("txt_producto_trans3") != null ? "1":"0" ;
            String x4 = request.getParameter("txt_producto_trans4") != null ? "1":"0" ;
            
            //t_maepro.setCodPro(request.getParameter("txt_producto_codigo"));
            t_maepro.setTipPro( tippro);
            t_maepro.setCodequivpro(request.getParameter("txt_producto_equivalente"));
            t_maepro.setNomPro(request.getParameter("txt_producto_descripcion"));
            t_maepro.setAbrnompro(request.getParameter("txt_producto_breve"));
            t_maepro.setUnidmed(request.getParameter("txt_producto_unidad"));
            //t_maepro.setTipexiSUNAT(request.getParameter("txt_producto_SUNAT"));
            t_maepro.setAfectoIGV(request.getParameter("txt_producto_afecto"));
            t_maepro.setEstado(request.getParameter("txt_producto_estado"));
            t_maepro.setTiptransac(x1+x2+x3+x4);
            t_maepro.setCosuni(Float.parseFloat(request.getParameter("txt_producto_costo")));

            if (t_maepro.getCodPro()== null || t_maepro.getCodPro().equals("")) {
                int sec  = t_maeproFacadeLocal.secuencia(tippro);
                String codpro=abr+fmt.format("%04d",sec+1) ;
                t_maepro.setCodPro(codpro);
                t_maeproFacadeLocal.create(t_maepro);
                siguientePagina = "listaProducto.jsp?resultadoEditar=1";
            } else {
                t_maeproFacadeLocal.edit(t_maepro);
                siguientePagina = "listaProducto.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    /**
     *
     * @param request
     * @param response
     * @param session
     */
    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.existencias.T_MAEPRO t_maeproBorrar = t_maeproFacadeLocal.find(request.getParameter("cod"));
            if (t_maeproBorrar != null && t_maeproBorrar.getCodPro()!= null && !t_maeproBorrar.getCodPro().equals("")) {
                t_maeproFacadeLocal.remove(t_maeproBorrar);
                request.setAttribute("mensaje", "El producto fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    /**
     *
     * @param request
     * @param response
     * @param session
     */
    public void procesaPrecio(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
        List<T_MAEPRO> insumos = t_maeproFacadeLocal.findByClase("C");  // clase "C" insumos
            for (T_MAEPRO insumo : insumos) {
                // graba costo unitario
                String s_cosuni = request.getParameter("txt_precio_" + insumo.getCodPro());
                Float  f_cosuni = Float.parseFloat(s_cosuni);
                insumo.setCosuni(f_cosuni);      
                t_maeproFacadeLocal.edit(insumo);                
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    /**
     *
     * @return
     */
    public String getPrecio() {
        StringBuffer resultado = new StringBuffer();
        resultado.append("<table   border='1' >");          
        List<T_MAEPRO> insumos = t_maeproFacadeLocal.findByClase("C");   // clase "C" insumos
            
            for (T_MAEPRO insumo : insumos) {
                resultado.append("<tr>");
                resultado.append("<td width=100px>");                                
                resultado.append("<font size='4'>");                
                resultado.append(insumo.getCodPro());
                
                
                resultado.append("<td width=400px>");                
                resultado.append("<font size='4'>");                
                resultado.append(insumo.getNomPro());
                
                resultado.append("<td width=50px  class='tabla_detalle_columna_izquierda'>");                
                resultado.append(insumo.getUnidmed());
                
                resultado.append("</font>");
                // input costo unitario                
                resultado.append("<td width=60px ><input type='text'  size='8'  id='txt_precio_" + insumo.getCodPro() + "' name='txt_precio_" + insumo.getCodPro() + "'"
                                + " value='"+ insumo.getCosuni()+"' >");               
                resultado.append("<td width=50px  class='tabla_detalle_columna_izquierda' >  soles ");                
                resultado.append("</tr>");                
            }
        resultado.append("</table>");
        return resultado.toString();
    }

    //Getters and Setters

    /**
     *
     * @return
     */
    public String getModo() {
        return modo;
    }

    /**
     *
     * @return
     */
    public List getT_maepros() {
        List<datos.existencias.T_MAEPRO> t_maepros = t_maeproFacadeLocal.findAll();
        return t_maepros;
    }

    /**
     *
     * @return
     */
    public List getT_sinformula() {
        List<datos.existencias.T_MAEPRO> t_sinformula = t_maeproFacadeLocal.findSinFormula();
        return t_sinformula;
    }

    /**
     *
     * @param clase
     * @return
     */
    public List getT_maeproTipos(String clase) {
        List<datos.existencias.T_MAEPRO> t_maeprotipos = t_maeproFacadeLocal.findByClase(clase);
        return t_maeprotipos;
    }

    /**
     *
     * @return
     */
    public datos.existencias.T_MAEPRO getT_maepro() {
        return t_maepro;
    }

    /**
     *
     * @param t_maepro
     */
    public void setT_maepro(datos.existencias.T_MAEPRO t_maepro) {
        this.t_maepro = t_maepro;
    }

    /**
     *
     * @return
     */
    public T_TIPPRO getTippro() {
        return tippro;
    }

    /**
     *
     * @param tippro
     */
    public void setTippro(T_TIPPRO tippro) {
        this.tippro = tippro;
    }

    /**
     *
     * @param codpro
     * @return
     */
    public String getNombre(String codpro)  {
       T_MAEPRO t_pronom =  t_maeproFacadeLocal.find(codpro);
            if (t_pronom == null ) {
                   return  "";
            }
       return  t_pronom.getNomPro() ;
    }
    
    /**
     *
     * @param codpro
     * @return
     */
    public String getUnidad(String codpro)  {
       T_MAEPRO unidad =  t_maeproFacadeLocal.find(codpro);
            if (unidad == null ) {
                   return  "";
            }
       return  unidad.getUnidmed();
    }

    /**
     *
     * @param codpro
     * @return
     */
    public Float getCostoMD(String codpro)  {
       T_MAEPRO t_cospro =  t_maeproFacadeLocal.find(codpro);
       return t_cospro.getCosuni(); //costo de material directo
    }
}
