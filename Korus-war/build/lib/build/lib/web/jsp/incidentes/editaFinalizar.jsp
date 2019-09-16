<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
                            <input readonly type="file" id="fil_imagen_ini" name="fil_imagen_ini" >
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="ticket.action.TicketAction" %>

<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% ticket.cargaEditar(request, response, session);%>
<% ticket.procesaFinalizar(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
     </head>
   
    <body>
        <center><h2> Finalizar Atención de Incidente  Ticket N°${ticket.ticket.ticketId}<h2/> 
                <font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table  CELLSPACING=10 cellpadding=12 border="2" width="64%">
                        <td class='td_columna_derecha' >Punto de Venta:<br>
                        <c:out value="${ticket.ticket.ptoVtaptoVtaId.centrocentroId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.roomroomId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.floorfloorId.descripcion}"/>
                        <td colspan='2' class='td_columna_derecha' >Reportado por:
                        <br><c:out value="${ticket.ticket.solicitado}"/> &nbsp;&nbsp;  <fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecreg}" />
                    <tr>                        
                        <td  class='td_columna_derecha' >Categoria:&nbsp;&nbsp;
                        <c:out value="${ticket.ticket.tipServtipServId.claseId.categoriaID.descripcion}"/>
                        <td  class='td_columna_derecha' >Clase:&nbsp;&nbsp;
                        <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                        <td class='td_columna_derecha' >Tipo:&nbsp;&nbsp;
                        <c:out value="${ticket.ticket.tipServtipServId.descripcion}" />
                    <tr> 
                        <td class='td_columna_derecha' >Descripción:
                        <c:out value="${ticket.ticket.descripcion}" escapeXml="false"/> 
                        
                        <td colspan="2"  class='td_columna_derecha' >Imagen Inicial:&nbsp;&nbsp;                             
                            <%-- 
                            <img   class="zoom"  src="${pageContext.request.contextPath}/TicketServlet?id=<c:out value="${ticket.ticket.ticketId}"/>" />  
                            <input type="file" id="img_antes" name="img_antes" >
                            --%>
                            <img  class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %> " /> 
                            <input type="file" id="img_antes" name="img_antes" >
                            
                    <tr> 
                        <td class='td_columna_derecha' >Trabajo realizado
                            
                            <textarea ${ticket.pod != 1 ? "readonly" : ""} rows="3" cols="60" id="txt_realizado" name="txt_realizado"/>${ticket.ticket.realizado}
                            </textarea> 
                        <td colspan="2"  class='td_columna_derecha' >Subir Imagen Final
                            <%-- 
                            <input type="hidden" name="ubica_foto1" value="TicketServlet1">
                            <img  class="zoom"  src="${pageContext.request.contextPath}/TicketServlet1?id=<c:out value="${ticket.ticket.ticketId}"/>" /> <br> 
                            <input type="file" id="img_despues" name="img_despues" >
                            --%>                            
                            <img  class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto4") %> " /> 
                            <input type="file" id="img_despues" name="img_despues" >
                            
                            
                    <tr> 
                        <td  class='td_columna_derecha'>Programado <br>
                            <input readonly type="date" id="dat_fecha_prog" name="dat_fecha_prog" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" >
                        <td  class='td_columna_derecha'>Finalizado <br>
                            <input  ${ticket.pod != 1 ? "readonly" : ""} required type="date" id="dat_fecha_fin" name="dat_fecha_fin" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${ticket.ticket.fecFin}" pattern="yyyy-MM-dd" />" >
                    <tr>  
                    <td colspan="3"   align="middle">
                        <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="FINALIZAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="font-size:18px; color:blue" >
               </table>
            </center>
        </form>
    </body>
    <script type="text/javascript">
        function cancelar(){
            location.replace('listaFinalizar.jsp?pod=1' );
        }
        
        function enviarFormulario(){ 
            var fecha1= document.getElementById("dat_fecha_prog").value;
            var fecha2= document.getElementById("dat_fecha_fin").value;
            var date1 = new Date(fecha1);
            var date2 = new Date(fecha2);
            if(date2 < date1) {
               alert('Fecha Final debe ser mayor o igual que fecha programada');
                return false;
            }            
            
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
        }
    </script>    
</html>
