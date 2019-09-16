<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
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
<html>  
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>    
    <body>
        <form  method="post" onsubmit="return enviar();" >
            <center><br>
              <h2> Ticket N° ${ticket.ticket.ticketId}-${ticket.ticket.ptoVtaptoVtaId.corta}</h2>
              <h2>Responsable :${ticket.getNombreUser(ticket.ticket.responsable)}</h2>
                <h2>${ticket.ticket.descripcion}</h2>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 80%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th>Dia
                    <th>Estado
                    <th>Motivo
                    <th>User
            <c:forEach var="row" items="${ticket.ticket.ticketEstadoCollection}">
                <tr>
                    <td ></td> 
                    <td><fmt:formatDate type = "date"  pattern="dd/MM"  value="${row.fecha}" /></td>
                    <td ><c:out value="${ticket.getEstado(row.estadoId)}"/></td> 
                    <td ><c:out value="${row.motivo}"/></td> 
                    <td ><c:out value="${row.userId}"/></td> 
                </tr>           
            </c:forEach>
        </table>

            <br><input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color:red" /> 
        </form>
    </body>
    <script type="text/javascript">
        function cancelar(){
            window.history.go(-1);
        }
        function enviar(){
           <% ticket.cambiaFecha(request, response, session);%> ;
           window.parent.opener.location.reload();           
            return true;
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
