<%-- 
    Document   : editaNotaAlmacen.jsp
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
<%@page import="fw1war.existencias.NotaAlmacen" %>

<jsp:useBean id="producto"    scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="notadet"    scope="request" class="fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<html>

<% notadet.cargaEditarDetalle(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% notadet.procesaEditarDetalle(request, response, session);%>
</c:if>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>   
    <body onload="" >
        
        <center><h2> DETALLE DE LA GUIA <c:out value="${nota.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_nota_detalle" name="form_nota_detalle" method="post" onsubmit="return enviarFormulario();" >
            <center>                
                <table border="1" width="50%" class="tabla_detalle">
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Producto</td>
                        <td><select required  id="cmb_producto" name="cmb_producto" >
                                <option> </option>
<%-- 
                                <c:forEach var="row" items="${producto.getT_maeproTipos('MD')}">
--%>
                                <c:forEach var="row" items="${producto.t_maepros}">
                                    <option ${notadet.notaDet.codPro == row.codPro ? "selected" : ""}  value="<c:out value="${row.codPro}"/>">
                                         <c:out value="${row.nomPro}"/>
                                    </option>
                                </c:forEach>                                
                        </select></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Cantidad Pedida</td>
                        <td><input readonly type="text" id="det_cantidad" name="det_cantidad" size="10" maxlength="10"  value="<c:out value="${notadet.notaDet.canEnt}"/>" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Cantidad Atendida</td>
                        <td><input required type="text" id="det_cantidad_cons" name="det_cantidad_cons" size="10" maxlength="10"  value="<c:out value="${notadet.notaDet.canEntCons}"/>" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Costo Unitario</td>
                        <td><input required type="text" id="det_costo" name="det_costo" size="15" maxlength="15"  value="<c:out value="${notadet.notaDet.cosUni}"/>" ></td>
                    </tr>
<%-- 
                    <input type="hidden" id="det_costo" name="det_costo" value="1">
--%>
                </table>
                    <tr>
                        <td colspan=2 align="center"> 
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>
            </center>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){            
            location.replace('editaNotaAlmacen.jsp?alm=<c:out value="${pageContext.request.getParameter('alm')}"/>&cla=<c:out value="${pageContext.request.getParameter('cla')}"/>&num=<c:out value="${pageContext.request.getParameter('num')}"/>');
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
            if($('dat_fecha').value === ""){
                alert('Ingrese fecha de movimiento');
                $('dat_fecha').focus();
                $('dat_fecha').select();
                return false;
            }           

        
        
        
        
        submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>
