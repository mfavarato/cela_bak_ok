<%-- 
    Document   : editaModulo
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
<%@page import="fw1war.mantenimiento.Modulo" %>

<jsp:useBean id="modulo" scope="request" class="fw1war.mantenimiento.Modulo" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% modulo.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% modulo.procesaEditar(request, response, session);%>
</c:if>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" onload="enCarga()" >
        <center><h2>MANTENIMIENTO DE MODULOS <c:out value="${modulo.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_modulo" name="form_modulo" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Secuencia:</td>
                        <td>
                            <input type="text" id="txt_modulo_secuencia" name="txt_modulo_secuencia" size="3" maxlength="3"  value="<c:out value="${modulo.modulo.secuencia}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo:</td>
                        <td>
                            <input type="text" id="txt_modulo_codigo" name="txt_modulo_codigo" size="20" maxlength="20"  value="<c:out value="${modulo.modulo.codigo}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Descripción:</td>
                        <td>
                            <input type="text" id="txt_modulo_descripcion" name="txt_modulo_descripcion" size="70" maxlength="255"  value="<c:out value="${modulo.modulo.descripcion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Estado :</td>
                        <td>
                            <select  id="cmb_modulo_estado" name="cmb_modulo_estado"  >
                                <option ${modulo.modulo.estado == 1 ? "selected" : ""} value="1" > Activo  </option>
                                <option ${modulo.modulo.estado == 2 ? "selected" : ""} value="2">  Inactivo </option>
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
            location.replace("listaModulo.jsp");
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
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>
