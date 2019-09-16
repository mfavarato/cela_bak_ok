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
<jsp:setProperty name="ticket" property="ptoVtaId" value="${param.ptoVtaId}" />

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente"><br><br>
        <center  style="color:whitesmoke ;font-size:48px;" >
        Finalizar Incidentes 
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <br><center><input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR"  onclick="$('#loading').show(); cancela(); "  style="color:red ;font-size:64px;"  >
        <br><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="8" style="width: 100%; font-size:42px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th align="center" width="5%"  style="color:#0e4776 ;font-size:42px;" >Ticket</th>
                    <th align="center" width="30%" style="color:#0e4776 ;font-size:42px;"  >Descripción</th>
                    <th width="5%" style="color:#0e4776 ;font-size:42px;" >Finalizar</th>
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${ticket.finalizar}">
                <tr>
                    <td style="font-size:32px;" ></td> 
                    <td style="font-size:32px;"  >TK-<c:out value="${row.ticketId}"/></td>
                    <td style="font-size:32px;"  ><c:out value="${row.descripcion}"/></td> 
                    <td style="font-size:32px;"  align="center">
                        <a class="iconEnd1" href='editaFinalizar.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=${row.ticketId}&ptoVtaId=${param.ptoVtaId}'  >
                    </td>
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
    </body>
        <script type="text/javascript">
        function cancela(){
            location.replace('menuAndroid.jsp?ptoVtaId=${param.ptoVtaId}' );
        }
    </script>
</html>
