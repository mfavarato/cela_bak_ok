<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
                        <c:out value="${ticket.ticket.descripcion}" escapeXml="false"/> 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="ticket.action.TicketAction" %>

<jsp:useBean id="usuario" scope="request" class="fw1war.mantenimiento.Usuario" />
<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="producto"    scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="titulo"  scope="request" class= "fw1war.seguridad.Titulo" />
<% titulo.cargaTitulo(request, response, session);%>
<% ticket.cargaEditar(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <style type="text/css">
            .pip {
              display: inline-block;
              margin: 10px 10px 0 0;
            }
            .remove {
          margin-left: 15px;
          width:auto;  
              display: block;
              font-size:12px;
              background: #444;
              border: 1px solid black;
              color: white;
              text-align: center;
              cursor: pointer;
            }
            .remove:hover {
              background: white;
              color: black;
            }            
            img.verticalcenter {
                display: table-cell;
                height: 400px;
                vertical-align: middle;
            }
            img.center {
            display: block;
            margin-left: auto;
            margin-right: auto;
            }
        span.container {
           float: left;
        }        
        </style>        
    </head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script>    
    <body>
    <center><h2>ATENDER INCIDENCIA</h2>&nbsp;&nbsp;<c:out value="${ticket.modo}"/> 
    <font  size="10" color=blue><strong><c:out value="${ticket.ticket.ticketId}"/></strong></font>
            <center>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                    <tr>                        
                        <td class='td_columna_derecha' >Punto de Venta
                        <td class='td_columna_derecha' >
                        <c:out value="${ticket.ticket.ptoVtaptoVtaId.centrocentroId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.roomroomId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.floorfloorId.descripcion}"/>
                    <tr>  
                        <td class='td_columna_derecha' >Reportado por
                        <td class='td_columna_derecha' ><c:out value="${ticket.ticket.solicitado}"/> &nbsp;&nbsp;  <fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecreg}" />
                    <tr>  
                        <td class='td_columna_derecha' >Incidencia 
                        <td class='td_columna_derecha' ><c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                    <tr>  
                        <td class='td_columna_derecha' >Observaciones 
                        <td class='td_columna_derecha' ><c:out value="${ticket.ticket.descripcion}"/>
                </table>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                    <tr><h2>Imagenes Antes</h2>
                        <c:forEach var="row" items="${ticket.getFotos_antes(ticket.ticket.ticketId)}">
                                <img id="img1" class='zoom' src="data:image/jpeg;base64,${row.base64}"  title='${row.descripcion}' >
                        </c:forEach>
                    <tr>  
                        <td colspan="2"   align="middle">
                        &nbsp;<input  type="button" id="btn_aceptar"  name="btn_aceptar" value="SIGUIENTE" style="font-size:18px; color:red"  onclick="siguiente();"/>
                        &nbsp;<input type="button"  value="SALIR" onclick='cancelar()' style="font-size:18px; color:blue" >
                </table>
        </div>
    </body>
    <script type="text/javascript">
        function cancelar(){
            location.replace('listaAtender.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
        }
        function siguiente(){
            location.replace('editaAtender.jsp?cod=<c:out value='${ticket.ticket.ticketId}'/>');
        }
    </script>    
</html>
