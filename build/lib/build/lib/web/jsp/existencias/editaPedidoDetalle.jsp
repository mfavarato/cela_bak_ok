<%-- 
    Document   : editaNotaAlmacen.jsp
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.NotaAlmacen" %>

<jsp:useBean id="producto"    scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="pedido"    scope="request" class="fw1war.existencias.Pedido" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<html>

<% pedido.cargaDet(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% pedido.procesaDet(request, response, session);%>
</c:if>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>   
    <body onload="" >
        
        <center><h2> DETALLE DE PEDIDO <c:out value="${nota.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_nota_detalle" name="form_nota_detalle" method="post" onsubmit="return enviarFormulario();" >
            <center>                
                <table border="1" width="50%" class="tabla_detalle">
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Material Aux.</td>
                        <td><select required  id="cmb_producto" name="cmb_producto" >
                            <option  value="0" >Otros</option>
                            <c:forEach var="row" items="${producto.getT_maeproTipos('AUX')}">
                                <option ${pedido.t_peddet.codmat == row.codPro ? "selected" : ""} value='${row.codPro}' data-precio='${row.precio}' data-unidmed='${row.unidmed}' >
                                     <c:out value="${row.codPro}"/>-<c:out value="${row.nomPro}"/>
                                </option>
                            </c:forEach>                                
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Otros</td>
                        <td>
                            <input  type="text"  id="otros" name="otros"size="50" maxlength="50" >
                       </td>                    
                    </tr>                    
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Unidad</td>
                        <td>
                            <input readonly type="text" id="txt_unidad" name="txt_unidad" size="5"  value='${row.unidmed}'>
                       </td>                    
                    </tr>                    
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Precio Unitario</td>
                        <td><input required type="text" id="det_precio" name="det_precio" size="15" maxlength="15"  value="<c:out value="${pedido.t_peddet.precio}"/>" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Cantidad a Comprar</td>
                        <td><input required type="text" id="det_canate" name="det_canate" size="10" maxlength="10"  value="<c:out value="${pedido.t_peddet.canate}"/>" ></td>
                    </tr>
                </table>
                    <tr>
                        <td colspan=2 align="center"> 
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>
            </center>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        $("#cmb_producto").change(function () {
            document.getElementById('det_precio').value = $(this).find(":selected").data('precio') ;
            document.getElementById('txt_unidad').value = $(this).find(":selected").data('unidmed') ;
            if ($(this).val() == 0) {
                document.getElementById('det_precio').value = 0 ;
                document.getElementById('txt_unidad').value = 'UNI' ;
                $("#otros").removeAttr("disabled");
            } else {
                document.getElementById('det_precio').value = $(this).find(":selected").data('precio') ;
                document.getElementById('txt_unidad').value = $(this).find(":selected").data('unidmed') ;
                $("#otros").attr("disabled", "disabled");
            }
        }).trigger("change");
        
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){            
            location.replace('editaPedido.jsp?&numped=<c:out value="${pedido.numped}"/>');
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }            
            $('txt_modulo_descripcion').value=trim($('txt_modulo_descripcion').value);
            if($('txt_modulo_descripcion').value==''){
                alert('Ingrese la descripción del modulo.');
                $('txt_modulo_descripcion').focus();
                $('txt_modulo_descripcion').select();
                return false;
            }           
            if($('dat_fecha').value === ""){
                alert('Ingrese fecha de movimiento');
                $('dat_fecha').focus();
                $('dat_fecha').select();
                return false;
            }           
        submitFormCount=submitFormCount+1;
        return true;
        }
    </script>    
</html>
