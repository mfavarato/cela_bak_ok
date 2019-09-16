<%-- 
    Document   : editaProducto
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.Producto" %>
<%@page import="fw1war.existencias.TipPro" %>

<jsp:useBean id="tabdet" scope="request" class="fw1war.general.TabDet" />
<jsp:useBean id="producto" scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="tippro" scope="request" class="fw1war.existencias.TipPro" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% producto.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% producto.procesaEditar(request, response, session);%>
</c:if>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" onload="enCarga()" >
        <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        <%@ include file="/WEB-INF/jspf/paginaBarraMenu.jspf" %>
        
        <center><h2>MANTENIMIENTO DE PRODUCTOS <c:out value="${producto.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_producto" name="form_producto" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo</td>
                        <td>
                            <input disabled type="text" id="txt_producto_codigo" name="txt_producto_codigo" size="15" maxlength="15"  value="<c:out value="${producto.t_maepro.codPro}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Tipo de Producto:</td>
                        <td>
                            <select ${producto.modo=='Editar'? 'disabled="disabled"' : ''} id="txt_producto_tipo" name="txt_producto_tipo" >
                                <c:forEach var="row" items="${tippro.t_tippros}">
                                    <option value="${row.tipPro}"
                                            ${row.tipPro == producto.t_maepro.tipPro.tipPro ? 'selected="selected"' : ''}
                                            >${row.nomTipPro}
                                    </option>
                                </c:forEach>
                            </select>
                            <input hidden type="text" id="txt_producto_tipo" name="txt_producto_tipo" value="<c:out value="${producto.t_maepro.tipPro.tipPro}"/>" >
                        </td>
                    </tr>
                    <tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Cod-Equivalente</td>
                        <td>
                            <input  type="text" id="txt_producto_equivalente" name="txt_producto_equivalente" size="15" maxlength="255"  value="<c:out value="${producto.t_maepro.codequivpro}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Nombre</td>
                        <td>
                            <input required style="border: 2px solid red" type="text" id="txt_producto_descripcion" name="txt_producto_descripcion" size="70" maxlength="255"  value="<c:out value="${producto.t_maepro.nomPro}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Nombre Corto</td>
                        <td>
                            <input  required style="border: 2px solid red" type="text" onkeyup="this.value=this.value.toUpperCase()"   id="txt_producto_breve" name="txt_producto_breve" size="15" maxlength="255"  value="<c:out value="${producto.t_maepro.abrnompro}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Unidad de Medida:</td>
                        <td>
                            <select required id="txt_producto_unidad" name="txt_producto_unidad">
                                <c:forEach var="row" items="${tabdet.unimeds}">
                                    <option value="${row.t_TABDETPK.codespe}" ${row.t_TABDETPK.codespe == producto.t_maepro.unidmed ? 'selected="selected"' : ''} >${row.valor}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <%-- 
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">SUNAT</td>
                        <td>
                            <input type="text" id="txt_producto_sunat" name="txt_producto_sunat" size="7" maxlength="255"  value="<c:out value="${producto.t_maepro.tipexiSUNAT}"/>" >
                        </td>
                    </tr>
                    --%>
                    <c:set var="str"  value="${producto.t_maepro.tiptransac}" />
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Tipo de Transacción</td>
                        <td>
                            <input  type="checkbox" name="txt_producto_trans1" value="1" ${'1' == fn:substring(str, 0, 1) ? 'checked' : ''} >Compra&nbsp;&nbsp;
                            <input  type="checkbox" name="txt_producto_trans2" value="2" ${'1' == fn:substring(str, 1, 2) ? 'checked' : ''} >PI para PT<br>
                            <input  type="checkbox" name="txt_producto_trans3" value="3" ${'1' == fn:substring(str, 2, 3) ? 'checked' : ''} >Venta PT
                            <input  type="checkbox" name="txt_producto_trans4" value="4" ${'1' == fn:substring(str, 3, 4) ? 'checked' : ''} >Venta Mercadería<br
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Afecto IGV</td>
                        <td>
                            <select id="txt_producto_afecto" name="txt_producto_afecto">
                                <option value="${producto.t_maepro.afectoIGV}" >SI</option>
                                <option value="${producto.t_maepro.afectoIGV}" >NO</option>
                            </select>
                        </td>
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Estado:</td>
                        <td>
                            <select id="txt_producto_estado" name="txt_producto_estado">
                                <c:forEach var="row" items="${tabdet.estados}">
                                    <option value="${row.t_TABDETPK.codespe}" ${row.t_TABDETPK.codespe == producto.t_maepro.estado ? 'selected="selected"' : ''} >${row.valor}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td colspan=2 align="center"> 
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>

                </table>
            </center>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){
            location.replace("listaProducto.jsp");
        }
        function enviarFormulario(){
            
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            
            var form = document.forms['form_producto']; 
            for(var i = 0; i < form.check_select.length; i++){ 
            if(form.check_select[i].checked){ return true; } 
            alert('Debes seleccionar al menos una opcion'); 
            return false; 
            }             
            $('txt_producto_descripcion').value=trim($('txt_producto_descripcion').value);
            if($('txt_producto_descripcion').value==''){
                alert('Ingrese la descripción del producto.');
                $('txt_producto_descripcion').focus();
                $('txt_producto_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>
