<%-- 
    Document   : editaPeriodo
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
<%@page import="fw1war.general.Periodo" %>


<jsp:useBean id="periodo"  scope="request" class= "fw1war.general.Periodo" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />

<% periodo.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% periodo.procesaEditar(request, response, session);%>
</c:if>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body onload="enCarga()" >
        <center><h2>PRGRAMA DE PRODUCCION <c:out value="${periodo.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_anuncio" name="form_anuncio" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Periodo</td>
                        <td>
                            <input required type="text" id="txt_periodo_codigo" name="txt_periodo_codigo" size="70" maxlength="255"  value="<c:out value="${periodo.t_periodo.periodoId}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Desde</td>
                        <td>
                            <input required type="date" id="dat_periodo_desde" name="dat_periodo_desde" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${periodo.t_periodo.desde}" pattern="yyyy-MM-dd" />" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Hasta</td>
                        <td>
                            <input required type="date" id="dat_periodo_hasta" name="dat_periodo_hasta" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${periodo.t_periodo.hasta}" pattern="yyyy-MM-dd" />" >
                        </td>
                    </tr>
                    <tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Estado</td>
                        <td>
                            <select id="int_periodo_estado" name="int_periodo_estado">
                                    <option value="1" ${1 == periodo.t_periodo.estado ? 'selected="selected"' : ''} >ABIERTO</option>
                                    <option value="2" ${2 == periodo.t_periodo.estado ? 'selected="selected"' : ''} >CERRADO</option>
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
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){
            location.replace("listaPeriodo.jsp");
 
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
