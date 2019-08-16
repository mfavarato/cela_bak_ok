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

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente">        
        <center><h2> Finalizar Incidentes</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color: red;"><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 80%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th align="center" width="8%"  >Fecha</th>
                    <th align="center" width="5%"  >Ticket</th>
                    <th align="center" width="30%" >Descripción</th>
                    <th width="5%">Finalizar</th>
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${ticket.autorizados}">
                <tr>
                    <td></td> 
                    <td><fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${row.fecreg}" />
                    <td >TK-<c:out value="${row.ticketId}"/></td>
                    <td ><c:out value="${row.descripcion}"/></td> 
                    <td align="center">
                        <a class="iconEnd" href='editaFinalizar.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketId}"/>'  >
                    </td>
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace('editaIncidente.jsp' );
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
</html>
