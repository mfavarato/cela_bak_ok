<%-- 
    Document   : menu
    Created on : 25/08/2013, 11:04:30 AM
    Author     : Mario Favarato 04/06/2015
--%>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>

<%@taglib prefix="c"            uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt"          uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general"      uri="/WEB-INF/tlds/general" %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles" %>
<%@taglib prefix="fn"           uri="http://java.sun.com/jsp/jstl/functions"  %>

<jsp:useBean id="usuario"   scope="request" class= "fw1war.mantenimiento.Usuario" />
<jsp:useBean id="mensaje"   scope="request" class= "java.lang.String" />
<jsp:useBean id="modulo"    scope="request" class= "fw1war.mantenimiento.Modulo" />
<jsp:useBean id="opcion"    scope="request" class= "fw1war.mantenimiento.Opcion" />
<jsp:useBean id="menu_item" scope="request" class= "fw1war.mantenimiento.Opcion" />
<%-- 
<c:set target="${usuario}" property="usuarioId" value="${sessionScope.usuarioId}"/>
<jsp:setProperty name="usuario" property="usuarioId" value="${param.usuarioID}" />
--%>
<c:set target="${usuario}" property="usuarioId" value="${sessionScope.usuarioId}"/>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/extras/TreeMenu.js"> </script>
    <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body style="Background-color: #FFFFFF;">
    <div  id="cabecera"  >
    <table  width=100% border="0" cellpadding="0" cellspacing="0" >        
        <tr>
            <td align="center"  style="vertical-align:top">
            <font style="font-size:12px; font-weight: bold"  color=#5D92B1 >
        </tr>        
    </table>
    </div>
    
    <div class="menu">
    &nbsp;&nbsp;&nbsp;<input type="checkbox"  onclick='despliegaTodo(this.checked)'>&nbsp Despliega Menú
    <ul id="root">
        
    <%-- PRIMER NIVEL  lista modulos con acceso x rol --%>
    <c:forEach  var="modulo"  items="${modulo.modulos}" >
        <li><c:out value="${modulo.descripcion}"/>        
            <ul>
            <%-- SEGUNDO NIVEL --%>
            <c:forEach items="${opcion.getOpcionByModulos(modulo)}"  var="opcion" >
                <c:set target="${usuario}" property="opcionId" value="${opcion.opcionId}"/>
                <c:if test="${usuario.acceso==1 && opcion.itemId ==0 }" >
                <li><img src="${pageContext.request.contextPath}/IconServlet?id=<c:out value="${opcion.opcionId}"/>" height="14" width="14"  />  &nbsp;                    
                    <%-- TERCER NIVEL --%>
                    <c:choose>
                    <c:when test="${fn:length(menu_item.getOpcionByItems(opcion)) gt 0}"> 
                        <a href="#" ><c:out value="${opcion.descripcion}"/></a>
                    <ul>
                        <c:forEach items="${menu_item.getOpcionByItems(opcion)}"  var="menu_item" >
                            <c:set target="${usuario}" property="opcionId" value="${opcion.opcionId}"/>
                            <c:if test="${usuario.acceso==1}" >
                                <li>&nbsp;&nbsp;&nbsp;<img src="${pageContext.request.contextPath}/IconServlet?id=<c:out value="${menu_item.opcionId}"/>" height="14" width="14"  /> &nbsp;  
                                    <a href='<c:out value="${fn:trim(menu_item.url)}"/>?titulo=<c:out value="${menu_item.descripcion}"/>&modulo=<c:out value="${modulo.moduloId}"/>'  target='body' >
                                    <c:out value="${menu_item.descripcion}"/>                 
                                    </a>
                                </li>                
                            </c:if>
                        </c:forEach>
                    </ul>
                    </c:when>
                    <c:otherwise>
                        <a href='titulo.jsp?titulo=<c:out value="${opcion.descripcion}"/>' target='titulo' >
                        <a  href='<c:out value="${opcion.url}"/>?titulo=<c:out value="${opcion.descripcion}"/>&modulo=<c:out value="${modulo.moduloId}"/>' target='body' >
                            <c:out value="${opcion.descripcion}"/>                              
                        </a>
                    </c:otherwise>
                    </c:choose>        
                    <%-- TERCER NIVEL --%>
                </li>                    
                </c:if>
            </c:forEach>
        </ul>
        </li>                    
        </c:forEach>        
      </ul>
    <script type="text/javascript">make_tree_menu('root');</script>
    </div class="menu">
</body>
    <script type="text/javascript">
        function despliegaTodo(activa)  {
            if(activa==1) {
                TreeMenu.show_all('root')
            } else {
                TreeMenu.hide_all('root')
            }
        }
    </script>
        
</html>
