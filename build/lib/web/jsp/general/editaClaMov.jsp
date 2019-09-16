<%-- 
    Document   : editaClaMov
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
<%@page import="fw1war.general.ClaMov" %>

<jsp:useBean id="claMov"  scope="request" class= "fw1war.general.ClaMov" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />



<% claMov.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% claMov.procesaEditar(request, response, session);%>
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
        
        <center><h2>Clase de Movimiento<c:out value="${claMov.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_clamov" name="form_clamov" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo</td>
                        <td>
                            <input  required type="text" id="txt_clamov_codigo" name="txt_clamov_codigo" size="70" maxlength="255"  value="<c:out value="${claMov.t_clamov.claMov}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Descripción</td>
                        <td>
                            <input type="text" id="txt_clamov_nombre" name="txt_clamov_nombre" size="70" maxlength="255"  value="<c:out value="${claMov.t_clamov.nomClaMov}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Tipo</td>
                        <td>
                            <input type="radio" id="txt_clamov_tipo" name="txt_clamov_tipo"  value="I" ${claMov.t_clamov.tipClaMov == 'I' ? 'checked' : 'required'}  >Ingreso 
                            <input type="radio" id="txt_clamov_tipo" name="txt_clamov_tipo"  value="S" ${claMov.t_clamov.tipClaMov == 'S' ? 'checked' : 'required'}  >Salida 
                            <input type="radio" id="txt_clamov_tipo" name="txt_clamov_tipo"  value="T" ${claMov.t_clamov.tipClaMov == 'T' ? 'checked' : 'required'}  >Referencia 
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Correlativo</td>
                        <td>
                            <input type="text" id="txt_clamov_correlativo" name="txt_clamov_correlativo" size="10" maxlength="10"  value="<c:out value="${claMov.t_clamov.corClaMov}"/>" >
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
            location.replace("listaClaMov.jsp");
 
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
