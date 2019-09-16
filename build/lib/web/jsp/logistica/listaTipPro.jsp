<%-- 
    Documento  : listaTipPro
    Clase      : fw1war.mantenimiento.TipPro
    Variable   : tipPro
    Items      : tipPros
    URL        : editaTipPro.jsp
    Id         : tipProId
    Created on : 21/10/2013, 08:34:01 PM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.TipPro" %>

<jsp:useBean id="tipPro"  scope="request" class= "fw1war.existencias.TipPro" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />


<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<c:if test="${not empty param.cod}" >
    <% tipPro.procesaBorrar(request, response, session);%>
</c:if>

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery-2.0.3.js"></script> 
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery.tablesorter.js"></script>         
        <script type="text/javascript">
        $(document).ready(function() { 
          $("#my-table-sorter").tablesorter({ sortList:[[0,0],[1,0]]}); 
        }); 
        </script>
        
    </head>
    <body>
        <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        <%@ include file="/WEB-INF/jspf/paginaBarraMenu.jspf" %>
        
        
        <center><h2>Tipo de Producto </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center><table id="my-table-sorter" class="tablesorter" border=1 style="width: 50%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center">CODIGO</th>
                <th align="center">DESCRIPCION</th>
                <th align="center">ABREVIADO</th>
                <th align="center">&nbsp;</th>
            </tr>
         </thead> 
         <tbody>             
             <c:forEach var="row" items="${tipPro.t_tippros}">
            <tr>
                <td><c:out value="${row.tipPro}"/></td>                 
                <td><c:out value="${row.nomTipPro}"/></td>                 
                <td><c:out value="${row.abrTipPro}"/></td>                 
                <td><a href='editaTipPro.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.tipPro}"/>'>Editar</a></td>
            </tr>
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaTipPro.jsp");
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/index.jsp');
        }
            
    </script>
    </html>
</f:view>
