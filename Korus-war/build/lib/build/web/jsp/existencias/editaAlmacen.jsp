<%-- 
    Document   : editaModulo
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
    <option value="${row.t_TABDETPK.codespe}" ${row.t_TABDETPK.codespe == almacen.t_maealm.codLoc ? 'selected="selected"' : ''} >${row.valor}</option>
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.Almacen" %>

<jsp:useBean id="almacen" scope="request" class="fw1war.existencias.Almacen" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="tabdet"  scope="request" class="fw1war.general.TabDet" />

<% almacen.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% almacen.procesaEditar(request, response, session);%>
</c:if>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" onload="enCarga()" >
        <center><h2>MANTENIMIENTO DE ALMACENES <c:out value="${almacen.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_almacen" name="form_almacen" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo:</td>
                        <td>
                            <input ${almacen.modo != 'Nuevo' ? "readonly" : ""} type="text" id="txt_almacen_codigo" name="txt_almacen_codigo" size="10" maxlength="10"  value="<c:out value="${almacen.t_maealm.codAlm}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Descripción:</td>
                        <td>
                            <input type="text" id="txt_almacen_descripcion" name="txt_almacen_descripcion" size="70" maxlength="255"  value="<c:out value="${almacen.t_maealm.nomAlm}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Nombre corto:</td>
                        <td>
                            <input type="text" id="txt_almacen_descripcion" name="txt_almacen_corto" size="70" maxlength="255"  value="<c:out value="${almacen.t_maealm.abrAlm}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Direccion:</td>
                        <td>
                            <input type="text" id="txt_almacen_direccion" name="txt_almacen_direccion" size="70" maxlength="255"  value="<c:out value="${almacen.t_maealm.direccion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Contacto:</td>
                        <td>
                            <input type="text" id="txt_almacen_contacto" name="txt_almacen_contacto" size="70" maxlength="255"  value="<c:out value="${almacen.t_maealm.contacto}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Telefono</td>
                        <td>
                            <input type="text" id="txt_almacen_telefono" name="txt_almacen_telefono" size="70" maxlength="255"  value="<c:out value="${almacen.t_maealm.telefono}"/>" >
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
            location.replace("listaAlmacen.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            $('txt_almacen_descripcion').value=trim($('txt_almacen_descripcion').value);
            if($('txt_almacen_descripcion').value==''){
                alert('Ingrese la descripción del almacen.');
                $('txt_almacen_descripcion').focus();
                $('txt_almacen_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>
