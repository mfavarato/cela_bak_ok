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

<jsp:useBean id="formula"  scope="request" class= "fw1war.cosest.Formula" />
<jsp:useBean id="nota"    scope="request" class="fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="almacen"    scope="request" class="fw1war.existencias.Almacen" />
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
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>   
    <body onload="" >
        <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        <%@ include file="/WEB-INF/jspf/paginaBarraMenu.jspf" %>
        
        <center><h2> MOVIMIENTO DE ALMACEN <c:out value="${nota.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_notaSalida" name="form_notaSalida" method="post" onsubmit="return enviarFormulario();" >
            <center>                
                <table border="1" width="800px" class="tabla_detalle">
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Almacen</td>
                        <td><select required ${nota.modo != 'Nuevo' ? "disabled" : ""} id="cmb_almacen" name="cmb_almacen" >
                                <option> </option>
                                <c:forEach var="row" items="${almacen.t_maealms}">
                                    <option ${nota.notaCab.t_NOTCABPK.codAlm == row.codAlm ? "selected" : ""}  value="<c:out value="${row.codAlm}"/>">
                                         <c:out value="${row.nomAlm}"/>
                                    </option>
                                </c:forEach>                                
                        </select></td>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clase de Movimiento </td>
                        <td><select  required id="cmb_clase" name="cmb_clase" onclick="clase(this);"  ${nota.modo != 'Nuevo' ? "disabled" : ""} >
                                <option> </option>
                                <c:forEach var="row" items="${clase.t_clamovs}">
                                    <option ${nota.notaCab.t_NOTCABPK.claMov == row.claMov ? "selected" : ""}  value="<c:out value="${row.claMov}"/>">
                                         <c:out value="${row.nomClaMov}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        <generalFiles:TagFileAjaxClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                        </td>
                    </tr>
                    <tr>  
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Numero</td>                        
                        <td><c:out value="${nota.notaCab.t_NOTCABPK.numMov}"/></td> 
                    
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Tipo de Movimiento </td>
                        <td>
                            <select id="cmb_tipo" name="cmb_tipo" >
                                <option selected  value="<c:out value="${nota.tipMov.tipMov}"/>">
                                    <c:out value="${nota.getNombreTipo(nota.notaCab.tipMov.tipMov)}"/>
                                </option>
                            </select>
                        </td>
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Fecha</td>
                        <td><input required type="date" id="dat_fecha" name="dat_fecha" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${nota.notaCab.fecDoc}" pattern="yyyy-MM-dd"/>" ></td>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Pedido</td>
                        <td>${nota.notaCab.numPed}
                    </tr>
                </table>
                        <input type="submit" ${nota.modo != 'Nuevo' ? "disabled" : ""} id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                <table border="1" width="800px" class="tabla_detalle">
                <tr  class='tabla_simple_cabecera' >
                <td align="center">Codigo</td>
                <td align="center">Descripción</td>
                <td align="center">Cantidad</td>
                <td align="center">Costo Unitario</td>
                <td align="center"></td>
                <td align="center"></td>
                </tr>                
                <c:forEach var="row" items="${nota.notaDets}">
                       <tr>
                       <td><c:out value="${row.codPro}"/></td>                 
                       <td><c:out value="${formula.getNombre(row.codPro)}"/></td> 
                       <td><c:out value="${row.canEnt}"/></td>
                       <td><c:out value="${row.cosUni}"/></td>
                       <td align="center"><a href='editaNotaDetalle.jsp?num=<c:out value="${row.t_NOTDETPK.numMov}"/>&alm=<c:out value="${row.t_NOTDETPK.codAlm }"/>&cla=<c:out value="${row.t_NOTDETPK.claMov}"/>&sec=<c:out value="${row.t_NOTDETPK.numSec}"/> ' >Editar</a></td>           
                       <td align="center"><a href='listaNotaDetalle.jsp?num=<c:out value="${row.t_NOTDETPK.numMov}"/>&alm=<c:out value="${row.t_NOTDETPK.codAlm }"/>&cla=<c:out value="${row.t_NOTDETPK.claMov}"/>&sec=<c:out value="${row.t_NOTDETPK.numSec}"/> ' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >Borrar</a></td>           
                       </tr>
                   </c:forEach>
                </table>
                    <tr>
                        <td colspan=2 align="center"> 
                            <input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO" onclick='nuevo()' style="color: blue;">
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
