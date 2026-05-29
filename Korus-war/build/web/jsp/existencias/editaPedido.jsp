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
<%@page import="fw1war.existencias.Pedido" %>

<jsp:useBean id="producto" scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="pedido"   scope="request" class="fw1war.existencias.Pedido" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="tabdet"     scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />

<html>
<% pedido.cargaCab(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% pedido.procesaCab(request, response, session);%>
</c:if>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <style type="text/css">
            .zooml {
                padding: 0px;
                /*transition: transform .5s;  Animation */
                transition-timing-function: cubic-bezier(0.2, 0.4, 0.7, 0.8);
                width: 20px;
                height: 20px;
                margin: 0 auto;
            }

            .zooml:hover {
                transform: scale(8); /* (150% zoom - Note: if the zoom is too large, it will go outside of the viewport) */
            }
        </style>        
    </head>   
    <body onload="" >
        <center><h2> Pedido <c:out value="${pedido.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_notaSalida" name="form_notaSalida" method="post" >
            <center>                
                <table border="1" width="600px" class="tabla_detalle">
                    <tr>  
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Numero</td>
                        <c:set var="num" value="${1000000+pedido.numped}"/>
                        <td><fmt:formatNumber type="number"  pattern="######"  maxIntegerDigits="6" value="${num}" /></td> 
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Fecha</td>
                        <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${pedido.t_pedcab.fecemi}" pattern="yyyy-MM-dd"/></td>
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Observaciones</td>
                        <td><input type="text" id="txt_observaciones" name="txt_observaciones" size="70" maxlength="255"  value="<c:out value="${pedido.t_pedcab.obsped}"/>" >
                    </tr>
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Movilidad</td>
                        <td><input  required type="text" id="txt_movilidad" name="txt_movilidad" size="70" maxlength="255"  value="<c:out value="${pedido.t_pedcab.movilidad}"/>" >
                    </tr>
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Total</td>
                        <td><fmt:formatNumber type="number"  pattern="#,##0.00"  maxIntegerDigits="6" value="${pedido.total_ped+pedido.t_pedcab.movilidad}" /></td> 
                    </tr>
                        <td class='tabla_detalle_columna_izquierda' >Estado 
                        <td colspan="2">
                        <select  id="cmb_estado" name="cmb_estado">
                                <c:forEach var="row" items="${tabdet.getFilas('ESTADO_PED')}">
                                    <option ${pedido.t_pedcab.estado == row.codespe ? "selected" : ""}  value="<c:out value="${row.codespe}"/>">
                                         <c:out value="${row.valor}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                </table>
        </form>
        <br><br>  
        <table border="1" width="600px" class="tabla_detalle">
            <tr>
                <td colspan=5 align="center">Facturas
                <tr  class='tabla_simple_cabecera' >
                    <td align="center">Factura</td>
                    <td align="center">Razon Social</td>
                    <td align="center">Imagen </td>
                    <td align="center"></td>
                    <td align="center"></td>
                </tr>                
                <c:forEach var="row" items="${pedido.t_pedfacs}">
                <tr>
                    <td><c:out value="${row.numfac}"/></td>                 
                    <td><c:out value="${row.razsoc}"/></td> 
                    <td><img id='img' class='zooml' src="data:image/jpeg;base64,${row.base64}"  ></td>
                    <td align="center"><a href='editaPedidoFactura.jsp?idfac=<c:out value="${row.id}"/>&numped=<c:out value="${pedido.numped}"/> '>Editar</a></td>           
                    <td align="center"><a href='borraFactura.jsp?idfac=<c:out value="${row.id}"/> ' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >Borrar</a></td>           
                </tr>
                </c:forEach>
                    <tr>
                        <td colspan=5 align="center"> 
                            <input type="button" id="btn_nuevo_fac"  name="btn_nuevo_fac" value="NUEVO" onclick='nuevo_fac()' style="color: blue;">
                        </td>
                    </tr>
                </table>
            <br><br>  
            <table border="1" width="600px" class="tabla_detalle">
            <tr>
                <td colspan=7 align="center">Materiales
                <tr  class='tabla_simple_cabecera' >
                    <td align="center">Descripción</td>
                    <td align="center">Unid.</td>
                    <td align="center">Sugerida</td>
                    <td align="center">Pedida</td>
                    <td align="center">Precio</td>
                    <td align="center"></td>
                </tr>                
                <c:forEach var="row" items="${pedido.t_peddets}">
                <tr>
                    <td><c:out value=" ${row.codmat==0?row.otros:producto.getNombre(row.codmat)}"/></td> 
                    <td><c:out value=" ${row.codmat==0?'UNI':producto.getUnidad(row.codmat)}"/></td> 
                    <td><c:out value="${row.canped}"/></td>
                    <td><input type="text" id="det_canate"  name="det_canate" value="${row.canate}" style='width:4em' onChange="editaCantidad(this,<c:out value="${row.id}"/>)" >
                    <td><input type="text" id="det_precio"  name="det_precio" value="${row.precio}" style='width:4em' onChange="editaPrecio(this,<c:out value="${row.id}"/>)" >
                    <td align="center"><a href='borraMaterial.jsp?idmat=<c:out value="${row.id}"/> ' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >Borrar</a></td>           
                </tr>
                   </c:forEach>
                    <tr>
                        <td colspan=7 align="center"> 
                            <input type="button" id="btn_nuevo_mat"  name="btn_nuevo_mat" value="NUEVO" onclick='nuevo_mat()' style="color: blue;">
                        </td>
                    </tr>
                </table>
        </table>
        <br><br>
        <input type="submit"  id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        &nbsp;&nbsp;<input type="button" id="btn_imprimir"  name="btn_imprimir" value="RESUMEN"  onclick="$('#loading').show();imprimir()"  style="color: greenyellow;">
        &nbsp;&nbsp;<input type="button" id="btn_imprimir"  name="btn_detalle" value="DETALLE"  onclick="$('#loading').show();detalle()"  style="color: greenyellow;">
        &nbsp;&nbsp;<input type="checkbox" id="sw" name="sw"  > &nbsp;&nbsp;EXCEL
        <br><br>
        
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
        function nuevo_mat(){
            location.replace('editaPedidoDetalle.jsp?numped=<c:out value="${pedido.numped}"/>');
        }
        function nuevo_fac(){
            location.replace('editaPedidoFactura.jsp?numped=<c:out value="${pedido.numped}"/>');
        }
        function cancelar(){
            location.replace('listaPedido.jsp');
        }
        function imprimir(){
            var sw = document.getElementById("sw").checked;
            location.replace('<c:out value="${pageContext.request.contextPath}" />/JasperPdfRequerimiento?sw='+sw+'&numped=<c:out value="${pedido.numped}"/>');
        }
        function detalle(){
            var sw = document.getElementById("sw").checked;
            location.replace('<c:out value="${pageContext.request.contextPath}" />/JasperPdfRequerimientoDetalle?sw='+sw+'&numped=<c:out value="${pedido.numped}"/>');
        }
        function editaCantidad(elemento,id){
            var pars = 'canate='+elemento.value+'&id='+id;   
            //alert(pars);
            $.ajax({
                url: 'editaCantidad.jsp?id='+id.toString()+'&canate='+elemento.value ,
                type: 'GET',                
                parameters: pars,
                processData: false,
                contentType: false,
                success: function() {},
                error: function (xmlHttpRequest, errorText, thrownError) {
                    alert(xmlHttpRequest + "|" + errorText + "|" + thrownError);
                    alert(xmlHttpRequest.responseText);
                    alert(xmlHttpRequest.statusText);
                }                
            });
        }
        function editaPrecio(elemento,id){
            var pars = 'precio='+elemento.value+'&id='+id;   
            //alert(pars);
            $.ajax({
                url: 'editaPrecio.jsp?id='+id.toString()+'&precio='+elemento.value ,
                type: 'GET',                
                parameters: pars,
                processData: false,
                contentType: false,
                success: function() {},
                error: function (xmlHttpRequest, errorText, thrownError) {
                    alert(xmlHttpRequest + "|" + errorText + "|" + thrownError);
                    alert(xmlHttpRequest.responseText);
                    alert(xmlHttpRequest.statusText);
                }                
            });
        }
        
        
        
    </script>    
</html>
