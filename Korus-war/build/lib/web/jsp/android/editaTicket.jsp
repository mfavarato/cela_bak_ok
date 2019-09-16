<%-- 
    Document   : edita Nota de almacen
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>
<%@ page contentType="text/html; charset=UTF-8"%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<jsp:useBean id="producto" scope="request" class= "fw1war.existencias.Producto" />
<jsp:useBean id="ticket"   scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<%@include file="/WEB-INF/jspf/sesion_android.jspf" %>

<% ticket.cargaAndroid1(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% ticket.procesaEditarAndroid_0(request, response, session);%>
</c:if>


<html>
<head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js_1.jspf" %>
        <%@ include file="/WEB-INF/jspf/css_1.jspf" %>        
        <link type="text/css" rel="stylesheet" href="<c:out value="${pageContext.request.contextPath}" />/css/imagenes.css"/>                
</head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <body>
    <c:set var="ptoVtaId" value="<%=session.getAttribute("ptoVtaId")%>" />
    <center  style="color:#006 ;font-size:64px;">${ticket.getCorta(ptoVtaId)}
        <form id="myForm" name="myForm" method="post" onsubmit="return enviarFormulario();" >
        <div id="registro" >
        <center><font color=red><font style="font-size:32px" ><c:out value="${mensaje}"/>
                <table  CELLSPACING=40 cellpadding=40 border="1" width="100%">
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Tipo de Incidencia 
                        <br><select required id="cmb_categoria" name="cmb_categoria" style="background-size:52px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer"  onchange ="incidencia(this);" >                                                                                
                            <option></option>
                            <c:forEach var="row" items="${ticket.categorias}">
                                <option ${ticket.ticket.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select>
                        <generalFiles:TagFileAjaxIncidencia categoria="cmb_categoria" incidencia="cmb_incidencia" />
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Incidencia
                        <br><select required id="cmb_incidencia" name="cmb_incidencia" style="background-size:52px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer">
                            <option selected value="<c:out value="${ticket.ticket.incidenteId}"/>">
                                <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                            </option>
                        </select>
                    <tr> 
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Comentario
                        <br><input type="text" id="txt_descripcion" name="txt_descripcion" style="font-size:52px; width:80%;" value="${ticket.ticket.descripcion}">
                    <tr>                        
                        <td colspan="2" align="middle"><br><br>
                        <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="SIGUIENTE" style="font-size:64px; color:blue" >
                </table>
        </div>
    </form>
    <div id="loading" style="display:none"><center>
        <img src="../../images/enProceso.gif" height="180" width="180"  >
    </div>
</body>
<script>
var submitFormCount = 0;    
$('select').css('font-size', '52px');    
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
    