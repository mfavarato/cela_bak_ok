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
    <body>
        <form  method="post" onsubmit="return enviar();" >
            <center>
                <p> Ticket N° ${ticket.ticket.ticketId}-${ticket.ticket.ptoVtaptoVtaId.corta}</p>
                <p><img  class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %> " onmouseover="this.width=380;this.height=380;" onmouseout="this.width=20;this.height=20;" /></p>  
                <p> Responsable :${ticket.getNombreUser(ticket.ticket.responsable)}</p>
                <h2>${ticket.ticket.descripcion}</h2>
            <input  type="date" id="dat_fecha_prog" name="dat_fecha_prog" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" >
            <br><br><input type="radio" name="txt_turno" value="1" style="width: 10%;height: 1em;" ${ticket.ticket.turno == 1 ? "checked" : ""} /> Turno 1
            <input type="radio" name="txt_turno" value="2" style="width:5%;height: 1em;" ${ticket.ticket.turno == 2 ? "checked" : ""} /> Turno 2
            <input type="radio" name="txt_turno" value="3" style="width:5%;height: 1em;" ${ticket.ticket.turno == 3 ? "checked" : ""} /> Turno 3
            <textarea  placeholder="Motivo ..."  rows="3" cols="60" id="txt_observaciones" name="txt_observaciones"/></textarea> 
            
        <table border="0"  align="center" width="90%"  >
        <tr>
            <th>Dia
            <th>Estado
            <th>Motivo
            <th>User
                <c:forEach var="row" items="${ticket.TicketEstado(ticket.ticket.ticketId)}">
                <tr>
                    <td><fmt:formatDate type = "date"  pattern="dd/MM"  value="${row.fecha}" /></td>
                    <td ><c:out value="${ticket.getEstado(row.estadoId)}"/></td> 
                    <td ><c:out value="${row.motivo}"/></td> 
                    <td ><c:out value="${row.userId}"/></td> 
                </tr>           
            </c:forEach>
        </table>

            <br><input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:12px; color:blue" />
        </form>
    </body>
    <script type="text/javascript">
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
