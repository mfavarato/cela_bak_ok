<%-- 
    Document   : editaTipMov
    Created on : 19/10/2013, 11:34:43 AM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.TipMov" %>


<jsp:useBean id="tipMov"  scope="request" class= "fw1war.general.TipMov" />
<jsp:useBean id="claMov"  scope="request" class= "fw1war.general.ClaMov" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />

<% tipMov.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% tipMov.procesaEditar(request, response, session);%>
</c:if>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body onload="enCarga()" >
        <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        <%@ include file="/WEB-INF/jspf/paginaBarraMenu.jspf" %>
        
        <center><h2>TIPO DE MOVIMIENTO DE ALMACEN <c:out value="${tipMov.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_anuncio" name="form_anuncio" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo</td>
                        <td>
                            <input required type="text" id="txt_tipmov_codigo" name="txt_tipmov_codigo" size="70" maxlength="255"  value="<c:out value="${tipMov.t_tipmov.tipMov}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Descripción:</td>
                        <td>
                            <input required type="text" id="txt_tipmov_nombre" name="txt_tipmov_nombre" size="70" maxlength="255"  value="<c:out value="${tipMov.t_tipmov.nomTipMov}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clase de Movimiento:</td>
                        <td>
                            <select id="txt_tipo_clase" name="txt_tipmov_clase">
                                <c:forEach var="item" items="${claMov.t_clamovs}">
                                    <option required value="${item.claMov}" ${item.claMov == tipMov.t_tipmov.claMov ? 'selected="selected"' : ''} >${item.nomClaMov}</option>
                                </c:forEach>
                            </select>                    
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
            location.replace("listaTipMov.jsp");
 
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacciÃ³n ya fue enviada espere por favor.');
                return false;
            }
           
            submitFormCount=submitFormCount+1;
            return true;
        }
       

    </script>
</html>
