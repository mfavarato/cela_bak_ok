<%-- 
    Document   : editaEmpresa
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.Empresa" %>

<jsp:useBean id="modulo" scope="request" class="fw1war.mantenimiento.Modulo" />
<jsp:useBean id="empresa" scope="request" class="fw1war.general.Empresa" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="tabdet"   scope="request" class= "fw1war.general.TabDet" />

<% empresa.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% empresa.procesaEditar(request, response, session);%>
</c:if>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/js/multi-select/css/multi-select.css"/> 
        <link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/themes/smoothness/jquery-ui.css">
        <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/jquery-ui.min.js"></script>
    </head>
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" onload="enCarga()" >
        <center><h2>DATOS DE LA EMPRESA </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_empresa" name="form_empresa" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="600px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Nombre Corto</td>
                        <td>
                            <input  type="text" id="txt_nombre" name="txt_nombre" size="11" maxlength="11"  value="<c:out value="${empresa.empresa.nombre}"/>" >
                        </td>
                    </tr>

                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Razon Social</td>
                        <td>
                            <input  type="text" id="txt_breve" name="txt_breve" size="50" maxlength="150"  value="<c:out value="${empresa.empresa.breve}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Direccion</td>
                        <td>
                            <input  type="text" id="txt_direccion" name="txt_direccion" size="50" maxlength="150"  value="<c:out value="${empresa.empresa.direccion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Tipo de Empresa</td>
                        <td>
                            <select  id="cmb_tipemp" name="cmb_tipemp">
                                <c:forEach var="row" items="${tabdet.getFilas('TIPEMP')}">
                                    <option ${empresa.empresa.tipo == row.codespe ? "selected" : ""}  value="<c:out value="${row.codespe}"/>">
                                         <c:out value="${row.valor}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                        </td>
                    </tr>
<%-- 
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Host</td>
                        <td>
                            <input   type="text" id="txt_host" name="txt_host" s value="<c:out value="${empresa.empresa.host}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Base de Datos</td>
                        <td>
                            <input   type="text" id="txt_bd" name="txt_bd" size="40"  value="<c:out value="${empresa.empresa.basedatos}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Modulos </td>
                        <td>
                            <select id='cmb_modulo' name="cmb_modulo"  size="4" multiple="multiple">
                                <c:forEach var="row" items="${modulo.modulos}"> 
                                    <option value="<c:out value="${row.moduloId}"/>" ${fn:contains(items,row.moduloId) ? 'selected':''}  >
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                            <script type="text/javascript">
                            // run pre selected options
                            $('#cmb_modulo').multiSelect({
                                keepOrder: true,
                                selectableHeader: "<div class='custom-header'><center><font color=red>SELECCIONAR</div>",
                                selectionHeader:  "<div class='custom-header'><center><font color=red>SELECCIONADOS</div>"
                            });
                            </script>
                        </td>
--%>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Límite</td>
                        <td>
                            <input   type="text" id="txt_limite" name="txt_limite" size="6" maxlength="6"  value="<c:out value="${empresa.empresa.limite}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td colspan=2 align="center"> 
                            <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>

                </table>
            </center>
        </form>
    </body>
    <script type="text/javascript">
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){
            location.replace('listaEmpresa.jsp');
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
        }
    </script>    
</html>
