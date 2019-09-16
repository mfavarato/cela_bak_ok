<%--
    Document   : DeliveryXLS
    Created on : 26-feb-2011, 13:44:22
    Author     : root
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>
<%--
<%@ page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@ page contentType="application/vnd.ms-excel" %>
--%>
<%@ page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<jsp:useBean id="pedido"    scope="request" class="fw1war.mantenimiento.Pedido" />
<jsp:useBean id="producto" scope="request"  class="fw1war.existencias.Producto" />
<%
        response.reset();
        response.setHeader("Content-type", "application/xls");
        response.setHeader("Content-disposition", "inline; filename=reporte.xls");
%>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" >

        <center><h2>REPORTE DE INGRESOS </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <table border=1 class='tabla_simple'  cellpadding="1" cellspacing="0" id="resultado">
            <tr  class='tabla_simple_cabecera' >
                <td>Semana 
                <td>Pedido 
                <td>Mesa
                <td>Fecha 
                <td>Plato
                <td>Cantidad
                <td>Precio
                <td>sub-total
                    
            </tr>
            <c:forEach var="row" items="${pedido.peddXls}">
                <tr>
                    <TD><fmt:formatDate   pattern="w"  value="${row.tPedh.horaIni}" />
                    <TD><c:out value="${row.t_PeddPK.idPedido}" /></TD>
                    <TD><c:out value="${row.tPedh.idMesa.idmesa}" /></TD>
                    <TD><fmt:formatDate  type="both"  pattern="dd-MM-yyyy"  value="${row.tPedh.horaIni}" />
                    <TD><c:out value="${producto.getNombre(row.tPlato.descripcion)}" /></TD>                    
                    <TD><c:out value="${row.cantidad}" /></TD>
                    <TD><c:out value="${row.precio}" /></TD>
                    <TD><c:out value="${row.precio*row.cantidad}" /></TD>                    
                </tr>
            </c:forEach>
        </table>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("incidenteEditar.jsp");
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/frame3.jsp');
        }
        function dias1() {
            var d1=3;
            return d1;
        }
    </script>
</html>
