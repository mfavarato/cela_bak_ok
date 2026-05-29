<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    URL        : editaModulo.jsp
    Id         : moduloId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
                    <th align="center" width="24%" style="color:#0e4776 ;font-size:42px;" >Fecha</th>
                    <td style="font-size:32px;" ><fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${row.fecreg}" />
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<%@include file="/WEB-INF/jspf/sesion_android.jspf" %>

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>

<% ticket.cargaListaAndroid(request, response, session);%>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body class="incidente"><br><br>
    <c:set var="ptoVtaId" value="<%=session.getAttribute("ptoVtaId")%>" />
    <center  style="color:#006 ;font-size:64px;">${ticket.getCorta(ptoVtaId)}
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <br><center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick="$('#loading').show(); nuevo(); "  style="color:blue ;font-size:64px;"  >
        &nbsp;&nbsp;<input type="button" id="btn_atender"  name="btn_atender" value="ATENDER"  onclick="$('#loading').show(); atender(); "  style="color:gold ;font-size:64px;"  >
<%-- 
        &nbsp;&nbsp;<input type="button" id="btn_atender"  name="btn_atender" value="RECEPCION"  onclick="$('#loading').show(); recepcion(); "  style="color:#00ff00 ;font-size:64px;"  >
--%> 
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR"  onclick="$('#loading').show(); cancela(); "  style="color:red ;font-size:64px;"  >
            <center><br><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="8" style="width: 100%; font-size:42px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="10%"  style="color:#0e4776  ;font-size:42px;" >Ticket</th>
                    <th align="center" width="36%"  style="color:#0e4776  ;font-size:42px;" >Incidencia</th>
                    <th align="center" width="54%"  style="color:#0e4776  ;font-size:42px;" >Descripcion</th>
                </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${ticket.incidentes}">
                <tr>
                    <td style="font-size:32px; ${fn:length(ticket.getActividades(row.ticketId))>0?(row.fecprog==null ? 'color:#00FF00':'color:#F00'):''}" >TK-<c:out value="${row.ticketId}"/> </td> 
                    <td style="font-size:32px;" ><a href='editaTicket.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketId}"/>'> <c:out value="${ticket.getNombreIncidencia(row.incidenteId)}"/> </td>
                    <td style="font-size:32px;" ><c:out value="${row.descripcion}"/> </td>
                </tr>           
                </c:forEach>
            </tbody> 
        </table>              
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
        <script type="text/javascript">
        $("#my-table-sorter").tablesorterPager({size: 20});            
        function nuevo(){
            location.replace('editaTicket.jsp?ptoVtaId=<c:out value="${sessionScope.ptoVtaId}"/>' );
        }
        function cancela(){
            location.replace('ubicacion.jsp?ptoVtaId=<c:out value="${sessionScope.ptoVtaId}"/>' );
        }
        function atender(){
            location.replace('listaAtender.jsp?ptoVtaId=<c:out value="${sessionScope.ptoVtaId}"/>' );
        }
        function recepcion(){
            location.replace('listaRecepcion.jsp?ptoVtaId=<c:out value="${sessionScope.ptoVtaId}"/>' );
        }
    </script>
</html>
