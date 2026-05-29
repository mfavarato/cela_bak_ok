<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page language="java" session="true" %>

<%-- BARRA  CABECERA --%>
<body style="Background-color: #EFEFEF;">
<div style="Background-color: #07366C;">
<center>
    <table  width=100% border="0" cellpadding="5" cellspacing="5" >        
        <tr>
            <td align="center"  style="vertical-align:top">               
                <a href='<c:out value="${pageContext.request.contextPath}" />/turn.jsp' target="body" >
                <img src='<c:out value="${pageContext.request.contextPath}"/>/images/Iconos/house.png' title="Inicio" ><br>
                <font style="font-size:12px; font-weight: bold"  color=#5D92B1 >Inicio
            <td align="center"  style="vertical-align:middle">
                <font style="font-size:14px; font-weight: bold"  color=#EFEFEF >Unidad Operativa<br>${sessionScope.breve}<br>
                Usuario:&nbsp;&nbsp;${sessionScope.user}                
            <td align="center"  style="vertical-align:top">
                <a href='<c:out value="${pageContext.request.contextPath}" />/login.jsp?cia=${sessionScope.ciaName}'  target="_top" >
                <img src='<c:out value="${pageContext.request.contextPath}"/>/images/Iconos/door_out.png'  title="Finalizar sesion" ><br>
                <font style="font-size:12px; font-weight: bold"  color=#5D92B1 >Salir
        </tr>        
    </table>
</div>
</body>

