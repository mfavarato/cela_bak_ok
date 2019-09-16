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
<jsp:useBean id="floor"   scope="request" class="fw1war.general.Floor" />

<% pedido.cargaEditar(request, response, session);%>
<% floor.cargaEditar(request, response, session);%>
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
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Brand</td>
                        <td>
                            <select id="txt_pedido_marca" name="txt_pedido_marca">
                            <option></option>
                                <c:forEach var="row" items="${floor.floors}">
                                    <option value="${row.floorId}" ${row.floorId == pedido.t_VTAPEDIDO.idmarca.floorId ? 'selected="selected"' : ''} >${row.descripcion}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Total de control</td>
                        <td>
                            <input  required type="text" id="txt_pedido_cantidad" name="txt_pedido_cantidad" size="40" maxlength="40" value="${pedido.t_VTAPEDIDO.cantidad}" >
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
