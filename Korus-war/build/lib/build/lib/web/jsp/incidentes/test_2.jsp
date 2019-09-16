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
<% ticket.cargaLista(request, response, session);%>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js_1.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <style type="text/css">
            html {
              box-sizing: border-box;
            }
            *, *:before, *:after {
              box-sizing: inherit;
            }
            #fixed-columns-table tbody td {
                    /* force "Notes" column to not wrap, so we get a horizontal scrolling demo! (optional css) 
                    white-space: nowrap;
                     Add min column width, or "Index" column filter gets too narrow to use (optional css)
                    min-width: 60px;*/
            }
        </style>        
    </head>
        <center><h2> Test
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        &nbsp;&nbsp;<input type="button" id="btn_excel"  name="btn_excel" value="EXCEL" onclick='generate_excel("my-table-sorter")'  style="color: green;" ><br>
            <table id="fixed-columns-table">
              <thead>
                <tr>
                        <th align="center" width="3%"  >&nbsp;</th>
                        <th  class="filter-select" align="center" width="20%"  >Centro</th>
                        <th  class="filter-select" align="center" width="5%"  >Room</th>
                        <th  class="filter-select" align="center" width="8%"  >Floor</th>
                        <th data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Registrado</th>
                        <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Autorizado</th>
                        <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Finalizado</th>
                        <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Ticket</th>
                        <th  align="center" width="30%" >Descripción</th>
                        <th  class="filter-select" align="center" width="8%"  >Estado</th>
                </tr>
                </thead> 
                <tbody> 
                    <c:forEach var="row" items="${ticket.todos}">
                    <tr>
                        <td></td> 
                        <td ><c:out value="${row.ptoVtaptoVtaId.centrocentroId.descripcion}"/></td> 
                        <td ><c:out value="${row.ptoVtaptoVtaId.roomroomId.descripcion}"/></td> 
                        <td ><c:out value="${row.ptoVtaptoVtaId.floorfloorId.descripcion}"/></td> 
                        <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecreg}" />
                        <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecaut}" />
                        <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecFin}" />
                        <td ><a  href='editaConsultar.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketId}" />'> TK-<c:out value="${row.ticketId}" /></td>                    
                        <td ><c:out value="${row.descripcion}"/></td> 
                        <td ><c:out value="${row.estadoestadoId.descripcion}"/></td> 
                    </tr>           
                </c:forEach>
                </tbody> 
            </table>
<script type="text/javascript">
/* Documentation for this tablesorter FORK can be found at
 * http://mottie.github.io/tablesorter/docs/
 */
$(function () {
    $('#fixed-columns-table').tablesorter({
        showProcessing: true,
        headerTemplate: '{content}',
        widgets: ["zebra", "numbering","filter","stickyHeaders"],
        widgetOptions: {
            stickyHeaders_attachTo: "",
            stickyHeaders_offset: 0,
            stickyHeaders_addResizeEvent: true           
        }
    });
});
</script>
</html>
