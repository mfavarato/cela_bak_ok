<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    URL        : editaModulo.jsp
    Id         : moduloId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />

<% ticket.preparaNuevo(request, response, session);%>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente"><br><br>
        <div>
            <center><img src="../../images/korus.jpg"  height="220" width="240">
        </div><br><br>
        <center  style="color:whitesmoke ;font-size:48px;" >
        Puedes reportar en forma rápida y sencilla cualquier incidente, solo tienes que presionar el siguiente botón 
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <br><br><center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="REGISTRAR"  onclick="$('#loading').show(); nuevo(); "  style="color:blue ;font-size:52px;"  >
        <input type="button" id="btn_finaliza"  name="btn_finaliza" value="FINALIZAR"  onclick="$('#loading').show(); finaliza(); "  style="color:red ;font-size:52px;"  >
            <center><br><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="8" style="width: 100%; font-size:42px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="4%"  >&nbsp;</th>
                    <th align="center" width="24%" style="color:#0e4776 ;font-size:42px;" >Fecha</th>
                    <th align="center" width="16%"  style="color:#0e4776  ;font-size:42px;" >Id</th>
                    <th align="center" width="56%"  style="color:#0e4776  ;font-size:42px;" >Descripción</th>
                </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${ticket.incidentes}">
                <tr>
                    <td style="font-size:32px;" ></td> 
                    <td style="font-size:32px;" ><fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${row.fecreg}" />
                    <td style="font-size:32px;" >TK-<c:out value="${row.ticketId}"/></td>
                    <td style="font-size:32px;" ><c:out value="${row.descripcion}"/></td> 
               </tr>           
            </c:forEach>
            </tbody> 
        </table>              
    </body>
        <script type="text/javascript">
        function nuevo(){
            location.replace('nuevoTicket.jsp?ptoVtaId=<c:out value="${ticket.ptoVtaId}"/>' );
        }
        function finaliza(){
            location.replace('nuevoTicket.jsp?ptoVtaId=<c:out value="${ticket.ptoVtaId}"/>' );
        }
    </script>
</html>
