<%-- 
    Document   : editaTabDet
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
<%@page import="fw1war.general.TabDet" %>


<jsp:useBean id="tabDet"  scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />

<% tabDet.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% tabDet.procesaEditar(request, response, session);%>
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
        
        <center><h2>MULTITABLA <c:out value="${tabDet.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_anuncio" name="form_anuncio" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Tabla</td>
                        <td>
                            <input  type="text" style="text-transform:uppercase;" id="txt_tabdet_tabla" name="txt_tabdet_tabla" size="15" maxlength="255"  value="<c:out value="${tabDet.t_TABDET.t_TABDETPK.codtab}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">CÛdigo:</td>
                        <td>
                            <input   type="text" style="text-transform:uppercase;" id="txt_tabdet_codigo" name="txt_tabdet_codigo" size="15" maxlength="255"  value="<c:out value="${tabDet.t_TABDET.t_TABDETPK.codespe}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Valor:</td>
                        <td>
                            <input type="text" id="txt_tabdet_valor" name="txt_tabdet_valor" size="40" maxlength="255"  value="<c:out value="${tabDet.t_TABDET.valor}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Funcion:</td>
                        <td>
                            <input type="text" id="txt_tabdet_funcion" name="txt_tabdet_funcion" size="40" maxlength="255"  value="<c:out value="${tabDet.t_TABDET.funcion}"/>" >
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
            location.replace("listaTabDet.jsp");
 
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacci√≥n ya fue enviada espere por favor.');
                return false;
            }
           
            submitFormCount=submitFormCount+1;
            return true;
        }
       

    </script>
</html>
