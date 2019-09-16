<%-- 
    Document   : editaGrupo
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Estado:</td>
                        <td>
                            <select id="txt_pedido_estado" name="txt_pedido_estado">
                                <c:forEach var="row" items="${tabdet.getEstados('PED_VTA')}">
                                    <option value="${row.valor}" ${row.valor == pedido.t_VTAPEDIDO.estado ? 'selected="selected"' : ''} >${row.valor}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 


<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.ventas.Pedido" %>

<jsp:useBean id="producto" scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="pedido"   scope="request" class="fw1war.ventas.Pedido" />
<jsp:useBean id="mensaje"  scope="request" class="java.lang.String" />
<jsp:useBean id="tabdet"   scope="request" class="fw1war.general.TabDet" />

<% pedido.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% pedido.procesaEditar(request, response, session);%>
</c:if>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src='../../js/prototype.js'> </script>        
        <script type="text/javascript" src="../../js/jquery-1.7.1.js"></script>
    </head>    
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" onload="enCarga()" >
    <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>

        <center><h2> PEDIDO <c:out value="${pedido.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_pedido" name="form_pedido" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Fecha de Pedido</td>
                        <td>
                            <input required type="date" id="txt_pedido_fecha" name="txt_pedido_fecha" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${pedido.t_VTAPEDIDO.fecped}" pattern="yyyy-MM-dd" />" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Fecha de Entrega</td>
                        <td>
                            <input required type="date" id="txt_entrega_fecha" name="txt_entrega_fecha" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${pedido.t_VTAPEDIDO.fecent}" pattern="yyyy-MM-dd" />" >
                        </td>
                    </tr>
                    <tr>                         
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Producto</td>
                        <td><select required  name="cmb_producto" id="cmb_producto" >
                                <option> </option>
                                <c:forEach var="row" items="${producto.t_maepros}">
                                    <option ${pedido.t_VTAPEDIDO.idproducto.codPro == row.codPro ? "selected" : ""} value='${row.codPro}' data-value='{ "uni":"<c:out value="${row.unidmed}"/>"}' >
                                         <c:out value="${row.codPro}"/>-<c:out value="${row.nomPro}"/>
                                    </option>
                                </c:forEach>                                
                        </select></td>
                    </tr>
                    <tr>                        
                    <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Unidad</td>
                    <td>
                        <input type="text" id="txt_unidad" name="txt_unidad" size="5"   value="<c:out value='${pedido.t_VTAPEDIDO.idproducto.unidmed}'/>" readonly  >
                   </td>                    
                    </tr>                    
                    
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Cantidad</td>
                        <td>
                            <input type="text" id="txt_pedido_cantidad" name="txt_pedido_cantidad" size="50" maxlength="255"  value="<c:out value="${pedido.t_VTAPEDIDO.cantidad}"/>" >
                        </td>
                    </tr>
                    <tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Estado:</td>
                        <td>
                            <select id="txt_pedido_estado" name="txt_pedido_estado">
                                <c:forEach var="row" items="${tabdet.getEstados('PED_VTA')}">
                                    <option value="${row.valor}" ${row.valor == pedido.t_VTAPEDIDO.estado ? 'selected="selected"' : ''} >${row.valor}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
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
        $("#cmb_producto").change(function(){            
            document.getElementById('txt_unidad').value = $(this).find(":selected").data("value").uni  ;
        });        
        
        
        
        
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){
            location.replace("listaPedido.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>
