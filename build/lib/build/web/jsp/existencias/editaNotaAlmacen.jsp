<%-- 
    Document   : editaNotaAlmacen.jsp
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
<c:set target="${ptovta}" property="cia" value="16"/>
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.NotaAlmacen" %>

<jsp:useBean id="producto" scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="nota"    scope="request" class="fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="almacen"  scope="request" class="fw1war.existencias.Almacen" />
<jsp:useBean id="ptovta"  scope="request" class="fw1war.general.PtoVta" />
<jsp:useBean id="tipo"  scope="request" class= "fw1war.general.TipMov" />
<jsp:useBean id="clase"  scope="request" class= "fw1war.general.ClaMov" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<html>

<% nota.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% nota.procesaEditar(request, response, session);%>
</c:if>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js_old.jspf" %>
        <%@ include file="/WEB-INF/jspf/css_old.jspf" %>                
    </head>   
    <body onload="" >
        <center><h2> MOVIMIENTO DE ALMACEN <c:out value="${nota.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_notaSalida" name="form_notaSalida" method="post" onsubmit="return enviarFormulario();" >
            <center>                
                <table border="1" width="800px" class="tabla_detalle">
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Punto de Venta </td>
                        <td><c:out value="${nota.notaCab.ptovtaId.corta}"/>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clase de Movimiento</td>
                        <td><c:out value="${nota.notaCab.TClamov.nomClaMov}"/>
                    </tr>
                    <tr>  
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Numero</td>
                        <c:set var="num" value="${1000000+nota.notaCab.t_NOTCABPK.numMov}"/>
                        <td><c:out value="${nota.notaCab.codFlu}"/> <fmt:formatNumber type="number"  pattern="######"  maxIntegerDigits="6" value="${num}" /></td> 
                    
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Tipo de Movimiento </td>
                        <td><c:out value="${nota.getNombreTipo(nota.notaCab.tipMov.tipMov)}"/>
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Fecha</td>
                        <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${nota.notaCab.fecDoc}" pattern="yyyy-MM-dd"/></td>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Pedido</td>
                        <td>${nota.notaCab.numPed}
                    </tr>
                </table>
                        <input type="submit" ${nota.modo != 'Nuevo' ? "disabled" : ""} id="btn_aceptar"  name="btn_aceptar" value="Detalle de la Guia" style="color: blue;" >
                <table border="1" width="800px" class="tabla_detalle">
                <tr  class='tabla_simple_cabecera' >
                <td align="center">Codigo</td>
                <td align="center">Descripción</td>
                <td align="center">Can.Pedida </td>
                <td align="center">Can.Atendida </td>
                <td align="center">Unidad</td>
                <td align="center">Costo</td>
                
                <td align="center"></td>
                <td align="center"></td>
                </tr>                
                <c:forEach var="row" items="${nota.notaDets}">
                       <tr>
                       <td><c:out value="${row.codPro}"/></td>                 
                       <td><c:out value="${producto.getNombre(row.codPro)}"/></td> 
                       <td><c:out value="${row.canEnt}"/></td>
                       <td><c:out value="${row.canEntCons}"/></td>
                       <td><c:out value="${producto.getUnidad(row.codPro)}"/></td> 
                       <td><c:out value="${row.cosUni}"/></td>
                       <td align="center"><a href='editaNotaDetalle.jsp?num=<c:out value="${row.t_NOTDETPK.numMov}"/>&alm=<c:out value="${row.t_NOTDETPK.codAlm }"/>&cla=<c:out value="${row.t_NOTDETPK.claMov}"/>&sec=<c:out value="${row.t_NOTDETPK.numSec}"/>&cia=16 ' >Editar</a></td>           
                       <td align="center"><a href='listaNotaDetalle.jsp?num=<c:out value="${row.t_NOTDETPK.numMov}"/>&alm=<c:out value="${row.t_NOTDETPK.codAlm }"/>&cla=<c:out value="${row.t_NOTDETPK.claMov}"/>&sec=<c:out value="${row.t_NOTDETPK.numSec}"/> ' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >Borrar</a></td>           
                       </tr>
                   </c:forEach>
                </table>
                    <tr>
                        <td colspan=2 align="center"> 
                            <c:if test="${nota.modo!='Nuevo'}">
                                <input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO" onclick='nuevo()' style="color: blue;">
                            </c:if>
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>
            </center>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        var submitFormCount = 0;
        function nuevo(){
            location.replace('editaNotaDetalle.jsp?alm=<c:out value="${pageContext.request.getParameter('alm')}"/>&cla=<c:out value="${pageContext.request.getParameter('cla')}"/>&num=<c:out value="${pageContext.request.getParameter('num')}"/>');
        }
        function enCarga(){
        }
        function cancelar(){
        location.replace('listaNotaAlmacen.jsp');
        }
        
        function valida(modo){            
        alert("modo  "+modo);    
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
