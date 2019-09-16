<%--
    Document   : cambioClave
    Created on : 16-sep-2009, 11:07:30
    Author     : Mario
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.seguridad.CambioClave" %>

<jsp:useBean id="cambioClave"   scope="request" class="fw1war.seguridad.CambioClave" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />


<c:choose>
    <c:when test="${not empty param.btn_aceptar}">
        <% cambioClave.procesa(request, response, session);%>
    </c:when>
</c:choose>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body  onload="enCarga()" >
    <center><h2>CAMBIO DE CONTRASEÑA </h2></center>
    <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
    <form id="form_cambioClave" action="<%=request.getContextPath() + "/comun/mantenimiento/cambioClave.jsp"%>" method="post" >
        <center>
            <table border="1" width="500px" class="tabla_detalle">
                    <tr><td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Usuario:</td><td><input type="text"  id="txt_usuario" name="txt_usuario"></td></tr>
                    <tr><td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Actual Contraseña:</td><td><input type="password" id="txt_clave"  name="txt_clave"></td></tr>
                    <tr><td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Ingrese nueva Contraseña:</td><td><input type="password" id="txt_clave1"  name="txt_clave1"></td></tr>
                    <tr><td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Re-Ingrese nueva Contraseña:</td><td><input type="password" id="txt_clave2"  name="txt_clave2"></td></tr>
            </table>
            <div>
                    <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                    &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
            </div>
        </center>
    </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function enCarga(){
            $('txt_usuario').focus();
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }

    </script>

</html>
