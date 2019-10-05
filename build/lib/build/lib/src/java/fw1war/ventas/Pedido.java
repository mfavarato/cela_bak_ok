/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.ventas;

import datos.existencias.T_MAEPRO;
import datos.incidente.Floor;
import datos.incidente.FloorFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import fw1war.mantenimiento.*;
import datos.ventas.T_VTAPEDIDO;
import datos.ventas.T_VTAPEDIDOFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Tools;
import fw1war.utiles.Utiles;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


/**
 *
 * @author Mario
 */
public class Pedido {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    private T_VTAPEDIDOFacadeLocal vtapedidoFacadeLocal = conexion.lookupT_VTAPEDIDOFacadeLocal();    
    private UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    
    
    String modo = null;
    private T_MAEPRO    maepro ;
    private T_VTAPEDIDO vtapedido ;
    private  List<datos.ventas.T_VTAPEDIDO> vtapedidos = null;
    private  List<datos.ventas.T_VTAPEDIDO> vtapedidoregs = null;
    private  List<datos.ventas.T_VTAPEDIDO> todos ;
    
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    private int usuarioID;
    private datos.seguridad.Usuario usuario;
    private Integer cia;

    public static String ciaName = Login.ciaName;

    public Pedido() {
    }
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            usuarioID= Integer.parseInt(session.getAttribute("usuarioId").toString());
            
            //usuarioID= Integer.parseInt(request.getParameter("usuarioID"));
            usuario = usuarioFacadeLocal.findByUsuario(usuarioID);
            if (cod == null) {
                vtapedido = new T_VTAPEDIDO();
                modo = "Nuevo";
            } else {
                vtapedido = vtapedidoFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el grupo" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simplee
            Integer idmarca = Integer.parseInt((request.getParameter("txt_pedido_marca")));
            String ref2;
            //grupo.setDescripcion(descripcion);
            //T_MAEPRO codpro = new T_MAEPRO(request.getParameter("cmb_producto"));
            String control=request.getParameter("txt_pedido_cantidad");
            vtapedido.setFecped(sdf.parse(request.getParameter("txt_pedido_fecha")));
            vtapedido.setFecent(sdf.parse(request.getParameter("txt_entrega_fecha")));
            //vtapedido.setIdproducto (codpro);  
            vtapedido.setCantidad(Float.parseFloat(control));
            vtapedido.setIdmarca(new Floor(idmarca));
            vtapedido.setRef1(usuario.getUsuario());
            //vtapedido.setRef3("REGISTRADO"); // en create
            //vtapedido.setRef2(marca); // se graba mas de una marca
            
            if (vtapedido.getIdvtaPedido()== null || vtapedido.getIdvtaPedido().equals("")) {
                vtapedidoFacadeLocal.create(vtapedido);
                siguientePagina = "listaPedido.jsp?resultadoEditar=1";
            } else {
                vtapedidoFacadeLocal.edit(vtapedido);
                siguientePagina = "listaPedido.jsp?resultadoEditar=2";
            }
            response.sendRedirect("calendario.jsp?pedido="+vtapedido.getIdvtaPedido()+"&control="+control+"&marca="+idmarca);
        } catch (Exception ex) {  
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {

            datos.ventas.T_VTAPEDIDO pedidoBorrar = vtapedidoFacadeLocal.find(Integer.parseInt(request.getParameter("cod")));
            if (pedidoBorrar != null && pedidoBorrar.getIdvtaPedido()!= null && !pedidoBorrar.getIdvtaPedido().equals("")) {
                vtapedidoFacadeLocal.remove(pedidoBorrar);
                request.setAttribute("mensaje", "El registro fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }
    public String seleccionaPedidos(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        SimpleDateFormat sdf = new SimpleDateFormat();
        sdf.applyPattern("dd/MM/yyyy");
        StringBuffer resultado = new StringBuffer();       
        resultado.append("<center><table id='my-table-sorter' class='tablesorter' border=1  style='width: 60%'  >"   );
        resultado.append("<thead>");
            resultado.append("<tr  class='tabla_simple_cabecera' >");
                resultado.append("<th align='center'>NºPedido</th>");
                resultado.append("<th align='center'>Fecha</th>" );              
                resultado.append("<th align='center'>Producto</th>");
                resultado.append("<th align='center'>Cantidad</th>");
                resultado.append("<td> <input type=checkbox onclick='marcar(this);'/></td>");
            resultado.append("</tr>");
        resultado.append("</thead>");
        resultado.append("<tbody>");
        vtapedidoregs = vtapedidoFacadeLocal.findAllreg();
        for (T_VTAPEDIDO vtapedido : vtapedidoregs) {
            resultado.append("<tr>");
            resultado.append("<td>"+ vtapedido.getIdvtaPedido()+"</td>");
            resultado.append("<td>"+ sdf.format(vtapedido.getFecped())+"</td>");
            resultado.append("<td>"+ vtapedido.getIdproducto().getNomPro()+"</td>");
            resultado.append("<td>"+ vtapedido.getCantidad()+"</td>");
            resultado.append("<td><input type='checkbox' id='chk_item_" + vtapedido.getIdvtaPedido()+ "' name='chk_item_" + vtapedido.getIdvtaPedido()+"' value='1'> </td>");                        
            resultado.append("</tr>");
        }
        resultado.append("</tbody>");
        resultado.append("</table>");
        return resultado.toString();
    }
    

    //Getters and Setters
    public String getModo() {
        return modo;
    }

    public datos.ventas.T_VTAPEDIDO getT_VTAPEDIDO() {
        return vtapedido;
    }
    
    public List getT_VTAPEDIDOs() {
        List<datos.ventas.T_VTAPEDIDO> grupos = vtapedidoFacadeLocal.findTodos();
        return grupos;
    }

    public List getT_VTAPEDIDOREGs() { // pedidos registrados para genera OT
        List<datos.ventas.T_VTAPEDIDO> grupos = vtapedidoFacadeLocal.findAllreg();
        return grupos;
    }
    public T_VTAPEDIDO getVtapedido() {
        return vtapedido;
    }

    public void setVtapedido(T_VTAPEDIDO vtapedido) {
        this.vtapedido = vtapedido;
    }

    public List<datos.ventas.T_VTAPEDIDO> getTodos() {
        
        List<datos.ventas.T_VTAPEDIDO> todos = vtapedidoFacadeLocal.findTodos();
        return todos;
    }

    public void setTodos(List<datos.ventas.T_VTAPEDIDO> todos) {
        this.todos = todos;
    }
    
    
}
