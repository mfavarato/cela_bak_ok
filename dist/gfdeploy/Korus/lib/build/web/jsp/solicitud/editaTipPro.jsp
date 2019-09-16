<%-- 
    Document   : editaTipPro
    Created on : 21/10/2013, 08:42:29 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.TipPro" %>

<jsp:useBean id="tipPro"   scope="request" class= "fw1war.existencias.TipPro" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="tabdet"   scope="request" class= "fw1war.general.TabDet" />



<% tipPro.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% tipPro.procesaEditar(request, response, session);%>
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
        
        <center><h2>TIPO DE PRODUCTO <c:out value="${tipPro.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_tippro" name="form_tippro" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo</td>
                        <td>
                            <input disabled  type="text" onchange="return false" onkeyup="this.value=this.value.toUpperCase()" id="txt_tippro_cod" name="txt_tippro_cod" size="4" maxlength="4"  value="<c:out value="${tipPro.t_tippro.tipPro}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Descripción</td>
                        <td>
                            <input required style="border: 2px solid red" type="text"  onkeyup="this.value=this.value.toUpperCase()" id="txt_tippro_nom" name="txt_tippro_nom" size="40" maxlength="40"  value="<c:out value="${tipPro.t_tippro.nomTipPro}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Serie</td>
                        <td>
                            <input  type="text"  onkeyup="this.value=this.value.toUpperCase()" ${tipPro.modo=='Editar'? 'disabled="disabled"' : ''} id="txt_tippro_corto" name="txt_tippro_corto" size="7" maxlength="40"  value="<c:out value="${tipPro.t_tippro.abrTipPro}"/>" >
                            <input  type="text"  hidden   id="txt_tippro_corto" name="txt_tippro_corto"  value="<c:out value="${tipPro.t_tippro.abrTipPro}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Cuenta contable</td>
                        <td>
                            <input required type="text" id="txt_tippro_cuenta" name="txt_tippro_cuenta" size="7" maxlength="40"  value="<c:out value="${tipPro.t_tippro.ctactb}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo Sunat</td>
                        <td>
                            <input required style="border: 2px solid red" type="text" id="txt_tippro_sunat" name="txt_tippro_sunat" size="7" maxlength="40"  value="<c:out value="${tipPro.t_tippro.tipexiSUNAT}"/>" >
                        </td>
                    </tr>
                    <%-- 
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clase de Producto</td>
                        <td><select required  id="txt_tippro_abr" name="txt_tippro_abr" >
                                <option ${tipPro.t_tippro.abrTipPro == 'MD' ? "selected" : ""}  value="MD">Material Directo
                                <option ${tipPro.t_tippro.abrTipPro == 'PI' ? "selected" : ""}  value="PI">Producto Intermedio
                                <option ${tipPro.t_tippro.abrTipPro == 'PO' ? "selected" : ""}  value="PO">Producto Objetivo
                        </select></td>
                    </tr>
                    --%>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clase de producto:</td>
                        <td>
                            <select id="txt_tippro_clase" name="txt_tippro_clase">
                                <c:forEach var="row" items="${tabdet.clapros}">
                                    <option value="${row.t_TABDETPK.codespe}" ${row.t_TABDETPK.codespe == tipPro.t_tippro.clasepro ? 'selected="selected"' : ''} >${row.valor}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Estado:</td>
                        <td>
                            <select id="txt_tippro_estado" name="txt_tippro_estado">
                                <c:forEach var="row" items="${tabdet.estados}">
                                    <option value="${row.t_TABDETPK.codespe}" ${row.t_TABDETPK.codespe == tipPro.t_tippro.estado ? 'selected="selected"' : ''} >${row.valor}</option>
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
            location.replace("listaTipPro.jsp");
 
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
